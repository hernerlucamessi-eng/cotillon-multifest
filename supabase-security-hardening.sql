-- Multifest: endurecimiento de permisos de Supabase.
-- ANTES DE EJECUTAR:
-- 1) En Supabase > Authentication > Users, copiá el UUID del usuario administrador.
-- 2) Reemplazá TODAS las apariciones de REEMPLAZAR_POR_UUID_ADMIN por ese UUID.
-- 3) Ejecutá este archivo en SQL Editor.
-- 4) Probá que el administrador puede editar y que un usuario común/no autenticado no puede escribir.
-- No uses una clave service_role en el navegador.

begin;

-- Permisos mínimos para el catálogo público y el administrador.
alter table public.products enable row level security;
revoke all on table public.products from anon, authenticated;
grant select on table public.products to anon, authenticated;
grant insert, update, delete on table public.products to authenticated;

drop policy if exists "Authenticated can manage products" on public.products;
drop policy if exists "Multifest admin manages products" on public.products;
create policy "Multifest admin manages products"
on public.products
for all
to authenticated
using (auth.uid() = 'c8acae6c-0af2-4c8d-9189-20bbaf4c2cab'::uuid)
with check (auth.uid() = 'c8acae6c-0af2-4c8d-9189-20bbaf4c2cab'::uuid);

drop policy if exists "Authenticated can upload product images" on storage.objects;
drop policy if exists "Authenticated can update product images" on storage.objects;
drop policy if exists "Authenticated can delete product images" on storage.objects;
drop policy if exists "Multifest admin uploads product images" on storage.objects;
drop policy if exists "Multifest admin updates product images" on storage.objects;
drop policy if exists "Multifest admin deletes product images" on storage.objects;

create policy "Multifest admin uploads product images"
on storage.objects for insert to authenticated
with check (
  bucket_id = 'product-images'
  and auth.uid() = 'c8acae6c-0af2-4c8d-9189-20bbaf4c2cab'::uuid
);

create policy "Multifest admin updates product images"
on storage.objects for update to authenticated
using (
  bucket_id = 'product-images'
  and auth.uid() = 'c8acae6c-0af2-4c8d-9189-20bbaf4c2cab'::uuid
)
with check (
  bucket_id = 'product-images'
  and auth.uid() = 'c8acae6c-0af2-4c8d-9189-20bbaf4c2cab'::uuid
);

create policy "Multifest admin deletes product images"
on storage.objects for delete to authenticated
using (
  bucket_id = 'product-images'
  and auth.uid() = 'c8acae6c-0af2-4c8d-9189-20bbaf4c2cab'::uuid
);

commit;
