-- Run once: Supabase dashboard > SQL Editor > New query > paste all > Run

create table public.projects (
  id uuid primary key,
  owner uuid not null default auth.uid() references auth.users(id) on delete cascade,
  name text not null check (length(trim(name)) > 0),
  location text not null check (length(trim(location)) > 0),
  data jsonb not null,
  updated_at timestamptz not null default now()
);

-- Each signed-in user can see and change only their own projects
alter table public.projects enable row level security;

create policy "own projects" on public.projects
  for all to authenticated
  using (owner = auth.uid())
  with check (owner = auth.uid());

grant select, insert, update, delete on public.projects to authenticated;

-- Private storage for images and PDFs (10 MB per file)
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('project-files', 'project-files', false, 10485760,
        array['image/jpeg','image/png','image/webp','image/gif','image/heic','application/pdf']);

create policy "own files" on storage.objects
  for all to authenticated
  using (bucket_id = 'project-files' and (storage.foldername(name))[1] = auth.uid()::text)
  with check (bucket_id = 'project-files' and (storage.foldername(name))[1] = auth.uid()::text);
