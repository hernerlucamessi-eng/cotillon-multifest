-- Ejecutar en Supabase > SQL Editor.
create extension if not exists pgcrypto;
create table if not exists public.products (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  price numeric(12,2) not null default 0,
  old_price numeric(12,2),
  description text,
  image_url text,
  categories text[] not null default '{}',
  active boolean not null default true,
  featured boolean not null default false,
  created_at timestamptz not null default now()
);
alter table public.products enable row level security;
drop policy if exists "Public can read published products" on public.products;
create policy "Public can read published products" on public.products for select using (active = true);
drop policy if exists "Authenticated can manage products" on public.products;
-- No otorgar permisos genéricos a cualquier usuario autenticado. Ejecutar supabase-security-hardening.sql.

insert into storage.buckets (id,name,public,file_size_limit,allowed_mime_types)
values ('product-images','product-images',true,5242880,array['image/jpeg','image/png','image/webp'])
on conflict (id) do update set public=true;
drop policy if exists "Public can view product images" on storage.objects;
create policy "Public can view product images" on storage.objects for select using (bucket_id='product-images');
drop policy if exists "Authenticated can upload product images" on storage.objects;
-- Las políticas de escritura de Storage se definen en supabase-security-hardening.sql.
drop policy if exists "Authenticated can update product images" on storage.objects;

drop policy if exists "Authenticated can delete product images" on storage.objects;

