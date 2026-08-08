-- LegalLens complete schema (Phase 1)
-- Idempotent: safe to re-run

-- =============== ENUMS =====================
do $$ begin
  create type user_role as enum ('general_public','law_student','lawyer','law_firm','instructor','superadmin');
exception when duplicate_object then null; end $$;

do $$ begin
  create type verification_status as enum ('none','pending','approved','rejected','revoked');
exception when duplicate_object then null; end $$;

do $$ begin
  create type instructor_status as enum ('none','pending','approved','rejected');
exception when duplicate_object then null; end $$;

do $$ begin
  create type course_status as enum ('draft','published','archived');
exception when duplicate_object then null; end $$;

-- =============== PROFILES ==================
create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  email text not null,
  role user_role not null default 'general_public',
  full_name text,
  username text unique,
  bio text,
  phone text,
  gender text,
  date_of_birth date,
  avatar_url text,
  cover_url text,
  profile_completed boolean not null default false,
  verification_status verification_status not null default 'none',
  instructor_status instructor_status not null default 'none',
  -- role-specific
  college text,
  course text,
  semester text,
  bar_council_number text,
  bar_council_state text,
  experience_years int,
  specialization text,
  skills text[],
  firm_name text,
  website text,
  practice_areas text[],
  gstin text,
  cin text,
  llpin text,
  pan text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create index if not exists idx_profiles_role on public.profiles(role);
create index if not exists idx_profiles_username on public.profiles(username);

-- =============== VERIFICATIONS =============
create table if not exists public.verification_requests (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles(id) on delete cascade,
  role user_role not null,
  document_url text,
  document_type text,
  bar_council_number text,
  bar_council_state text,
  firm_registration text,
  gstin text, cin text, llpin text, pan text,
  status verification_status not null default 'pending',
  reviewer_id uuid references public.profiles(id),
  reviewer_notes text,
  created_at timestamptz not null default now(),
  reviewed_at timestamptz
);
create index if not exists idx_verification_status on public.verification_requests(status);
create index if not exists idx_verification_user on public.verification_requests(user_id);

-- =============== INSTRUCTOR APPLICATIONS ===
create table if not exists public.instructor_applications (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles(id) on delete cascade,
  motivation text,
  expertise text,
  sample_content text,
  status instructor_status not null default 'pending',
  reviewer_id uuid references public.profiles(id),
  reviewer_notes text,
  created_at timestamptz not null default now(),
  reviewed_at timestamptz
);

-- =============== LEGALLEARN ================
create table if not exists public.categories (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  slug text unique not null,
  description text,
  icon text,
  sort_order int default 0,
  created_at timestamptz not null default now()
);

