-- Initial LioShop schema. Review and adapt to the existing project before running.
create table if not exists public.products (
  id uuid primary key default gen_random_uuid(),
  name_ar text not null,
  name_fr text,
  description_ar text,
  description_fr text,
  category text,
  price numeric(10,2) not null default 0,
  compare_at_price numeric(10,2),
  image_url text,
  image_urls text[] default '{}',
  is_active boolean not null default true,
  is_new_arrival boolean not null default false,
  is_best_seller boolean not null default false,
  is_promotion boolean not null default false,
  created_at timestamptz not null default now()
);
create table if not exists public.categories (
  id uuid primary key default gen_random_uuid(),
  name_ar text not null,
  name_fr text,
  image_url text,
  is_active boolean not null default true
);
create table if not exists public.site_settings (
  id integer primary key default 1,
  whatsapp_number text,
  logo_url text,
  delivery_note_ar text,
  delivery_note_fr text,
  updated_at timestamptz not null default now(),
  constraint one_settings_row check (id = 1)
);
-- Do not run this schema over an existing production database without checking
-- its current tables/columns and taking a backup first.
