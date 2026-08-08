-- RLS policies for LegalLens

alter table public.profiles enable row level security;
alter table public.verification_requests enable row level security;
alter table public.instructor_applications enable row level security;
alter table public.categories enable row level security;
alter table public.courses enable row level security;
alter table public.lessons enable row level security;
alter table public.enrollments enable row level security;
alter table public.lesson_progress enable row level security;
alter table public.quizzes enable row level security;
alter table public.quiz_attempts enable row level security;
alter table public.certificates enable row level security;
alter table public.book_categories enable row level security;
alter table public.books enable row level security;
alter table public.posts enable row level security;
alter table public.post_likes enable row level security;
alter table public.connections enable row level security;
alter table public.messages enable row level security;
alter table public.jobs enable row level security;
alter table public.job_applications enable row level security;
alter table public.chat_conversations enable row level security;
alter table public.chat_messages enable row level security;
alter table public.notifications enable row level security;
alter table public.bookmarks enable row level security;

-- Helper: is superadmin?
create or replace function public.is_superadmin(uid uuid)
returns boolean language sql stable security definer set search_path=public as $$
  select exists(select 1 from public.profiles where id = uid and role = 'superadmin');
$$;

-- ===== profiles =====
drop policy if exists "profiles read all" on public.profiles;
create policy "profiles read all" on public.profiles for select using (true);
drop policy if exists "profiles insert own" on public.profiles;
create policy "profiles insert own" on public.profiles for insert with check (auth.uid() = id);
drop policy if exists "profiles update own" on public.profiles;
create policy "profiles update own" on public.profiles for update using (auth.uid() = id) with check (auth.uid() = id);
drop policy if exists "profiles admin all" on public.profiles;
create policy "profiles admin all" on public.profiles for all using (public.is_superadmin(auth.uid()));

-- ===== verification_requests =====
drop policy if exists "vr own read" on public.verification_requests;
create policy "vr own read" on public.verification_requests for select using (auth.uid() = user_id or public.is_superadmin(auth.uid()));
drop policy if exists "vr own insert" on public.verification_requests;
create policy "vr own insert" on public.verification_requests for insert with check (auth.uid() = user_id);
drop policy if exists "vr admin update" on public.verification_requests;
create policy "vr admin update" on public.verification_requests for update using (public.is_superadmin(auth.uid()));

-- ===== instructor_applications =====
drop policy if exists "ia own read" on public.instructor_applications;
create policy "ia own read" on public.instructor_applications for select using (auth.uid() = user_id or public.is_superadmin(auth.uid()));
drop policy if exists "ia own insert" on public.instructor_applications;
create policy "ia own insert" on public.instructor_applications for insert with check (auth.uid() = user_id);
drop policy if exists "ia admin update" on public.instructor_applications;
create policy "ia admin update" on public.instructor_applications for update using (public.is_superadmin(auth.uid()));

-- ===== categories (public read, admin write) =====
drop policy if exists "cat read all" on public.categories;
create policy "cat read all" on public.categories for select using (true);
drop policy if exists "cat admin write" on public.categories;
create policy "cat admin write" on public.categories for all using (public.is_superadmin(auth.uid()));

-- ===== courses =====
drop policy if exists "courses read published or own" on public.courses;
create policy "courses read published or own" on public.courses for select
  using (status = 'published' or instructor_id = auth.uid() or public.is_superadmin(auth.uid()));
drop policy if exists "courses instructor insert" on public.courses;
create policy "courses instructor insert" on public.courses for insert with check (
  instructor_id = auth.uid() and exists(select 1 from public.profiles where id = auth.uid() and instructor_status = 'approved')
);
drop policy if exists "courses instructor update" on public.courses;
create policy "courses instructor update" on public.courses for update using (instructor_id = auth.uid() or public.is_superadmin(auth.uid()));
drop policy if exists "courses instructor delete" on public.courses;
create policy "courses instructor delete" on public.courses for delete using (instructor_id = auth.uid() or public.is_superadmin(auth.uid()));

-- ===== lessons =====
drop policy if exists "lessons read via course" on public.lessons;
create policy "lessons read via course" on public.lessons for select using (
  exists(select 1 from public.courses c where c.id = course_id and (c.status = 'published' or c.instructor_id = auth.uid() or public.is_superadmin(auth.uid())))
);
drop policy if exists "lessons instructor write" on public.lessons;
create policy "lessons instructor write" on public.lessons for all using (
  exists(select 1 from public.courses c where c.id = course_id and c.instructor_id = auth.uid()) or public.is_superadmin(auth.uid())
);

-- ===== enrollments (own) =====
drop policy if exists "enr own read" on public.enrollments;
create policy "enr own read" on public.enrollments for select using (auth.uid() = user_id or public.is_superadmin(auth.uid()));
drop policy if exists "enr own insert" on public.enrollments;
create policy "enr own insert" on public.enrollments for insert with check (auth.uid() = user_id);
drop policy if exists "enr own update" on public.enrollments;
create policy "enr own update" on public.enrollments for update using (auth.uid() = user_id);

-- ===== lesson_progress (own) =====
drop policy if exists "lp own" on public.lesson_progress;
create policy "lp own" on public.lesson_progress for all using (auth.uid() = user_id) with check (auth.uid() = user_id);

