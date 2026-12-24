-- VanNota: Template Global (semua pengguna)
-- Jalankan sekali di Supabase Dashboard > SQL Editor (project yang sama dengan vannota_global).
-- Sesudah itu buat 1 user admin di Authentication > Users (email + kata sandi),
-- lalu login dari Mode Admin VanNota > Template Global memakai email/kata sandi itu.
-- Baca: publik (anon). Tambah/ubah/hapus: hanya user terautentikasi (admin).
-- Jangan pernah menaruh service_role key di aplikasi.

create table if not exists public.vannota_templates_global (
    id uuid primary key default gen_random_uuid(),
    nama text not null check (char_length(nama) between 1 and 60),
    html text not null check (char_length(html) between 1 and 500000),
    data jsonb not null default '{}'::jsonb,
    ml numeric not null default 0,
    mr numeric not null default 0,
    logo text not null default '',
    logo_size integer not null default 75 check (logo_size between 20 and 100),
    diperbarui timestamptz not null default now()
);

alter table public.vannota_templates_global enable row level security;

drop policy if exists "vannota templates global baca publik" on public.vannota_templates_global;
create policy "vannota templates global baca publik"
    on public.vannota_templates_global
    for select
    to anon, authenticated
    using (true);

drop policy if exists "vannota templates global tulis admin" on public.vannota_templates_global;
create policy "vannota templates global tulis admin"
    on public.vannota_templates_global
    for insert
    to authenticated
    with check (true);

drop policy if exists "vannota templates global ubah admin" on public.vannota_templates_global;
create policy "vannota templates global ubah admin"
    on public.vannota_templates_global
    for update
    to authenticated
    using (true)
    with check (true);

drop policy if exists "vannota templates global hapus admin" on public.vannota_templates_global;
create policy "vannota templates global hapus admin"
    on public.vannota_templates_global
    for delete
    to authenticated
    using (true);
