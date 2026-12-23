# Karim HR AI Workforce

Starter project for an AI-assisted recruitment and HR workforce platform.

## Stack
- React + TypeScript + Vite
- Supabase schema and Row Level Security starter migration
- n8n workflow specifications
- Google Sheets synchronization design

## Project structure
- `src/pages`: dashboard, jobs, candidate CRM, public careers and application pages
- `supabase/migrations`: initial database schema
- `docs`: architecture, recruitment metrics, n8n workflows, Google Sheets mapping and data dictionary

## Current status
This is an early UI/database starter. Demo data is not connected to Supabase yet. Configure Supabase, implement secure public application intake, and review workspace authorization policies before production use. Never commit secrets.

## Local setup
1. Install Node.js 20 or later.
2. Run `npm install`.
3. Copy `.env.example` to `.env` and add the required public Supabase settings.
4. Run `npm run dev`.

Do not put Supabase service-role keys or model-provider API keys in frontend environment variables.
