-- FOCAL STUDIOS DATABASE SETUP
-- Run this whole script in Supabase > SQL Editor > New query.
create extension if not exists pgcrypto;

create table if not exists public.portfolio (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  category text,
  description text,
  image_url text not null,
  published boolean not null default false,
  created_at timestamptz not null default now()
);

create table if not exists public.team_members (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  title text not null,
  image_url text not null,
  sort_order integer not null default 0,
  published boolean not null default false,
  created_at timestamptz not null default now()
);

create table if not exists public.bookings (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  email text not null,
  phone text,
  service text not null,
  preferred_date date,
  message text,
  status text not null default 'pending' check (status in ('pending','contacted','confirmed','declined')),
  created_at timestamptz not null default now()
);

alter table public.portfolio enable row level security;
alter table public.team_members enable row level security;
alter table public.bookings enable row level security;

drop policy if exists "Public can view published portfolio" on public.portfolio;
create policy "Public can view published portfolio" on public.portfolio for select using (published = true);
drop policy if exists "CEO can manage portfolio" on public.portfolio;
create policy "CEO can manage portfolio" on public.portfolio for all to authenticated using (true) with check (true);

drop policy if exists "Public can view published team" on public.team_members;
create policy "Public can view published team" on public.team_members for select using (published = true);
drop policy if exists "CEO can manage team" on public.team_members;
create policy "CEO can manage team" on public.team_members for all to authenticated using (true) with check (true);

drop policy if exists "Visitors can submit booking requests" on public.bookings;
create policy "Visitors can submit booking requests" on public.bookings for insert to anon, authenticated with check (status = 'pending');
drop policy if exists "CEO can view and manage bookings" on public.bookings;
create policy "CEO can view and manage bookings" on public.bookings for all to authenticated using (true) with check (true);

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('focal-media', 'focal-media', true, 8388608, array['image/jpeg','image/png','image/webp'])
on conflict (id) do nothing;

drop policy if exists "Public can view Focal media" on storage.objects;
create policy "Public can view Focal media" on storage.objects for select using (bucket_id = 'focal-media');
drop policy if exists "CEO can upload Focal media" on storage.objects;
create policy "CEO can upload Focal media" on storage.objects for insert to authenticated with check (bucket_id = 'focal-media');
drop policy if exists "CEO can update Focal media" on storage.objects;
create policy "CEO can update Focal media" on storage.objects for update to authenticated using (bucket_id = 'focal-media') with check (bucket_id = 'focal-media');
drop policy if exists "CEO can delete Focal media" on storage.objects;
create policy "CEO can delete Focal media" on storage.objects for delete to authenticated using (bucket_id = 'focal-media');

-- Seed the four names and titles recovered from the supplied original homepage.
-- Add their photos from the CEO dashboard after the first login.
insert into public.team_members (name, title, image_url, sort_order, published)
select v.name, v.title, '', v.sort_order, false
from (values
 ('Adedayo Adelumola','Creative Director',1),
 ('Isaac Idowu','Editor',2),
 ('Oluwanifemi Zoe’ra','Motion Editor',3),
 ('Mary Taiwo','Motion Editor',4)
) as v(name,title,sort_order)
where not exists (select 1 from public.team_members t where t.name = v.name);
