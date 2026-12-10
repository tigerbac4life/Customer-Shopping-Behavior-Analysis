use customer_behavior;

-- Q1 - Total revenue by Male and Female ?

SELECT gender, SUM(purchase_amount) as total_revenue
FROM customer
GROUP BY gender;

-- Q2 - Which customers used a discount but still spent more than the average purchase amount ? 
SELECT customer_id, purchase_amount
FROM customer
WHERE 	discount_applied = "Yes" AND 
		purchase_amount > (SELECT AVG(purchase_amount)
							FROM customer)
; 

-- Q3 - TOP 5 products with highest avg rating. 
with cte as (
	SELECT round(avg(review_rating),2) as average_rating
    FROM customer
    GROUP BY item_purchased
    ORDER BY round(avg(review_rating),2) DESC
    limit 5
)
SELECT item_purchased, round(avg(review_rating),2) as average_rating
FROM customer
group by item_purchased
HAVING ROUND(AVG(review_rating), 2) IN (
    SELECT average_rating
    FROM cte
)
order by average_rating DESC
;

-- Q4 - Compare the AVERAGE purchase amounts between Standard and Express Shipping 
SELECT shipping_type, AVG(purchase_amount) as average_purchase_amount
FROM customer
WHERE shipping_type IN ('Express','Standard')
GROUP BY shipping_type; 

-- Q5 - Compare average spend and total revenue between Subscribers and Non-sub
SELECT 	subscription_status, count(customer_id) as "total customer" , 
		avg(purchase_amount) as "average_purchase_amount", 
        sum(purchase_amount)as "total_purchase_amount"
FROM customer
GROUP BY subscription_status;

-- Q6 - Top 5 products have percentage of purchased with discounts. 
SELECT item_purchased,
		ROUND(100*sum(case when discount_applied = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),2) as "discount_rate"
FROM customer
GROUP BY item_purchased
ORDER BY discount_rate DESC
LIMIT 5;  

-- Q7 - Segment Customer into New, Returning, Loyal based on total number of purchases -> show count of each
with customer_type as (
	select customer_id, previous_purchases, 
    case 
		when previous_purchases = 1 then 'new'
        when previous_purchases between 2 and 10 then 'Returning'
        else 'Loyal'
	end as type_of_customer
	from customer
)
select type_of_customer, count(customer_id) as "Total customers"
from customer_type
group by type_of_customer;

-- Q8 - Customers who are repeated buyers but not subscribed ?
Select subscription_status, count(customer_id)
FROM customer
WHERE previous_purchases > 5
group by subscription_status
;

-- Q10 - Revenue contribution of each age group.
Select age_group, sum(purchase_amount)
From customer
group by  age_group
order by sum(purchase_amount) DESC;






