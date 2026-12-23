# n8n workflow specifications

## WF-01 Public application intake
Webhook -> validate payload -> verify job is open -> rate limit/CAPTCHA check -> upsert candidate -> create application -> store resume in private storage -> write activity -> respond with application reference.

## WF-02 CV parsing
Database trigger/webhook -> fetch private resume using short-lived signed URL -> extract PDF/DOCX text (OCR fallback) -> OpenRouter structured extraction -> validate JSON schema -> save parsed profile -> record ai_run.

## WF-03 Candidate screening
Application created or recruiter requests screening -> fetch job criteria + candidate profile -> evaluate only job-related evidence -> save score, strengths, gaps, evidence -> mark human review required. Never auto-reject.

## WF-04 Google Sheets sync
Scheduled or event-based -> select changed jobs/applications -> upsert rows using stable IDs -> record sync cursor/time -> retry failures. Avoid duplicating rows.

## WF-05 Interview reminders
Scheduled -> find interviews due within configured window -> draft/send approved reminders -> log message and activity.

## WF-06 Recruitment digest
Scheduled weekly -> aggregate funnel metrics -> generate concise summary -> deliver to authorized recruiter/manager.

## Credentials
Store Supabase service credentials, OpenRouter API key, Google OAuth credentials and webhook secrets in n8n credentials/environment secrets. Never commit credentials.
