-- =============================================================================
-- Supabase: esquema completo para AchieversApp (productos)
-- Ejecuta TODO este archivo una vez en: Dashboard → SQL → New query → Run
-- Es idempotente en políticas e índice; la tabla solo se crea si no existe.
-- =============================================================================

create extension if not exists "pgcrypto";

create table if not exists public.products (
  id uuid primary key default gen_random_uuid(),
  nombre text not null,
  detalle text not null,
  valor numeric(12,2) not null default 0,
  created_at timestamptz not null default now()
);

create index if not exists products_created_at_idx
  on public.products (created_at desc);

alter table public.products enable row level security;

-- Permisos para roles que usa PostgREST / cliente con clave publicable o anon
grant usage on schema public to anon, authenticated;
grant select, insert, update, delete on table public.products to anon, authenticated;

drop policy if exists "allow_all_anon" on public.products;
create policy "allow_all_anon"
  on public.products
  for all
  to anon
  using (true)
  with check (true);

drop policy if exists "allow_all_authenticated" on public.products;
create policy "allow_all_authenticated"
  on public.products
  for all
  to authenticated
  using (true)
  with check (true);
