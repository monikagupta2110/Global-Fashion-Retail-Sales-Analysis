create database fashion_retail;
use fashion_retail;
rename table customerss to customers;
rename table productss to products;
rename table storess to stores;
show tables;

# check number of rows in each table
select 'customers' as table_name, count(*) as total_rows from customers
union all 
select 'products' , count(*) from products
union all
select 'transactions', count(*) from transactions
union all
select 'stores', count(*) from stores
union all
select 'employees', count(*) from employees
union all
select 'discounts', count(*) from discounts;

#find earliest and latest transaction dates
select min(date) as first_transaction_date,
max(date) as last_transaction_date,
count(*) as total_transactions from transactions;

# calculate total revenue & average revenue per transaction
select count(*) as total_transactions,
sum(Quantity * Unit_Price ) as total_revenue,
round(sum(Quantity * Unit_Price)/count(*), 2) as avg_revenue_per_transaction
from transactions;

#How are sales performing over time (month-wise)?
select date_format(date, '%Y-%m') as sales_month,
count(*) as total_transactions,
sum(Quantity * Unit_Price) as total_revenue
from transactions group by sales_month order by sales_month;

select * from products;
select * from transactions;

#which products generate the higher revenue?
select p.product_id, p.category, p.sub_category, p.description_en,
sum(t.Quantity * t.unit_price ) as total_revenue
from transactions t join products p on t.product_id = p.product_id
group by p.product_id, p.category, p.sub_category, p.description_en
order by total_revenue desc limit 5;

#which product category generates the highest total revenue?
select p.category,
sum(t.Quantity * t.unit_price ) as total_revenue
from transactions t join products p on t.product_id = p.product_id
group by p.category order by total_revenue desc;

#which product generates the highest profit?
select p.product_id, p.category, p.sub_category, p.description_en ,
sum((t.unit_price - p.production_cost) * t.Quantity) as total_profit
from transactions t join products p on t.product_id = p.product_id
group by p.product_id, p.category, p.sub_category, p.description_en
order by total_profit desc limit 5;

#which store generates the highest total revenue?
select s.store_id, s.store_name, s.city, s.country,
sum(t.unit_price * t.Quantity ) as total_revenue,
count(t.invoice_id) as total_transactions
from transactions t join stores s on t.store_id = s.store_id
group by s.store_id, s.store_name, s.city, s.country
order by total_revenue desc;

#which customers geenerate the highest total revenue?
select c.customer_id, c.customer_name,
count(distinct t.invoice_id) as total_invoices,
sum(t.Quantity * t.unit_price) as total_revenue
from transactions t join customers c on t.customer_id = c.customer_id
group by c.customer_id,c.customer_name order by total_revenue desc limit 10;

# which employees contribute the most to company's revenue
select e.employee_id, e.employee_name, e.job_title,
count(distinct t.invoice_id ) as total_invoices,
sum(t.Quantity * t.unit_price) as total_revenue
from transactions t join employees e on t.employee_id = e.employee_id
group by e.employee_id , e.employee_name, e.job_title
order by total_revenue desc limit 10;

# which stores's employees generate the highest revenue?
select s.store_id, s.store_name, s.city, s.country,
count(distinct e.employee_id) as total_employee,
count(distinct t.invoice_id) as total_invoices,
sum(t.Quantity * t.unit_price) as total_revenue
from transactions t join employees e on t.employee_id = e.employee_id
join stores s on e.store_id = s.store_id
group by s.store_id, s.store_name, s.city, s.country
order by total_revenue desc;

#which discount percentage generates the highest revenue?
select d.discount, d.discount_description,
count(distinct t.invoice_id) as total_invoices,
sum(t.Quantity * t.unit_price) as total_revenue
from transactions t join discounts d on t.Discount = d.Discount
group by d.discount, d.discount_description
order by total_revenue desc;

#which category & sub-category perform best under discounts?
select p.category, p.sub_category, d.discount,
count(distinct t.invoice_id) as total_invoices,
sum(t.quantity * t.unit_price) as total_revenue
from transactions t join products p
on t.product_id = p.product_id join discounts d
on p.category = d.category and p.sub_category = d.sub_category
group by p.category, p.sub_category, d.discount
order by total_revenue desc limit 10;









