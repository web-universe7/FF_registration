# FF Squad Tournament Registration Portal

## Files Included
- `index.html` — Player registration form with compulsory fields, Yes/No screenshot toggle, mobile number status lookup, and live payment verification notification.
- `payment.html` — PhonePe QR code and payment instructions, linked from the registration form.
- `phonepe-qr.jpeg` — PhonePe QR image displayed on the payment page.
- `admin.html` — Admin login page and payment proof verification dashboard (`Yes (Payment Confirmed)` / `No (Declined)`).
- `config.js` — Supabase project URL and public anon key configuration.
- `style.css` — Dark-mode + gold theme styling.
- `supabase_setup.sql` — SQL script to create the `ff_registrations` table, Row Level Security policies, and Realtime publication.

## Quick Setup
1. Open your Supabase project -> **SQL Editor** and run `supabase_setup.sql`.
2. Go to **Storage** -> **New Bucket** -> name it `payment-proofs` -> enable **Public bucket** -> add Storage policies allowing `anon` users to `INSERT` and `SELECT`.
3. Go to **Authentication** -> **Users** -> **Add User** to create your Admin email and password.
4. Open `config.js` in VS Code and paste your `SUPABASE_URL` and `SUPABASE_ANON_KEY` from **Project Settings -> API**.
5. Upload all project files (including `payment.html` and `phonepe-qr.jpeg`) to a GitHub repository and enable **GitHub Pages** under **Settings -> Pages**.
