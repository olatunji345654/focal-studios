-- FOCAL STUDIOS PRICE MANAGER MIGRATION
-- Run once in Supabase SQL Editor. Keeps existing tables and content intact.
create table if not exists public.service_prices (
  id uuid primary key default gen_random_uuid(),
  service_key text not null check (service_key in ('photography','videography','live','rentals','consulting','specialized')),
  item_name text not null,
  price_text text not null,
  sort_order integer not null default 0,
  published boolean not null default true,
  created_at timestamptz not null default now()
);
alter table public.service_prices enable row level security;
drop policy if exists "Public can view published service prices" on public.service_prices;
create policy "Public can view published service prices" on public.service_prices for select using (published = true);
drop policy if exists "CEO can manage service prices" on public.service_prices;
create policy "CEO can manage service prices" on public.service_prices for all to authenticated using (true) with check (true);