create table if not exists public.courses (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  slug text unique not null,
  description text,
  cover_url text,
  category_id uuid references public.categories(id) on delete set null,
  instructor_id uuid references public.profiles(id) on delete set null,
  level text default 'beginner',
  duration_minutes int default 0,
  status course_status not null default 'draft',
  price numeric default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create index if not exists idx_courses_category on public.courses(category_id);
create index if not exists idx_courses_instructor on public.courses(instructor_id);
create index if not exists idx_courses_status on public.courses(status);

create table if not exists public.lessons (
  id uuid primary key default gen_random_uuid(),
  course_id uuid not null references public.courses(id) on delete cascade,
  title text not null,
  description text,
  video_url text,
  notes_url text,
  resources jsonb default '[]'::jsonb,
  duration_minutes int default 0,
  sort_order int default 0,
  created_at timestamptz not null default now()
);
create index if not exists idx_lessons_course on public.lessons(course_id);

create table if not exists public.enrollments (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles(id) on delete cascade,
  course_id uuid not null references public.courses(id) on delete cascade,
  progress_percent int default 0,
  completed_at timestamptz,
  created_at timestamptz not null default now(),
  unique(user_id, course_id)
);

create table if not exists public.lesson_progress (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles(id) on delete cascade,
  lesson_id uuid not null references public.lessons(id) on delete cascade,
  completed boolean default false,
  watched_seconds int default 0,
  updated_at timestamptz not null default now(),
  unique(user_id, lesson_id)
);

create table if not exists public.quizzes (
  id uuid primary key default gen_random_uuid(),
  course_id uuid not null references public.courses(id) on delete cascade,
  title text not null,
  passing_score int default 70,
  questions jsonb not null default '[]'::jsonb,
  created_at timestamptz not null default now()
);
create index if not exists idx_quizzes_course on public.quizzes(course_id);

create table if not exists public.quiz_attempts (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles(id) on delete cascade,
  quiz_id uuid not null references public.quizzes(id) on delete cascade,
  score int not null default 0,
  passed boolean default false,
  answers jsonb default '[]'::jsonb,
  created_at timestamptz not null default now()
);

create table if not exists public.certificates (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles(id) on delete cascade,
  course_id uuid not null references public.courses(id) on delete cascade,
  certificate_code text unique not null,
  issued_at timestamptz not null default now(),
  unique(user_id, course_id)
);

-- =============== LIBRARY (books) ==========
create table if not exists public.book_categories (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  slug text unique not null,
  created_at timestamptz not null default now()
);

create table if not exists public.books (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  author text,
  description text,
  cover_url text,
  file_url text,
  category_id uuid references public.book_categories(id) on delete set null,
  downloadable boolean default true,
  created_at timestamptz not null default now()
);

-- =============== LEGALCONNECT (scaffold) ==
create table if not exists public.posts (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles(id) on delete cascade,
  content text not null,
  image_url text,
  likes_count int default 0,
  comments_count int default 0,
  created_at timestamptz not null default now()
);
create index if not exists idx_posts_user on public.posts(user_id);

create table if not exists public.post_likes (
  post_id uuid references public.posts(id) on delete cascade,
  user_id uuid references public.profiles(id) on delete cascade,
  created_at timestamptz not null default now(),
  primary key (post_id, user_id)
);

create table if not exists public.connections (
  id uuid primary key default gen_random_uuid(),
  requester_id uuid not null references public.profiles(id) on delete cascade,
  addressee_id uuid not null references public.profiles(id) on delete cascade,
  status text not null default 'pending',
  created_at timestamptz not null default now(),
  unique(requester_id, addressee_id)
);

create table if not exists public.messages (
  id uuid primary key default gen_random_uuid(),
  sender_id uuid not null references public.profiles(id) on delete cascade,
  receiver_id uuid not null references public.profiles(id) on delete cascade,
  content text not null,
  read boolean default false,
  created_at timestamptz not null default now()
);

create table if not exists public.jobs (
  id uuid primary key default gen_random_uuid(),
  posted_by uuid not null references public.profiles(id) on delete cascade,
  title text not null,
  description text,
  location text,
  job_type text,
  salary_range text,
  status text default 'open',
  created_at timestamptz not null default now()
);

create table if not exists public.job_applications (
  id uuid primary key default gen_random_uuid(),
  job_id uuid not null references public.jobs(id) on delete cascade,
  applicant_id uuid not null references public.profiles(id) on delete cascade,
  resume_url text,
  cover_letter text,
  status text default 'submitted',
  created_at timestamptz not null default now(),
  unique(job_id, applicant_id)
);

-- =============== LEGALDESK (chat scaffold)=
create table if not exists public.chat_conversations (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles(id) on delete cascade,
  title text default 'New chat',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.chat_messages (
  id uuid primary key default gen_random_uuid(),
  conversation_id uuid not null references public.chat_conversations(id) on delete cascade,
  user_id uuid not null references public.profiles(id) on delete cascade,
  role text not null, -- user | assistant
  content text not null,
  created_at timestamptz not null default now()
);

-- =============== SHARED ====================
create table if not exists public.notifications (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles(id) on delete cascade,
  title text not null,
  body text,
  type text default 'info',
  link text,
  read boolean default false,
  created_at timestamptz not null default now()
);
create index if not exists idx_notifications_user_read on public.notifications(user_id, read);

create table if not exists public.bookmarks (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles(id) on delete cascade,
  target_type text not null, -- course | book | post | job | article
  target_id uuid not null,
  created_at timestamptz not null default now(),
  unique(user_id, target_type, target_id)
);

-- =============== TRIGGERS =================
create or replace function public.handle_new_user()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  insert into public.profiles (id, email, role, full_name)
  values (
    new.id,
    new.email,
    coalesce((new.raw_user_meta_data->>'role')::user_role, 'general_public'),
    coalesce(new.raw_user_meta_data->>'full_name', '')
  )
  on conflict (id) do nothing;
  return new;
end $$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
  after insert on auth.users
  for each row execute function public.handle_new_user();

create or replace function public.touch_updated_at()
returns trigger language plpgsql as $$
begin new.updated_at = now(); return new; end $$;

drop trigger if exists trg_profiles_touch on public.profiles;
create trigger trg_profiles_touch before update on public.profiles
  for each row execute function public.touch_updated_at();
drop trigger if exists trg_courses_touch on public.courses;
create trigger trg_courses_touch before update on public.courses
  for each row execute function public.touch_updated_at();
