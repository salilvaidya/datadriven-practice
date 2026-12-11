with token_ranking as 
(select 
*,
row_number() over (partition by owner_id order by last_used desc) as rn
FROM api_tokens 
)

select 
*

FROM token_ranking
where rn = 1
