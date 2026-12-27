# LioShop1

Bilingual Arabic/French fashion storefront connected to the LioShop Supabase database.

## Included
- Fashion storefront homepage with hero, database-driven categories, product grid, offers and customer reviews section.
- Arabic/French language switch with RTL/LTR layout.
- Product detail modal and shopping cart.
- Delivery form and WhatsApp order handoff (no online payment or COD workflow).
- Supabase integration for active products and categories.
- Responsive layout for mobile and desktop.

## Run locally
1. Install Node.js 20+.
2. Copy `.env.example` to `.env` and set the Supabase URL, publishable/anon key and store WhatsApp number.
3. Run `npm install`.
4. Run `npm run dev`.

## Database
The storefront uses the existing Supabase project connected to this deployment. Its public tables are `products`, `categories`, and `site_settings`. The three active categories are Femmes, Hommes and Enfants. Product and category content is loaded from Supabase; demo products are not used as a storefront fallback.

## Important
- The admin dashboard is not included in this starter.
- Set `VITE_WHATSAPP_NUMBER` to the store number in international format without `+` or spaces (for example `2126XXXXXXX`).
- The cart sends the order details to WhatsApp; it does not create an order record in the database.
