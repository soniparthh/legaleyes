# LegalLens — Product Requirements & Build Log

## Original problem
User provided 37 authoritative Markdown spec files (00–36) defining LegalLens: a modular legal platform with 4 modules (LegalEyes existing; LegalLearn, LegalConnect, LegalDesk to build) + SuperAdmin + Instructor Studio. Spec mandates HTML/CSS/JS frontend + Supabase (Auth/DB/Storage/RLS) backend, dark-only editorial UI (Fraunces + Manrope).

## Architecture (as delivered)
- **Frontend**: static HTML/CSS/JS served via `serve` on port 3000, ES-module JS talking directly to Supabase using `@supabase/supabase-js@2` (loaded via ESM CDN)
- **Backend**: minimal FastAPI (port 8001) — `/api/health`, `/api/config` (returns Supabase URL + anon key to browser), `/api/signup` (auto-confirms emails using service_role), `/api/admin/*`
- **Database**: Supabase Postgres (project `fswirojafcsnqwvcjyxx`, region `ap-southeast-1`)
- **Storage**: 12 Supabase buckets (avatars, covers, verificationdocuments, coursevideos, coursenotes, courseresources, certificates, books, bookcovers, resumes, chatuploads, postimages)
- **RLS**: enabled + policies on every table
- **Auth**: Supabase Auth (email/password, session persisted in localStorage)

## Roles
- general_public, law_student, lawyer, law_firm, instructor (grant-only), superadmin (manual only)

## Phase 1 — DELIVERED
- ✅ Supabase schema (25+ tables): profiles, verification_requests, instructor_applications, categories, courses, lessons, enrollments, lesson_progress, quizzes, quiz_attempts, certificates, book_categories, books, posts, post_likes, connections, messages, jobs, job_applications, chat_conversations, chat_messages, notifications, bookmarks — with FKs, indexes, triggers, updated_at automation, and an `on_auth_user_created` trigger that seeds `profiles` from `auth.users`.
- ✅ RLS policies on every table + `is_superadmin()` helper. Ownership-based rules for private data. Public read for published courses/lessons/posts/jobs.
- ✅ 12 storage buckets with proper public/private flags
- ✅ Seed data: 8 categories, 4 published courses, 13 lessons, 2 quizzes, 4 books
- ✅ Auth flow: register → auto-confirmed → profile-setup → dashboard
- ✅ Profile setup with role-specific fields + verification doc upload for law_student/lawyer/law_firm
- ✅ Dashboard: 4 module cards + verification banner + "continue learning" + notifications preview
- ✅ Shared sidebar/topbar layout + notification bell + avatar
- ✅ Profile page (avatar upload, role info, certificates, bookmarks)
- ✅ Notifications page (mark all read, per-item read)
- ✅ Settings page (edit profile, change password, sign out, delete account)
- ✅ **LegalLearn end-to-end**: categories → search → course detail with enrollment/bookmark → lesson player (video + mark-done + progress) → quiz (multi-choice + scoring) → certificate generation
- ✅ Instructor Studio: application flow (pending/approved) + course creation dialog + publish/unpublish
- ✅ Library: browse books + bookmark
- ✅ LegalConnect scaffold: post to feed + like + jobs sidebar
- ✅ LegalDesk scaffold: conversations + messages (AI responses stubbed, per user's choice)
- ✅ SuperAdmin: stats + verification approval + instructor approval flows
- ✅ LegalEyes: placeholder page (module deferred by user; will integrate their existing code)
- ✅ Dark editorial UI (Fraunces + Manrope, teal/forest palette) with loading/empty states, responsive
- ✅ End-to-end smoke test passed: registered → completed profile → enrolled → viewed lesson → passed quiz 100% → earned certificate

## User's explicit choices
1. Tech stack: **Strict Supabase (HTML/CSS/JS + Supabase)**
2. LegalEyes: **defer (user will provide code later)** — placeholder page only
3. Scope: **Full skeleton + LegalLearn end-to-end**; scaffolds for LegalConnect / LegalDesk / SuperAdmin
4. LegalDesk AI: **defer to Phase 2** — UI shell only
5. Email notifications: **skip real emails**, in-app only

## Prioritized backlog
### P0 (next)
- **Gemini + RAG in LegalDesk**: wire real AI responses, doc uploads, private user context
- **Verification document review UI in SuperAdmin**: signed URL preview of uploaded docs
- **Instructor lesson/quiz builder**: currently only course create; needs lessons + quiz builder
- **LegalConnect full features**: connections requests/accept, direct messages, posts image upload, jobs create + apply
- **LegalEyes integration**: after user provides their code / URL

### P1
- Password reset via email (requires SMTP on Supabase project)
- Global search
- Bookmarks unified page + book/post/job bookmarks display
- Rich text editor for posts and lessons
- Profile cover image upload
- Instructor analytics (enrollments, completion rate)
- Certificate PDF download (currently print-to-PDF via browser)

### P2
- Payments for premium courses
- Mobile-native styling improvements
- SuperAdmin: post moderation, job moderation, user role management UI, analytics
- Deep linking + share previews

## Blockers to be aware of
- Supabase project must remain within Emergent's allowed traffic
- Supabase JWT keys rotated → must update `/app/backend/.env` (SUPABASE_ANON_KEY, SUPABASE_SERVICE_KEY)
- LegalEyes will be a *separate* Supabase project when the user hands it over

## Phase 2 update (15 Aug 2026)
Delivered on top of Phase 1:
- **Verification Reviewer (DONE)**: SuperAdmin now sees a "View document" button on every pending verification. Clicking opens a modal that fetches a 5-minute signed URL from `/api/verification/doc-url` (backend verifies caller is superadmin via their Supabase JWT, then uses service_role to sign the URL). Images render inline, PDFs render in `<iframe>`.
- **Lesson Builder (DONE)**: New `/legallearn/course-editor.html?id=...` page. From Instructor Studio, clicking "Manage" opens the editor with:
  - Course details form (title, description, category, level, duration, cover)
  - Lessons list with Add / Edit / Delete (title, description, video URL, notes URL, duration, order)
  - Quiz builder (add/remove questions, 4 options, radio-pick correct answer, passing score)
  - Publish / Unpublish toggle
  - "Preview" link opens the live course page
  - Existing seeded course "Fundamentals of the Indian Constitution" and new "Contract Law Essentials 2026" are both editable through this UI.
- **Gemini AI + RAG in LegalDesk (DONE)**: Backend `/api/chat/stream` (SSE) verifies user JWT via Supabase Auth Admin, loads recent history + user's uploaded doc content, calls Gemini 3.5 Flash via emergentintegrations, streams tokens to the browser and persists the final answer to `chat_messages`. `/api/chat/upload` extracts text from uploaded PDF/TXT/MD, saves to `chat_documents` (private, RLS) + `chatuploads` storage bucket. Frontend renders a `📎` attach button, doc chips + a typing indicator. Verified: Gemini correctly quoted a private case note's exact case number.

## New tables / policies
- `chat_documents(id, user_id, conversation_id, filename, mime_type, size_bytes, storage_path, content_text)`
- Storage RLS policies for `verificationdocuments` (owner + superadmin read), `chatuploads` (owner-only), `resumes` (owner + superadmin), `avatars`/`covers` (owner write), instructor content buckets (approved instructors + superadmin write)
- Fix: superadmin can now insert into `courses` even without `instructor_status=approved`
- Verification/instructor list queries use disambiguated FK: `profiles!verification_requests_user_id_fkey`

## Emergent integrations
- `EMERGENT_LLM_KEY` used, model: `gemini-3.5-flash` (configurable via `GEMINI_MODEL` env)
