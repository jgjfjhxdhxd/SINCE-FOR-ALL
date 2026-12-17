# Since For All – Repair Notes

- Homepage course catalogue now loads published promotional/foundation courses for visitors and signed-in users instead of switching to a restrictive grade/track filter.
- Full-year offers remain excluded from the homepage catalogue and are shown only in the matching student's course area.
- Supabase session restoration now reads the persisted session with `auth.getSession()` first, avoiding a network-only `getUser()` call that could make a valid persisted login appear to fail during transient connectivity problems.
- Student profile loading retries briefly after authentication/OTP confirmation to accommodate the signup trigger completing and profile becoming readable.
- Signup and login errors are also printed into the page status area, not only a transient toast.
- Legacy database image paths beginning `assets/img/` are normalized to the actual `student/assets/` files.

## Verification limits

JavaScript syntax checks and HTML parsing passed. Database inspection confirmed published courses, public SELECT policy on courses, and the Auth trigger that creates student profiles and wallets. A real browser signup/OTP/login test was not completed in this environment; verify with a fresh test email on the deployed site before production use.

## Demo account

The demo Auth user must be created from Supabase Dashboard → Authentication → Users → Add user using the details in `DEMO_ACCOUNT_SETUP.md`, then email-confirmed and provisioned with the included SQL. The SQL alone does not create an Auth login/password.
