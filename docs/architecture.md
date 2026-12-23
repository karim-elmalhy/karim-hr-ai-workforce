# Architecture

```mermaid
flowchart TD
  A[Public Careers Website] --> B[Application API]
  C[Recruiter Web Dashboard] --> D[Supabase Auth]
  D --> E[(PostgreSQL + RLS)]
  B --> E
  B --> F[Private CV Storage]
  E --> G[n8n Workflows]
  F --> G
  G --> H[CV Parser / OCR]
  H --> I[OpenRouter LLM]
  I --> E
  G --> J[Google Sheets Sync]
  C --> K[HR Assistant UI]
  K --> G
```

## Key design choices
- React app serves both public careers pages and authenticated recruiter pages.
- Supabase is the system of record; Google Sheets is a controlled integration/export surface, not the primary database.
- n8n handles async tasks, retries, notifications, and external integrations.
- AI output is stored with model/version metadata and evidence; human reviewers make decisions.
- Each company/personal workspace is isolated by `workspace_id` and RLS.
