-- Additional schema + storage policies for Phase 2 features

-- chat_documents: user-uploaded docs used as RAG context in LegalDesk
create table if not exists public.chat_documents (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles(id) on delete cascade,
  conversation_id uuid references public.chat_conversations(id) on delete cascade,
  filename text not null,
  mime_type text,
  size_bytes int,
  storage_path text,
  content_text text,
  created_at timestamptz not null default now()
);
create index if not exists idx_chatdocs_user on public.chat_documents(user_id);
create index if not exists idx_chatdocs_conv on public.chat_documents(conversation_id);

alter table public.chat_documents enable row level security;
drop policy if exists "chatdocs own" on public.chat_documents;
create policy "chatdocs own" on public.chat_documents for all using (auth.uid() = user_id) with check (auth.uid() = user_id);

-- Storage policies
-- verificationdocuments: owner can insert/read; superadmin can read; nobody else
drop policy if exists "vd owner insert" on storage.objects;
create policy "vd owner insert" on storage.objects for insert to authenticated
  with check (bucket_id = 'verificationdocuments' and (storage.foldername(name))[1] = auth.uid()::text);

drop policy if exists "vd owner select" on storage.objects;
create policy "vd owner select" on storage.objects for select to authenticated
  using (bucket_id = 'verificationdocuments' and (
    (storage.foldername(name))[1] = auth.uid()::text
    or public.is_superadmin(auth.uid())
  ));

drop policy if exists "vd owner delete" on storage.objects;
create policy "vd owner delete" on storage.objects for delete to authenticated
  using (bucket_id = 'verificationdocuments' and (storage.foldername(name))[1] = auth.uid()::text);

-- chatuploads: strict owner-only
drop policy if exists "cu owner insert" on storage.objects;
create policy "cu owner insert" on storage.objects for insert to authenticated
  with check (bucket_id = 'chatuploads' and (storage.foldername(name))[1] = auth.uid()::text);
drop policy if exists "cu owner select" on storage.objects;
create policy "cu owner select" on storage.objects for select to authenticated
  using (bucket_id = 'chatuploads' and (storage.foldername(name))[1] = auth.uid()::text);
drop policy if exists "cu owner delete" on storage.objects;
create policy "cu owner delete" on storage.objects for delete to authenticated
  using (bucket_id = 'chatuploads' and (storage.foldername(name))[1] = auth.uid()::text);

-- resumes: strict owner-only + job-poster read (via job_applications RLS handled at row level)
drop policy if exists "res owner insert" on storage.objects;
create policy "res owner insert" on storage.objects for insert to authenticated
  with check (bucket_id = 'resumes' and (storage.foldername(name))[1] = auth.uid()::text);
drop policy if exists "res owner select" on storage.objects;
create policy "res owner select" on storage.objects for select to authenticated
  using (bucket_id = 'resumes' and (
    (storage.foldername(name))[1] = auth.uid()::text or public.is_superadmin(auth.uid())
  ));

-- Public bucket helpers (avatars, covers, coursevideos, coursenotes, courseresources, certificates, books, bookcovers, postimages)
-- Public read is granted by bucket public=true. Insert: any authenticated user in their own folder for personal buckets.
-- Avatars/covers: owner-only insert into their folder
drop policy if exists "avatars owner insert" on storage.objects;
create policy "avatars owner insert" on storage.objects for insert to authenticated
  with check (bucket_id = 'avatars' and (storage.foldername(name))[1] = auth.uid()::text);
drop policy if exists "avatars owner update" on storage.objects;
create policy "avatars owner update" on storage.objects for update to authenticated
  using (bucket_id = 'avatars' and (storage.foldername(name))[1] = auth.uid()::text);

drop policy if exists "covers owner insert" on storage.objects;
create policy "covers owner insert" on storage.objects for insert to authenticated
  with check (bucket_id = 'covers' and (storage.foldername(name))[1] = auth.uid()::text);

-- Instructor content buckets (coursevideos/notes/resources): approved instructors or superadmin
drop policy if exists "instructor content insert" on storage.objects;
create policy "instructor content insert" on storage.objects for insert to authenticated
  with check (bucket_id in ('coursevideos','coursenotes','courseresources','bookcovers','books','postimages')
    and (public.is_superadmin(auth.uid())
      or exists(select 1 from public.profiles p where p.id = auth.uid() and (p.instructor_status = 'approved' or p.role in ('lawyer','law_firm','superadmin')))));

drop policy if exists "instructor content update" on storage.objects;
create policy "instructor content update" on storage.objects for update to authenticated
  using (bucket_id in ('coursevideos','coursenotes','courseresources','bookcovers','books','postimages'));
