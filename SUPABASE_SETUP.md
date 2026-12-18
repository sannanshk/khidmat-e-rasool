# Khidmat-e-Rasool Committee – Supabase setup

## What this adds
- Private admin sign-in using Supabase Auth.
- Public read-only access to committee members, events, chanda and expenses.
- Only the user explicitly added to `admin_users` can create, edit or delete records.
- Existing Chatti Sharif 2026 records are imported by the SQL script.
- Member phone numbers are intentionally excluded from the public database.

## Setup
1. Create a free project at https://supabase.com/dashboard.
2. Open **SQL Editor → New query**.
3. Copy all of `supabase/schema.sql` into the editor and click **Run**.
4. Open **Authentication → Users → Add user** and create the one admin login using your own email and a strong password. Do not send the password in chat.
5. Copy that user's UUID from Authentication → Users.
6. In SQL Editor, run this statement after replacing the UUID:
   ```sql
   insert into public.admin_users (user_id)
   values ('PASTE-AUTH-USER-UUID-HERE');
   ```
7. Open **Project Settings → API** and copy the Project URL and **publishable/anon key**. Never use or share the service_role/secret key in browser code.
8. Send the Project URL and publishable/anon key here. These are intended for public browser use; do not send your password or service-role key.

## Current status
The SQL schema and migration are ready. The live site cannot securely connect to a database until the Supabase project URL/key are configured. GitHub Pages is static hosting; Supabase provides the database and authentication.
