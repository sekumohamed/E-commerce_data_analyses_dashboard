select gender, sum(purchase_amount) as revenue
from customer
group by gender

select customer_id,purchase_amount
from customer
where discount_applied='Yes' and purchase_amount>=(select avg(purchase_amount) from customer)

select * from customer

select top 5 item_purchased,round(avg(review_rating),2) as avg_review
from customer
group by item_purchased
order by avg_review desc

select shipping_type, avg(purchase_amount) as avg_revenue_based_on_shipping_type
from customer
where shipping_type in ('Standard','Express')
group by shipping_type

select subscription_status,
count(customer_id) as total_count,
avg(purchase_amount) as avg_revenue,
sum(purchase_amount) as total_revenue
from customer
group by subscription_status

select top 5 item_purchased,
100*sum(case when discount_applied='Yes' then 1 else 0 end)/count(*) as percent_purchase
from customer
group by item_purchased
order by percent_purchase desc

with  customer_type as(
select customer_id,previous_purchases,
case 
	when previous_purchases=1 then 'New'
	when previous_purchases between 2 and 10 then 'Returning'
	else 'Loyal'
end as customer_segment
from customer
)

select customer_segment, count(*) as total_customers
from customer_type
group by customer_segment;


with item_counts as (
select category, item_purchased,
count(customer_id) as total_orders,
ROW_NUMBER() over(partition by category order by count(customer_id) desc) as item_rank
from customer
group by category,item_purchased
)
select item_rank,
category,
item_purchased,
total_orders
from item_counts
where item_rank<=3;

select subscription_status,
count(customer_id) as repeat_buyers
from customer
where previous_purchases>5
group by subscription_status

select age_group,sum(purchase_amount) as total_revenue_by_age
from customer
group by age_group
order by total_revenue_by_age desc 