use tata1mg_db;

-- For October 2026, find total orders, delivered orders, revenue and average order value (AOV).

select count(order_id) as Total_orders from orders 
where year(order_datetime)= 2026 and month(order_datetime) = 10;

select count(order_id) as Delivered_orders from orders 
where order_status = "Delivered" and year(order_datetime)= 2026 and month(order_datetime) = 10;

select sum(order_value) as Total_revenue from orders 
where order_status = "Delivered" and year(order_datetime)= 2026 and month(order_datetime) = 10;

select round(sum(order_value)/count(order_id),2) as Average_order_value from orders
where year(order_datetime)= 2026 and month(order_datetime) = 10;

-- Last month at a glance
SELECT
    COUNT(*) AS total_orders,
    SUM(CASE WHEN order_status = 'Delivered' THEN 1 ELSE 0 END) AS delivered_orders,
    SUM(CASE WHEN order_status = 'Delivered' THEN order_value ELSE 0 END) AS revenue,
    ROUND(AVG(CASE WHEN order_status = 'Delivered' THEN order_value END), 2) AS aov
FROM orders
WHERE order_datetime >= '2026-10-01'
  AND order_datetime < '2026-11-01';

-- List the top 10 cities by total orders, with each city’s % share of all orders.

select *from customers;
select *from cities;
select *from orders;

select cities.city_name,count(orders.order_id) as Total_orders,
concat(round((count(orders.order_id)/(select count(order_id) from orders)) * 100,2),"%") as Percent_of_total
from cities join customers
on cities.city_id = customers.city_id
join orders  
on customers.customer_id = orders.customer_id
group by cities.city_name order by total_orders DESC limit 10;

-- For each express city, find the % of express orders delivered after 60 minutes.
with cte1 as (select cities.city_name, timestampdiff(minute,orders.order_datetime,orders.delivered_datetime) as minutes_taken
from cities join customers
using(city_id)
join orders 
using(customer_id)
where orders.delivery_type = "Express")

select city_name, round((sum(minutes_taken >60)/count(minutes_taken))*100,2) as percent_of_late_express_orders from cte1
group by city_name order by percent_of_late_express_orders desc;

-- Compare Fever & Cold sales in Sep–Oct 2026 with Sep–Oct 2025, by region, with YoY growth %.

select * from products;
select * from orders;
select * from order_items;


with cte1 as (select cities.region,
orders.order_datetime,
order_items.quantity * order_items.unit_price as sales
from cities join customers
using(city_id)
join orders
using(customer_id)
join order_items
using(order_id)
join products
using(product_id)
where products.category = "Fever & Cold"
and order_items.item_status = "Fulfilled"
and orders.order_status = "Delivered"),

cte2025 as (select region , sum(sales) as sales_25
from cte1 where order_datetime >= "2025-09-01" and order_datetime <= "2025-10-31"
group by region),

cte2026 as (select region , sum(sales) as sales_26
from cte1 where order_datetime >= "2026-09-01" and order_datetime <= "2026-10-31"
group by region)

select cte2025.region,cte2025.sales_25,cte2026.sales_26,
round(((cte2026.sales_26 - cte2025.sales_25)/cte2025.sales_25) * 100,2) as YoY_growth
from cte2025 join cte2026 
using(region)
order by YoY_growth desc;












