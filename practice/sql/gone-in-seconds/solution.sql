select 
distinct session_id,
user_id,
session_duration_sec
 
FROM user_sessions
where session_duration_sec < 100
and EXTRACT(year from session_start) = '2026'
