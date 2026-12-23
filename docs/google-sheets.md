# Google Sheets integration

Recommended workbook tabs:

1. `Jobs`: job_id, workspace_id, job_title, department, headcount, salary_min, salary_max, currency, status, opening_date, hiring_manager.
2. `Applications`: application_id, candidate_id, job_id, candidate_name, email, phone, source, applied_at, current_status, assigned_recruiter.
3. `Activities`: activity_id, application_id, activity_type, activity_date, outcome, notes, created_by.
4. `Interviews`: interview_id, application_id, round, scheduled_at, attendance_status, interviewer, evaluation_score, recommendation.
5. `Offers`: offer_id, application_id, offered_salary, sent_at, response_at, status.

Use UUID columns as stable keys. Sheets should be synchronized from Supabase through n8n. Avoid editing the same record independently in both systems unless conflict resolution is explicitly implemented.
