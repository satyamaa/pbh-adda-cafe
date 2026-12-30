# The PBH Adda Café — Website + WhatsApp Ordering

## Included
- Premium responsive café homepage and digital menu
- Menu categories, item photos (image URL), cart and quantity controls
- Automatic total and WhatsApp order handoff
- Customer details stored by mobile number and looked up on return
- Admin dashboard: menu CRUD, orders, status updates, daily and all-time sales
- Downloadable QR code for the menu

## Run locally
Requirements: Node.js 20+ and npm.
```bash
npm install
npm run dev
```
Customer site: http://localhost:5173  
Admin: http://localhost:5173/admin  
API: http://localhost:4000

Production:
```bash
npm run build
npm start
```
Open http://localhost:4000.

## Set WhatsApp number
Create `.env` in the project root:
```env
VITE_WHATSAPP_NUMBER=91XXXXXXXXXX
```
Use country code + number, digits only, then restart Vite.

## Before launch
- The menu currently contains sample placeholder items and prices. Replace them with the approved NEW PBH Adda Café menu in Admin → Menu management.
- Add genuine item photo URLs in the admin menu editor.
- Admin login/authentication is not included yet. Protect `/admin` before public deployment.
- Use persistent disk/database storage on hosting; otherwise SQLite orders can be lost on redeploy.
- Set the live domain, WhatsApp number, HTTPS, and test order/QR flows.
- No online payment gateway is connected; customer order is saved and then handed to WhatsApp.
- Customer lookup is phone-number based; there is no OTP verification.
