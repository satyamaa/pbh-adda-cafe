# The PBH Adda Café — Digital Menu Starter

## Run locally (Node.js 22)
```bash
npm install
npm run dev
```
Open the Vite URL shown in the terminal.

## Before publishing
1. Set `CONFIG.whatsappNumber` in `src/App.jsx` to the café WhatsApp number, digits only, with India country code 91.
2. Change the demo admin PIN (`2468`) in `src/App.jsx`.
3. Add the exact items, prices, sizes and images for Café Favourites, Quick Food, Chinese, Chai & Bites and Combo Cravings using Admin → Add item. The Pizza entries are seeded from the visible supplied Pizza reference.
4. This starter currently saves products, customers, cart and orders in browser localStorage. It is a preview/single-browser implementation, not secure multi-device production storage. Before live customer use, connect Supabase (database, storage and authentication) and move admin/order operations to protected server-side endpoints.

## Vercel
Framework preset: Vite. Build command: `npm run build`. Output directory: `dist`. Node.js: 22.x.
