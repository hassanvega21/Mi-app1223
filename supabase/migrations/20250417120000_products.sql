-- Run in Supabase SQL Editor, or apply via: supabase db push (after link)
create extension if not exists "pgcrypto";

create table public.products (
  id uuid primary key default gen_random_uuid(),
  nombre text not null,
  detalle text not null,
  valor numeric(12,2) not null default 0,
  created_at timestamptz not null default now()
);

create index products_created_at_idx on public.products (created_at desc);

alter table public.products enable row level security;

-- Demo / learning only: allows unauthenticated API access. Tighten for production.
create policy "allow_all_anon"
  on public.products
  for all
  to anon
  using (true)
  with check (true);
