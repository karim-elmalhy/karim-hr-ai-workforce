# Core status dictionary

Application statuses:
- new
- contacted
- no_response
- screening
- shortlisted
- interview_scheduled
- interview_attended
- no_show
- rejected
- offer_pending
- offer_accepted
- offer_declined
- hired
- withdrawn

Job statuses: draft, open, on_hold, closed, cancelled.

Important: status is the current stage; `activities`, `interviews`, and `offers` preserve the full history. No-show is an interview attendance outcome and may coexist with a later rescheduled interview.
