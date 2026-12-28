-- Sasdadit public shared file bucket.
-- Run in Supabase SQL Editor.
insert into storage.buckets (id, name, public, file_size_limit)
values ('public-files', 'public-files', true, 26214400)
on conflict (id) do update
set public = true, file_size_limit = 26214400;

-- Public visitors can list files in the shared bucket.
create policy "Anyone can list Sasdadit files"
on storage.objects for select
to anon, authenticated
using (bucket_id = 'public-files');

-- Public visitors can upload files without an account.
create policy "Anyone can upload Sasdadit files"
on storage.objects for insert
to anon, authenticated
with check (bucket_id = 'public-files');
