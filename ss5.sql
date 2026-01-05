-- b1
create table products (
    product_id int,
    product_name varchar(255),
    price decimal(10,2),
    stock int,
    status enum('active', 'inactive')
);

select *
from products;

select *
from products
where status = 'active';

select *
from products
where price > 1000000;

select *
from products
where status = 'active'
order by price asc;


-- b2
create table customers (
    customer_id int,
    full_name varchar(255),
    email varchar(255),
    city varchar(255),
    status enum('active', 'inactive')
);

select *
from customers;

select *
from customers
where city = 'TP.HCM';

select *
from customers
where status = 'active'
  and city = 'Hà Nội';

select *
from customers
order by full_name asc;


-- b3
create table orders (
    order_id int,
    customer_id int,
    total_amount decimal(10,2),
    order_date date,
    status enum('pending', 'completed', 'cancelled')
);

select *
from orders
where status = 'completed';

select *
from orders
where total_amount > 5000000;

select *
from orders
order by order_date desc
limit 5;

select *
from orders
where status = 'completed'
order by total_amount desc;


-- b4
alter table products
add sold_quantity int;

select *
from products
order by sold_quantity desc
limit 10;

select *
from products
order by sold_quantity desc
limit 5 offset 10;

select *
from products
where price < 2000000
order by sold_quantity desc;


-- b5
select *
from orders
where status != 'cancelled'
order by order_date desc
limit 5 offset 0;

select *
from orders
where status != 'cancelled'
order by order_date desc
limit 5 offset 5;

select *
from orders
where status != 'cancelled'
order by order_date desc
limit 5 offset 10;


-- b6
select *
from products
where status = 'active'
  and price between 1000000 and 3000000
order by price asc
limit 10 offset 0;

select *
from products
where status = 'active'
  and price between 1000000 and 3000000
order by price asc
limit 10 offset 10;
