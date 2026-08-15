"""
LegalLens backend.
Supabase is the primary backend. This FastAPI service exposes:
  - /api/health
  - /api/config           public Supabase config for browser
  - /api/signup           auto-confirmed signup (bypasses email confirmation)
  - /api/admin/*          service-role protected admin endpoints
  - /api/verification/doc-url  signed URL for verification doc (superadmin only)
  - /api/chat/upload      user uploads a doc to their private chat context
  - /api/chat/stream      SSE stream of Gemini responses (RAG over user's own docs)
"""
import os, io, json, base64
from typing import Optional, List
from fastapi import FastAPI, HTTPException, Header, UploadFile, File, Form, Request
from fastapi.middleware.cors import CORSMiddleware
from fastapi.responses import StreamingResponse
from pydantic import BaseModel
from dotenv import load_dotenv
from supabase import create_client, Client

load_dotenv()

SUPABASE_URL = os.environ["SUPABASE_URL"]
SUPABASE_ANON_KEY = os.environ["SUPABASE_ANON_KEY"]
SUPABASE_SERVICE_KEY = os.environ["SUPABASE_SERVICE_KEY"]
EMERGENT_LLM_KEY = os.environ.get("EMERGENT_LLM_KEY", "")
GEMINI_MODEL = os.environ.get("GEMINI_MODEL", "gemini-3.5-flash")

app = FastAPI(title="LegalLens API")

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"], allow_credentials=True, allow_methods=["*"], allow_headers=["*"],
)


def admin_client() -> Client:
    return create_client(SUPABASE_URL, SUPABASE_SERVICE_KEY)


def user_client(access_token: str) -> Client:
    """Client that runs under the user's JWT (RLS applies)."""
    c = create_client(SUPABASE_URL, SUPABASE_ANON_KEY)
    c.postgrest.auth(access_token)
    c.auth.set_session(access_token, "")
    return c


def get_bearer(auth_header: Optional[str]) -> str:
    if not auth_header or not auth_header.lower().startswith("bearer "):
        raise HTTPException(status_code=401, detail="missing bearer token")
    return auth_header.split(" ", 1)[1].strip()


def verify_user(auth_header: Optional[str]):
    """Verify JWT via Supabase admin; return the auth user record."""
    token = get_bearer(auth_header)
    sb = admin_client()
    try:
        res = sb.auth.get_user(token)
        if not res or not res.user:
            raise HTTPException(status_code=401, detail="invalid token")
        return res.user, token
    except Exception:
        raise HTTPException(status_code=401, detail="invalid token")


def require_superadmin(auth_header: Optional[str]):
    user, token = verify_user(auth_header)
    sb = admin_client()
    prof = sb.table("profiles").select("role").eq("id", user.id).maybe_single().execute()
    if not prof or not prof.data or prof.data.get("role") != "superadmin":
        raise HTTPException(status_code=403, detail="superadmin only")
    return user, token


@app.get("/api/health")
def health():
    return {"status": "ok", "service": "legallens-api"}


@app.get("/api/config")
def config():
    return {"supabase_url": SUPABASE_URL, "supabase_anon_key": SUPABASE_ANON_KEY}


class SignupBody(BaseModel):
    email: str
    password: str
    full_name: str = ""
    role: str = "general_public"


@app.post("/api/signup")
def signup(body: SignupBody):
    if body.role not in ("general_public", "law_student", "lawyer", "law_firm"):
        raise HTTPException(status_code=400, detail="invalid role")
    sb = admin_client()
    try:
        res = sb.auth.admin.create_user({
            "email": body.email, "password": body.password, "email_confirm": True,
            "user_metadata": {"full_name": body.full_name, "role": body.role},
        })
        return {"user_id": res.user.id, "email": res.user.email}
    except Exception as e:
        raise HTTPException(status_code=400, detail=str(e))


@app.get("/api/verification/doc-url")
def verification_doc_url(path: str, authorization: Optional[str] = Header(default=None)):
    """SuperAdmin-only: signed URL to a verification document (private bucket)."""
    require_superadmin(authorization)
    sb = admin_client()
    try:
        signed = sb.storage.from_("verificationdocuments").create_signed_url(path, 300)
        return {"url": signed.get("signedURL") or signed.get("signed_url") or signed.get("signedUrl") or signed}
    except Exception as e:
        raise HTTPException(status_code=400, detail=str(e))


# ============= CHAT / LEGALDESK ================
def _extract_text(file_bytes: bytes, mime: str, filename: str) -> str:
    """Extract text from uploaded doc for RAG context. Supports pdf, txt, md."""
    mime = (mime or "").lower(); filename = (filename or "").lower()
    try:
        if "pdf" in mime or filename.endswith(".pdf"):
            from pypdf import PdfReader
            reader = PdfReader(io.BytesIO(file_bytes))
            return "\n".join((p.extract_text() or "") for p in reader.pages)
        if "text" in mime or filename.endswith((".txt", ".md")):
            return file_bytes.decode("utf-8", errors="ignore")
    except Exception:
        pass
    return file_bytes.decode("utf-8", errors="ignore") if len(file_bytes) < 200_000 else ""


