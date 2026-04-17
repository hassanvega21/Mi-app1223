-- Añade permisos y política para rol authenticated (además de anon en migración previa).
-- Ejecuta en el SQL Editor si ya aplicaste solo la primera migración.

grant usage on schema public to anon, authenticated;
grant select, insert, update, delete on table public.products to anon, authenticated;

drop policy if exists "allow_all_authenticated" on public.products;
create policy "allow_all_authenticated"
  on public.products
  for all
  to authenticated
  using (true)
  with check (true);
