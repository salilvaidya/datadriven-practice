with errors as
(
select
first_at::date error_date,
count(*) as error_count
 
FROM err_tracks
group by first_at::date
)

select 
  error_date,
  error_count,
  lag(error_count) over (order by error_date) as prev_count,
  error_count - lag(error_count) over (order by error_date) as day_over_day_change

from errors
