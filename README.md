# The PBH Adda Café — V3

Premium responsive café menu with cart, item add feedback, pizza drink add-ons, delivery fee, coupon demo, WhatsApp order handoff, admin menu/order management and QR generation.

## Run locally
Use Node.js 22.x:
```bash
npm install
npm run dev
```

## V3 features
- Black, white and warm-gold premium design, responsive for mobile.
- Add-to-bag toast feedback and live bag item count.
- Pizza add-on quick picks; manage add-ons from the admin dashboard.
- Delivery is a flat ₹20 per order when Delivery is selected (never per item).
- Demo coupon `ADDA10`: 10% off when item subtotal is at least ₹500.
- Customer name, phone and order mode; order handoff through WhatsApp.
- Admin interface is not shown in public navigation. Open `/admin` directly.
- Admin menu management, order status, sales totals and QR generation.

## Before going live — important
1. In `src/App.jsx`, replace `CONFIG.whatsappNumber` with the café WhatsApp number in international digits (India: 91 followed by the number).
2. Replace `CONFIG.adminPin`. The included PIN `2468` is a demo only.
3. The current admin PIN and data are browser-side/localStorage only. This is **not secure authentication** and orders/products are not shared between customer devices. Before accepting real orders, connect a hosted database and server-side authentication (for example Supabase) and protect admin APIs.
4. The starter pizza items are based on the supplied pizza menu image. Add the remaining exact PDF menu items and approved photos through Admin. The sample add-on prices can also be edited in Admin.
5. The demo coupon is hard-coded as `ADDA10` and ₹500 minimum in `src/App.jsx`; configure real coupon rules before launch.

## Deploy to Vercel
- Import the GitHub repository.
- Framework preset: Vite
- Build command: `npm run build`
- Output directory: `dist`
- Node.js: 22.x
- `vercel.json` includes an SPA rewrite so `/admin` resolves to the app.


## V3.1 mobile UX update
- Fixed mobile bottom navigation: Home, Menu, Our Story and Cart.
- Checkout mode defaults to Delivery for new customers; Delivery option is shown first.
- Delivery fee remains a flat ₹20 per order.
- Cart includes a Suggested Items section with quick add buttons.
- Cart includes a prominent Add More Items action that returns to the menu while preserving the cart.
- Existing black/white/warm-gold theme and existing V3 functionality are retained.
\n\n## V3.3 Logo update\n- Added the official The PBH Adda Café logo to the header and footer.\n- Set the same logo as the browser favicon.\n

## V4.0 update
- Admin category management and product-wise delivery/takeaway switches.
- Daily/7-day/30-day sales summaries and CSV order export.
- Customer order history, repeat-last-order action and Adda Points.
- Admin-managed percentage/flat coupon rules.
- Table list, table status and individual table QR generation.
- Existing café logo and WhatsApp number retained.

Important: this version continues to use browser localStorage for demo/pilot data. It is not a secure multi-device production backend. Orders, customer records, loyalty balances, coupons and admin PIN require a hosted database and server-side authentication before public production use.


## V4.1 Supabase connection setup
This build includes the Supabase JS client and a client configuration module.
Set these environment variables in Vercel (and locally in a private .env file):
- VITE_SUPABASE_URL
- VITE_SUPABASE_ANON_KEY

Use the Project URL and publishable/anon key only. Never put a service_role or secret key in the browser.
Run `supabase-policies-v4.1.sql` in the Supabase SQL Editor after the base schema.
The current V4 app still retains localStorage as its working data store; this V4.1 package prepares the secure client connection and policy layer. The full app data migration and admin authentication are a separate integration step, not yet completed. Do not treat this as fully database-backed or production-ready.
