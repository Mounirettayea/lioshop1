-- Additive LioShop1 compatibility migration.
-- This extends the existing LioShop products/categories tables; it does not drop data.

alter table public.products
  add column if not exists name_ar text,
  add column if not exists name_fr text,
  add column if not exists description_ar text,
  add column if not exists description_fr text,
  add column if not exists category text;

alter table public.categories
  add column if not exists name_ar text,
  add column if not exists name_fr text,
  add column if not exists image_url text,
  add column if not exists is_active boolean not null default true;

create table if not exists public.site_settings (
  id integer primary key default 1,
  whatsapp_number text,
  logo_url text,
  delivery_note_ar text,
  delivery_note_fr text,
  updated_at timestamptz not null default now(),
  constraint one_settings_row check (id = 1)
);

update public.categories set
  name_ar = case slug when 'femmes' then 'نسائي' when 'hommes' then 'رجالي' when 'enfants' then 'أطفال' else coalesce(name_ar,name) end,
  name_fr = case slug when 'femmes' then 'Femmes' when 'hommes' then 'Hommes' when 'enfants' then 'Enfants' else coalesce(name_fr,name) end;

update public.products p set
  name_ar = coalesce(p.name_ar, p.name),
  name_fr = coalesce(p.name_fr, p.name),
  category = coalesce(p.category, case c.slug when 'femmes' then 'نسائي' when 'hommes' then 'رجالي' when 'enfants' then 'أطفال' else c.name end)
from public.categories c where p.category_id = c.id;

insert into public.site_settings (id,whatsapp_number)
values (1,'212600000000')
on conflict (id) do nothing;

alter table public.site_settings enable row level security;
grant select on public.categories, public.products, public.site_settings to anon, authenticated;

drop policy if exists "Public can read active categories" on public.categories;
create policy "Public can read active categories" on public.categories for select to anon, authenticated using (is_active = true);

drop policy if exists "Public can read active products" on public.products;
create policy "Public can read active products" on public.products for select to anon using (is_active = true);

drop policy if exists "Public can read site settings" on public.site_settings;
create policy "Public can read site settings" on public.site_settings for select to anon, authenticated using (true);
