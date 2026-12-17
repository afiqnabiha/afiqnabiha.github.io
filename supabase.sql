-- Jalankan di Supabase > SQL Editor
create table profile (id int primary key, headline text, about text, photo_url text);
create table certificates (id uuid primary key default gen_random_uuid(), title text, issuer text, date text, image_url text, sort bigint default 0);
create table achievements (id uuid primary key default gen_random_uuid(), title text, big text, description text, image_url text, sort bigint default 0);

alter table profile enable row level security;
alter table certificates enable row level security;
alter table achievements enable row level security;

-- Pengunjung boleh membaca, hanya user login (Anda) yang boleh mengubah
create policy "read profile" on profile for select using (true);
create policy "read certs" on certificates for select using (true);
create policy "read ach" on achievements for select using (true);
create policy "write profile" on profile for all to authenticated using (true) with check (true);
create policy "write certs" on certificates for all to authenticated using (true) with check (true);
create policy "write ach" on achievements for all to authenticated using (true) with check (true);

-- Storage: buat bucket PUBLIC bernama "media", lalu:
insert into storage.buckets (id, name, public) values ('media','media',true) on conflict do nothing;
create policy "public read media" on storage.objects for select using (bucket_id='media');
create policy "auth upload media" on storage.objects for insert to authenticated with check (bucket_id='media');
create policy "auth delete media" on storage.objects for delete to authenticated using (bucket_id='media');
-- PENTING: setelah membuat akun admin di Authentication > Users, matikan "Allow new users to sign up"
-- agar orang lain tidak bisa mendaftar dan mengedit website Anda.
