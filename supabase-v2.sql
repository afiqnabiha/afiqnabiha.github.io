-- Jalankan di Supabase > SQL Editor (setelah supabase.sql)
create table projects (id uuid primary key default gen_random_uuid(), title text, description text, tech text, link text, image_url text, sort bigint default 0);
create table gallery (id uuid primary key default gen_random_uuid(), caption text, category text, image_url text, sort bigint default 0);
create table messages (id uuid primary key default gen_random_uuid(), name text check (char_length(name)<=100), email text check (char_length(email)<=200), message text check (char_length(message)<=2000), created_at timestamptz default now());
alter table projects enable row level security;
alter table gallery enable row level security;
alter table messages enable row level security;
create policy "read projects" on projects for select using (true);
create policy "write projects" on projects for all to authenticated using (true) with check (true);
create policy "read gallery" on gallery for select using (true);
create policy "write gallery" on gallery for all to authenticated using (true) with check (true);
-- Pengunjung boleh mengirim pesan, tetapi hanya Anda (login) yang bisa membacanya
create policy "send message" on messages for insert to anon, authenticated with check (true);
create policy "read messages" on messages for select to authenticated using (true);
create policy "delete messages" on messages for delete to authenticated using (true);
