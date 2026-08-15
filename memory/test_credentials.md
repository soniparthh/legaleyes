# LegalLens — Test Credentials

## SuperAdmin
- Email: `superadmin@legallens.local`
- Password: `Admin@Legal6682!`
- Role: `superadmin`
- Access: SuperAdmin panel (/superadmin/) + all admin functions

## Demo Student (auto-created during smoke test)
- Email: `demo1786793667@legallens.io`
- Password: `TestPass123!`
- Role: `general_public`
- Has: enrollment + completed lesson + passed quiz + earned certificate for "Fundamentals of the Indian Constitution"

## Notes
- Email confirmation is **skipped** on registration (backend uses service_role to auto-confirm)
- Password reset via Supabase requires SMTP config in the Supabase Dashboard
- To create additional users: register on the app or use the backend `/api/signup` endpoint
