select 

concat (first_name, ' ', last_name) as full_name,
customer_id,
country
 
FROM customers
order by concat(first_name,' ', last_name), customer_id
