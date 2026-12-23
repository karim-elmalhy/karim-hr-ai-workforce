-- Karim HR AI Workforce: initial multi-workspace recruitment schema
create extension if not exists pgcrypto;

create type public.workspace_type as enum ('company','personal');
create type public.workspace_role as enum ('owner','admin','recruiter','interviewer','viewer');
create type public.job_status as enum ('draft','open','on_hold','closed','cancelled');
create type public.application_status as enum (
  'new','contacted','no_response','screening','shortlisted',
  'interview_scheduled','interview_attended','no_show',
  'rejected','offer_pending','offer_accepted','offer_declined','hired','withdrawn'
);

create table public.workspaces (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  type public.workspace_type not null,
  created_at timestamptz not null default now()
);

create table public.workspace_members (
  workspace_id uuid not null references public.workspaces(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  role public.workspace_role not null default 'viewer',
  created_at timestamptz not null default now(),
  primary key (workspace_id,user_id)
);

create table public.jobs (
  id uuid primary key default gen_random_uuid(),
  workspace_id uuid not null references public.workspaces(id) on delete cascade,
  title text not null,
  slug text not null,
  department text,
  location text,
  employment_type text,
  description text,
  requirements jsonb not null default '[]',
  headcount integer not null default 1 check (headcount > 0),
  salary_min numeric(12,2),
  salary_max numeric(12,2),
  salary_currency text not null default 'EGP',
  salary_visibility text not null default 'internal' check (salary_visibility in ('internal','public','hidden')),
  status public.job_status not null default 'draft',
  hiring_manager text,
  recruiter_user_id uuid references auth.users(id) on delete set null,
  opening_date date,
  closing_date date,
  public_listing boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique(workspace_id,slug),
  check (salary_max is null or salary_min is null or salary_max >= salary_min)
);

create table public.candidates (
  id uuid primary key default gen_random_uuid(),
  workspace_id uuid not null references public.workspaces(id) on delete cascade,
  full_name text not null,
  email text,
  phone text,
  city text,
  linkedin_url text,
  experience_years numeric(4,1),
  education jsonb not null default '[]',
  skills jsonb not null default '[]',
  source text,
  consent_at timestamptz,
  privacy_notice_version text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.applications (
  id uuid primary key default gen_random_uuid(),
  workspace_id uuid not null references public.workspaces(id) on delete cascade,
  candidate_id uuid not null references public.candidates(id) on delete cascade,
  job_id uuid not null references public.jobs(id) on delete cascade,
  status public.application_status not null default 'new',
  applied_at timestamptz not null default now(),
  assigned_recruiter uuid references auth.users(id) on delete set null,
  last_contact_at timestamptz,
  response_status text check (response_status in ('replied','no_response','unknown')),
  notes text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique(candidate_id,job_id)
);

create table public.candidate_documents (
  id uuid primary key default gen_random_uuid(),
  workspace_id uuid not null references public.workspaces(id) on delete cascade,
  candidate_id uuid not null references public.candidates(id) on delete cascade,
  application_id uuid references public.applications(id) on delete cascade,
  storage_path text not null,
  file_name text not null,
  mime_type text,
  file_size_bytes bigint,
  document_type text not null default 'resume',
  created_at timestamptz not null default now()
);

create table public.screening_runs (
  id uuid primary key default gen_random_uuid(),
  workspace_id uuid not null references public.workspaces(id) on delete cascade,
  application_id uuid not null references public.applications(id) on delete cascade,
  model_name text,
  score numeric(5,2) check (score between 0 and 100),
  recommendation text,
  evidence jsonb not null default '[]',
  strengths jsonb not null default '[]',
  gaps jsonb not null default '[]',
  confidence numeric(4,3),
  human_reviewed_by uuid references auth.users(id),
  human_reviewed_at timestamptz,
  created_at timestamptz not null default now()
);

create table public.interviews (
  id uuid primary key default gen_random_uuid(),
  workspace_id uuid not null references public.workspaces(id) on delete cascade,
  application_id uuid not null references public.applications(id) on delete cascade,
  scheduled_at timestamptz,
  interview_type text,
  interviewer_names text[],
  status text not null default 'scheduled',
  attendance_status text check (attendance_status in ('attended','no_show','rescheduled','cancelled')),
  created_at timestamptz not null default now()
);

create table public.interview_feedback (
  id uuid primary key default gen_random_uuid(),
  workspace_id uuid not null references public.workspaces(id) on delete cascade,
  interview_id uuid not null references public.interviews(id) on delete cascade,
  interviewer_user_id uuid references auth.users(id) on delete set null,
  competency_scores jsonb not null default '{}',
  overall_score numeric(5,2) check (overall_score between 0 and 100),
  strengths text,
  concerns text,
  recommendation text,
  submitted_at timestamptz not null default now()
);

create table public.offers (
  id uuid primary key default gen_random_uuid(),
  workspace_id uuid not null references public.workspaces(id) on delete cascade,
  application_id uuid not null references public.applications(id) on delete cascade,
  offered_salary numeric(12,2),
  currency text not null default 'EGP',
  sent_at timestamptz,
  response_at timestamptz,
  status text not null default 'draft' check (status in ('draft','pending','accepted','declined','expired','withdrawn')),
  created_at timestamptz not null default now()
);

create table public.activities (
  id uuid primary key default gen_random_uuid(),
  workspace_id uuid not null references public.workspaces(id) on delete cascade,
  actor_user_id uuid references auth.users(id) on delete set null,
  entity_type text not null,
  entity_id uuid not null,
  action text not null,
  details jsonb not null default '{}',
  created_at timestamptz not null default now()
);

create table public.ai_runs (
  id uuid primary key default gen_random_uuid(),
  workspace_id uuid not null references public.workspaces(id) on delete cascade,
  agent_name text not null,
  task_type text not null,
  model_name text,
  input_metadata jsonb not null default '{}',
  output_metadata jsonb not null default '{}',
  status text not null default 'queued',
  input_tokens integer,
  output_tokens integer,
  estimated_cost numeric(12,6),
  created_at timestamptz not null default now()
);

create index jobs_workspace_status_idx on public.jobs(workspace_id,status);
create index applications_workspace_status_idx on public.applications(workspace_id,status);
create index applications_job_idx on public.applications(job_id);
create index candidates_workspace_email_idx on public.candidates(workspace_id,email);
create index activities_entity_idx on public.activities(entity_type,entity_id,created_at desc);

-- RLS: authenticated users can access only records in their workspaces.
create or replace function public.is_workspace_member(target_workspace uuid)
returns boolean language sql stable security definer set search_path = public
as $$ select exists (
  select 1 from public.workspace_members wm
  where wm.workspace_id = target_workspace and wm.user_id = auth.uid()
); $$;

alter table public.workspaces enable row level security;
alter table public.workspace_members enable row level security;
do $$ declare t text; begin
  foreach t in array array['jobs','candidates','applications','candidate_documents','screening_runs','interviews','interview_feedback','offers','activities','ai_runs']
  loop execute format('alter table public.%I enable row level security',t);
  end loop;
end $$;

create policy "members read workspaces" on public.workspaces for select to authenticated
using (public.is_workspace_member(id));
create policy "members read memberships" on public.workspace_members for select to authenticated
using (public.is_workspace_member(workspace_id));

-- Initial member policies. Add role-specific write policies before production.
do $$ declare t text; begin
  foreach t in array array['jobs','candidates','applications','candidate_documents','screening_runs','interviews','interview_feedback','offers','activities','ai_runs']
  loop
    execute format('create policy "workspace members read %I" on public.%I for select to authenticated using (public.is_workspace_member(workspace_id))',t,t);
    execute format('create policy "workspace members insert %I" on public.%I for insert to authenticated with check (public.is_workspace_member(workspace_id))',t,t);
    execute format('create policy "workspace members update %I" on public.%I for update to authenticated using (public.is_workspace_member(workspace_id)) with check (public.is_workspace_member(workspace_id))',t,t);
  end loop;
end $$;

-- NOTE: Public application submission must go through a server-side Edge Function
-- or n8n webhook with validation, rate limiting, CAPTCHA, and explicit workspace/job checks.
-- Do not make candidate tables publicly writable.
