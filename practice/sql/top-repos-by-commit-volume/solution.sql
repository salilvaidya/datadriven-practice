with repo_list as
(select 
repo_name
FROM ci_builds 
where status = 'success'
and trigger <> 'pull_request'
group by 1),

commit_counts as
(select
rc.repo_name,
count(distinct commit_id) as commit_count

FROM repo_commits rc
JOIN repo_list rl 
on rc.repo_name = rl.repo_name
group by rc.repo_name
)
, repo_rank as
(select

repo_name,
commit_count,
rank() over  (order by commit_count desc) as standing

from commit_counts)

select * FROM repo_rank order by standing asc limit 4
