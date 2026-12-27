# LioShop — starter version

A bilingual (Arabic/French), fashion-style storefront starter.

## Included
- Fashion storefront homepage: hero, categories, new arrivals, product grid, offers and customer reviews section.
- Arabic/French language switch and RTL/LTR layout.
- Product detail modal and shopping cart.
- Delivery form and WhatsApp order handoff (no online payment or COD workflow).
- Supabase client scaffold and example schema.
- Responsive layout for mobile and desktop.

## Run locally
1. Install Node.js 20+.
2. Copy `.env.example` to `.env` and fill in the Supabase URL, anon key and WhatsApp number.
3. Run `npm install`.
4. Run `npm run dev`.

## Important setup notes
- The admin dashboard is **not included in this first starter ZIP**; it is the next agreed module to implement.
- The storefront currently falls back to demo products if Supabase is not configured or the `products` query returns no rows.
- Existing LioShop database tables may already have a different schema. Do not run `supabase/schema.sql` against the live project until its current schema is inspected and reconciled.
- Set `VITE_WHATSAPP_NUMBER` to the store number in international format without `+` or spaces, e.g. `2126XXXXXXX`.
- Replace demo images, sample categories and review text with approved store content before publishing.
- This ZIP is source code only; it has not been deployed to GitHub or Vercel.
