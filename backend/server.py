"""
LegalLens minimal backend.
Supabase is the primary backend. This FastAPI service exposes only:
  - /api/health
  - /api/config  (returns Supabase URL + anon key for the frontend)
  - /api/admin/*  (service_role protected endpoints)
"""
import os
from fastapi import FastAPI, HTTPException, Header
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel
from dotenv import load_dotenv
from supabase import create_client, Client

load_dotenv()

SUPABASE_URL = os.environ["SUPABASE_URL"]
SUPABASE_ANON_KEY = os.environ["SUPABASE_ANON_KEY"]
SUPABASE_SERVICE_KEY = os.environ["SUPABASE_SERVICE_KEY"]

app = FastAPI(title="LegalLens API")

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)


def admin_client() -> Client:
    return create_client(SUPABASE_URL, SUPABASE_SERVICE_KEY)


@app.get("/api/health")
def health():
    return {"status": "ok", "service": "legallens-api"}


@app.get("/api/config")
def config():
    """Public Supabase config for the browser client."""
    return {
        "supabase_url": SUPABASE_URL,
        "supabase_anon_key": SUPABASE_ANON_KEY,
    }


class SignupBody(BaseModel):
    email: str
    password: str
    full_name: str = ""
    role: str = "general_public"


@app.post("/api/signup")
def signup(body: SignupBody):
    """Public signup that auto-confirms the email (skip mail verification)."""
    if body.role not in ("general_public","law_student","lawyer","law_firm"):
        raise HTTPException(status_code=400, detail="invalid role")
    sb = admin_client()
    try:
        res = sb.auth.admin.create_user({
            "email": body.email,
            "password": body.password,
            "email_confirm": True,
            "user_metadata": {"full_name": body.full_name, "role": body.role},
        })
        return {"user_id": res.user.id, "email": res.user.email}
    except Exception as e:
        msg = str(e)
        raise HTTPException(status_code=400, detail=msg)


class AdminCreateUser(BaseModel):
    email: str
    password: str
    role: str = "general_public"
    full_name: str = ""


@app.post("/api/admin/create-user")
def admin_create_user(body: AdminCreateUser, x_admin_secret: str = Header(default="")):
    """Admin-only: create a user (used to seed SuperAdmin / demo accounts)."""
    if x_admin_secret != SUPABASE_SERVICE_KEY[-20:]:
        raise HTTPException(status_code=403, detail="forbidden")
    sb = admin_client()
    res = sb.auth.admin.create_user({
        "email": body.email,
        "password": body.password,
        "email_confirm": True,
        "user_metadata": {"full_name": body.full_name, "role": body.role},
    })
    return {"user_id": res.user.id if res and res.user else None}
