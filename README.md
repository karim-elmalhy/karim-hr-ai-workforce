# Karim HR AI Workforce

A recruitment-first HR platform with a public careers site, candidate application portal, recruiter dashboard, AI-assisted screening, interview tracking, and Google Sheets integration.

## Stack
- React + TypeScript + Vite
- Supabase (Postgres, Auth, private Storage, RLS)
- n8n (automation workflows)
- OpenRouter (LLM gateway)
- Google Sheets (optional operational sync)

## Workspaces
- `company`: employer workspace (e.g. Virginia Olive)
- `personal`: personal recruiting workspace

All business records are scoped by `workspace_id`. Never expose service-role keys in the browser.

## Routes (planned)
- `/` public careers website
- `/jobs/:slug` public job details
- `/apply/:jobId` candidate application form
- `/login` recruiter login
- `/app` recruiter dashboard
- `/app/jobs` vacancy management
- `/app/candidates` candidate CRM
- `/app/pipeline` recruitment pipeline
- `/app/interviews` interviews and evaluations
- `/app/reports` recruitment analytics
- `/hr-assistant` AI assistant

## Local development
1. Install Node.js 20+.
2. `npm install`
3. Copy `.env.example` to `.env.local` and fill in Supabase public URL and anon key.
4. `npm run dev`

The starter UI currently uses demo data. Connect Supabase only after applying the SQL migration and configuring RLS.

## Initial build sequence
1. Database + RLS
2. Authentication + workspace membership
3. Jobs and candidate application portal
4. Candidate CRM + pipeline + activity log
5. Google Sheets sync through n8n
6. AI CV parsing and evidence-based screening
7. Interview scorecards and reporting

## Security
- Store CVs in a private Supabase Storage bucket.
- Validate file type and size server-side; scan uploads before parsing.
- Keep Supabase service role and OpenRouter keys in server-side secrets only.
- Obtain appropriate candidate privacy notice/consent and define retention/deletion rules.
- AI scores are decision support only; a human makes hiring decisions.
