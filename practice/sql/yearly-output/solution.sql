select 
extract(Year from publish_date),
count(distinct content_id) as itemps_published,
avg(duration_seconds) as avg_duration
FROM content_items
where extract(Year from publish_date) IS NOT NULL
group by extract(Year from publish_date)
order by extract(Year from publish_date) ASC;
