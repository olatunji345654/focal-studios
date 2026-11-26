FOCAL STUDIOS — COMPLETE REDESIGN PACKAGE
========================================

WHAT IS INCLUDED
- Premium responsive website homepage
- Dedicated pages for Photography, Videography, Equipment Rentals, Drone Piloting, Consultation & Training, and Livestreaming
- Original service rates and descriptions transcribed from the supplied website ZIP
- Dynamic Portfolio gallery
- Dynamic Creative Team profiles, seeded with the four original names/titles
- CEO login page and dashboard
- Portfolio upload/edit/delete and publish/unpublish
- Creative team photo upload/edit/delete and publish/unpublish
- Booking enquiry form that saves requests
- CEO booking inbox with status updates (pending/contacted/confirmed/declined)
- Supabase SQL with row-level security and public image bucket
- Two original JPG files supplied in the ZIP copied to assets/images/originals

IMPORTANT HONEST LIMITATIONS
This is a complete application package, but it cannot be fully live until you create/configure its Supabase backend. I cannot create a Supabase account or provision your private project from this chat.
The supplied original ZIP contained two image files and HTML references to additional missing files under an "images/" directory. The two available JPGs are preserved; missing portfolio/team photos are not invented.
The booking form records a preferred date request. It does NOT automatically guarantee availability or confirm a date. The CEO must review the request and mark it confirmed only after checking availability and contacting the customer.
The original PHP backend depended on a MySQL server and will not run on Netlify. This package replaces that form storage with Supabase, which works with Netlify static hosting.

SETUP — DO THESE IN ORDER
1. Create a Supabase project at https://supabase.com/ (free tier may be sufficient to start).
2. In Supabase, open SQL Editor, create a new query, paste all of SUPABASE-SETUP.sql and run it.
3. In Supabase > Project Settings > API, copy the Project URL and anon/public key.
4. Open assets/js/config.js and replace:
   PASTE_SUPABASE_PROJECT_URL_HERE
   PASTE_SUPABASE_ANON_PUBLIC_KEY_HERE
   with the two values from Supabase. Do not use the service_role key.
5. In Supabase > Authentication > Providers / Sign-in settings, disable public email sign-ups (invite-only / no public registration).
6. In Supabase > Authentication > Users, add the CEO's email and set a strong password. Do not share it in the website files.
7. Test locally by opening index.html using VS Code Live Server. Test booking submission, CEO login, image upload, edit/delete and public display.
8. Upload the whole contents of this package to the connected GitHub repository, preserving folders, then let Netlify deploy.
9. Test the deployed site and booking flow before announcing it.

NETLIFY
- Publish directory: .
- Build command: leave blank.
- Keep assets/, service HTML files, admin.html, and SUPABASE-SETUP.sql at the project root.
- Do not upload only individual files flattened together. Preserve the folder structure.

ORIGINAL PHOTOS
The two provided originals are in assets/images/originals/. The original HTML referenced more images that were not included in the ZIP. Use the CEO dashboard to upload the missing original portfolio and creative-team photographs when available.

SECURITY
- Do not place a Supabase service_role key in frontend code.
- Create only the CEO user; disable public sign-up.
- Use a unique strong CEO password.
- Keep SUPABASE-SETUP.sql with the project for reference, but do not expose private credentials.
