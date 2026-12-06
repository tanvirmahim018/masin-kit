# MASIN KIT (Vercel + Supabase)
Static storefront + admin panel. No build step.

## Setup (about 10 minutes)
1. Create a project at supabase.com.
2. SQL Editor: run `supabase/schema.sql`, then `supabase/seed.sql`.
3. Authentication > Users > Add user: `tanvirhasan11223344@gmail.com` + a strong password. Then Authentication > Sign In / Providers: turn OFF "Allow new users to sign up".
4. Project Settings > API: copy the Project URL and `anon` key into `public/config.js`.
5. Push this folder to GitHub, import it in Vercel (Framework: Other, no build command, output directory `public`), deploy. Or run `vercel --prod`.
6. Admin: `https://YOUR-SITE/admin`. Add more admins by inserting their email into the `admins` table (and creating the user).

## Security model
- Only emails in `admins` can write products, categories, settings, images, or read orders (Row Level Security).
- Customers place orders only through `place_order()`, which recomputes prices, totals and stock on the server.
- The bKash QR is static: check each TrxID in your bKash app before shipping.

## What's inside
```
public/            the website (deploy this folder)
  index.html       storefront (cart, checkout, bKash QR)
  admin.html       admin panel (orders, products, categories, settings)
  app.js admin.js style.css config.js robots.txt
  img/             logo, banner, bKash QR, 10 starter product photos
supabase/          schema.sql (tables, security, order function, storage) + seed.sql (starter data)
standalone/        masin-kit-demo.html, a single-file preview with no database (open in a browser)
source-assets/     your original logo, banner and bKash QR files
vercel.json        clean URLs + security headers
```
Footer credit ("Elegant Events & Services") is built into `public/app.js` (search `elegant-events-rosy`).