-- ===== quizzes =====
drop policy if exists "quizzes read via course" on public.quizzes;
create policy "quizzes read via course" on public.quizzes for select using (
  exists(select 1 from public.courses c where c.id = course_id and c.status = 'published') or public.is_superadmin(auth.uid())
);
drop policy if exists "quizzes instructor write" on public.quizzes;
create policy "quizzes instructor write" on public.quizzes for all using (
  exists(select 1 from public.courses c where c.id = course_id and c.instructor_id = auth.uid()) or public.is_superadmin(auth.uid())
);

-- ===== quiz_attempts (own) =====
drop policy if exists "qa own" on public.quiz_attempts;
create policy "qa own" on public.quiz_attempts for all using (auth.uid() = user_id) with check (auth.uid() = user_id);

-- ===== certificates =====
drop policy if exists "cert own read" on public.certificates;
create policy "cert own read" on public.certificates for select using (auth.uid() = user_id or public.is_superadmin(auth.uid()));
drop policy if exists "cert own insert" on public.certificates;
create policy "cert own insert" on public.certificates for insert with check (auth.uid() = user_id);

-- ===== library =====
drop policy if exists "bookcat read" on public.book_categories;
create policy "bookcat read" on public.book_categories for select using (true);
drop policy if exists "bookcat admin" on public.book_categories;
create policy "bookcat admin" on public.book_categories for all using (public.is_superadmin(auth.uid()));
drop policy if exists "books read" on public.books;
create policy "books read" on public.books for select using (true);
drop policy if exists "books admin" on public.books;
create policy "books admin" on public.books for all using (public.is_superadmin(auth.uid()));

-- ===== posts =====
drop policy if exists "posts read all" on public.posts;
create policy "posts read all" on public.posts for select using (true);
drop policy if exists "posts own write" on public.posts;
create policy "posts own write" on public.posts for insert with check (auth.uid() = user_id);
drop policy if exists "posts own update" on public.posts;
create policy "posts own update" on public.posts for update using (auth.uid() = user_id);
drop policy if exists "posts own delete" on public.posts;
create policy "posts own delete" on public.posts for delete using (auth.uid() = user_id or public.is_superadmin(auth.uid()));

drop policy if exists "post_likes read" on public.post_likes;
create policy "post_likes read" on public.post_likes for select using (true);
drop policy if exists "post_likes own" on public.post_likes;
create policy "post_likes own" on public.post_likes for all using (auth.uid() = user_id) with check (auth.uid() = user_id);

-- ===== connections =====
drop policy if exists "conn own read" on public.connections;
create policy "conn own read" on public.connections for select using (auth.uid() = requester_id or auth.uid() = addressee_id);
drop policy if exists "conn own insert" on public.connections;
create policy "conn own insert" on public.connections for insert with check (auth.uid() = requester_id);
drop policy if exists "conn own update" on public.connections;
create policy "conn own update" on public.connections for update using (auth.uid() = requester_id or auth.uid() = addressee_id);

-- ===== messages =====
drop policy if exists "msg own read" on public.messages;
create policy "msg own read" on public.messages for select using (auth.uid() = sender_id or auth.uid() = receiver_id);
drop policy if exists "msg own send" on public.messages;
create policy "msg own send" on public.messages for insert with check (auth.uid() = sender_id);

-- ===== jobs =====
drop policy if exists "jobs read all" on public.jobs;
create policy "jobs read all" on public.jobs for select using (true);
drop policy if exists "jobs poster write" on public.jobs;
create policy "jobs poster write" on public.jobs for insert with check (
  auth.uid() = posted_by and exists(select 1 from public.profiles where id = auth.uid() and role in ('lawyer','law_firm','superadmin'))
);
drop policy if exists "jobs poster update" on public.jobs;
create policy "jobs poster update" on public.jobs for update using (auth.uid() = posted_by or public.is_superadmin(auth.uid()));

-- ===== job_applications =====
drop policy if exists "japp own or poster read" on public.job_applications;
create policy "japp own or poster read" on public.job_applications for select using (
  auth.uid() = applicant_id or exists(select 1 from public.jobs j where j.id = job_id and j.posted_by = auth.uid()) or public.is_superadmin(auth.uid())
);
drop policy if exists "japp own insert" on public.job_applications;
create policy "japp own insert" on public.job_applications for insert with check (auth.uid() = applicant_id);

-- ===== chat =====
drop policy if exists "conv own" on public.chat_conversations;
create policy "conv own" on public.chat_conversations for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
drop policy if exists "cmsg own" on public.chat_messages;
create policy "cmsg own" on public.chat_messages for all using (auth.uid() = user_id) with check (auth.uid() = user_id);

-- ===== notifications =====
drop policy if exists "notif own read" on public.notifications;
create policy "notif own read" on public.notifications for select using (auth.uid() = user_id);
drop policy if exists "notif own update" on public.notifications;
create policy "notif own update" on public.notifications for update using (auth.uid() = user_id);

-- ===== bookmarks =====
drop policy if exists "bm own" on public.bookmarks;
create policy "bm own" on public.bookmarks for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