@app.post("/api/chat/upload")
async def chat_upload(
    file: UploadFile = File(...),
    conversation_id: Optional[str] = Form(default=None),
    authorization: Optional[str] = Header(default=None),
):
    user, token = verify_user(authorization)
    data = await file.read()
    if len(data) > 15 * 1024 * 1024:
        raise HTTPException(status_code=413, detail="file too large (max 15MB)")
    text = _extract_text(data, file.content_type or "", file.filename or "")
    # Upload to private storage (owner path)
    sb = admin_client()
    path = f"{user.id}/{int(__import__('time').time())}_{(file.filename or 'upload').replace(' ','_')}"
    try:
        sb.storage.from_("chatuploads").upload(path, data, {"content-type": file.content_type or "application/octet-stream"})
    except Exception:
        pass
    row = {
        "user_id": user.id, "conversation_id": conversation_id, "filename": file.filename,
        "mime_type": file.content_type, "size_bytes": len(data),
        "storage_path": path, "content_text": text[:120_000],
    }
    ins = sb.table("chat_documents").insert(row).execute()
    return {"id": ins.data[0]["id"], "filename": file.filename, "size": len(data), "chars": len(text)}


class ChatStreamBody(BaseModel):
    conversation_id: str
    message: str


@app.post("/api/chat/stream")
async def chat_stream(body: ChatStreamBody, authorization: Optional[str] = Header(default=None)):
    user, token = verify_user(authorization)
    if not EMERGENT_LLM_KEY:
        raise HTTPException(status_code=500, detail="LLM key not configured")

    sb = admin_client()
    # Verify conversation ownership
    conv = sb.table("chat_conversations").select("*").eq("id", body.conversation_id).eq("user_id", user.id).maybe_single().execute()
    if not conv or not conv.data:
        raise HTTPException(status_code=404, detail="conversation not found")

    # Load recent messages (last 20) + user's docs for this conversation (or all their docs if none conv-specific)
    msgs_res = sb.table("chat_messages").select("role,content,created_at").eq("conversation_id", body.conversation_id).order("created_at").limit(20).execute()
    history = msgs_res.data or []

    docs_res = sb.table("chat_documents").select("filename,content_text").eq("user_id", user.id).eq("conversation_id", body.conversation_id).limit(4).execute()
    docs = docs_res.data or []
    if not docs:
        # allow docs uploaded before conversation link
        docs_all = sb.table("chat_documents").select("filename,content_text").eq("user_id", user.id).order("created_at", desc=True).limit(2).execute()
        docs = docs_all.data or []

    # Persist user message immediately
    sb.table("chat_messages").insert({"conversation_id": body.conversation_id, "user_id": user.id, "role": "user", "content": body.message}).execute()

    # Update conversation title on first message
    if conv.data.get("title") in (None, "", "New chat"):
        sb.table("chat_conversations").update({"title": body.message[:60], "updated_at": "now()"}).eq("id", body.conversation_id).execute()

    # Build system prompt with RAG context
    system = (
        "You are LegalDesk, an AI research assistant on the LegalLens platform. "
        "You help legal professionals, law students and the public understand Indian law. "
        "IMPORTANT: You do not provide legal advice for a specific case; always add a brief disclaimer "
        "when the user asks about their own matter. Cite Indian statutes / case law when relevant. "
        "Be precise, concise and structured (bullet points for lists, short paragraphs).\n\n"
    )
    if docs:
        ctx = "\n\n---\n\n".join(f"[Document: {d['filename']}]\n{(d.get('content_text') or '')[:20000]}" for d in docs)
        system += f"\nThe user has provided these private documents for context (only visible to them):\n\n{ctx}\n"

    async def event_stream():
        from emergentintegrations.llm.chat import LlmChat, UserMessage, TextDelta, StreamDone
        try:
            chat = LlmChat(api_key=EMERGENT_LLM_KEY, session_id=body.conversation_id, system_message=system).with_model("gemini", GEMINI_MODEL)
            # Replay history (excluding the just-inserted user msg — LlmChat manages its own state via session_id, so we prepend history as one context message)
            if history:
                convo_text = "\n".join(f"{m['role'].upper()}: {m['content']}" for m in history[-10:])
                system2 = system + f"\n\nRecent conversation:\n{convo_text}\n"
                chat = LlmChat(api_key=EMERGENT_LLM_KEY, session_id=body.conversation_id, system_message=system2).with_model("gemini", GEMINI_MODEL)

            full = []
            async for ev in chat.stream_message(UserMessage(text=body.message)):
                if isinstance(ev, TextDelta):
                    full.append(ev.content)
                    yield f"data: {json.dumps({'delta': ev.content})}\n\n"
                elif isinstance(ev, StreamDone):
                    break
            answer = "".join(full).strip() or "(no response)"
            sb.table("chat_messages").insert({"conversation_id": body.conversation_id, "user_id": user.id, "role": "assistant", "content": answer}).execute()
            sb.table("chat_conversations").update({"updated_at": "now()"}).eq("id", body.conversation_id).execute()
            yield f"data: {json.dumps({'done': True})}\n\n"
        except Exception as e:
            err = f"AI error: {str(e)[:200]}"
            sb.table("chat_messages").insert({"conversation_id": body.conversation_id, "user_id": user.id, "role": "assistant", "content": err}).execute()
            yield f"data: {json.dumps({'error': err})}\n\n"

    return StreamingResponse(event_stream(), media_type="text/event-stream",
                             headers={"Cache-Control": "no-cache", "X-Accel-Buffering": "no", "Connection": "keep-alive"})


# ============= ADMIN =============
class AdminCreateUser(BaseModel):
    email: str
    password: str
    role: str = "general_public"
    full_name: str = ""


@app.post("/api/admin/create-user")
def admin_create_user(body: AdminCreateUser, x_admin_secret: str = Header(default="")):
    if x_admin_secret != SUPABASE_SERVICE_KEY[-20:]:
        raise HTTPException(status_code=403, detail="forbidden")
    sb = admin_client()
    res = sb.auth.admin.create_user({
        "email": body.email, "password": body.password, "email_confirm": True,
        "user_metadata": {"full_name": body.full_name, "role": body.role},
    })
    return {"user_id": res.user.id if res and res.user else None}
