with engineering_top as
(select metric_value
FROM employee_metrics
where department = 'Engineering' order by metric_value desc limit 1
),
marketing_top as
(select metric_value
FROM employee_metrics
where department = 'Marketing' order by metric_value desc limit 1
)

select abs((select metric_value from engineering_top) - (select metric_value from marketing_top)) as absolute_difference
