# Recruitment metrics and definitions

Metrics must be calculated from application/event records, not manually maintained counters.

- Applicants: distinct applications received for a job or date range.
- Contacted: applications with at least one logged outbound contact.
- Replied: candidates with a recorded reply.
- No response: contacted candidates with no response after the configured follow-up window.
- Interview scheduled: interviews with a scheduled status.
- Attended: interview attendance_status = attended.
- No-show: interview attendance_status = no_show.
- Offer pending: offer status = pending.
- Offer accepted / declined: offer response status.
- Hired: application status = hired.

Keep event history so a candidate can move between stages without losing previous activity. For multiple interview rounds, count interview records separately from unique candidates.
