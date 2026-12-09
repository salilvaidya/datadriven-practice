select
  distinct
  svc_name,
  case when svc_name like '%-%' then 'Multi-Component' else 'Single-Component' end as svc_class
  
  
  from svc_health
