create database food_insights_db;

use food_insights_db;
-- checkinhg acces for local infile (file inserting)
SHOW VARIABLES LIKE 'local_infile';
SHOW GLOBAL VARIABLES LIKE 'local_infile';

create table dim_customer(
customer_id varchar(50) primary key,
signup_date Date,
city varchar(100),
acquisition_channel  varchar(100));
-- inserting csv file 
LOAD DATA LOCAL INFILE 'C:/Users/prasa/OneDrive/Documents/My_projects/Food_insights/Data/dim_customer(1).csv'
INTO TABLE dim_customer
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

select * from dim_customer;

create table dim_delivery_partner_(
delivery_partner_id	 varchar(50) primary key,
partner_name varchar(100),
city	varchar(100),
vehicle_type varchar(100),
employment_type varchar(100),	
avg_rating decimal(3,2),
is_active text(10));

drop table dim_delivery_partner_;
LOAD DATA LOCAL INFILE 'C:/Users/prasa/OneDrive/Documents/My_projects/Food_insights/Data/dim_delivery_partner.csv'
INTO TABLE dim_delivery_partner_
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

select * from dim_delivery_partner_;

create table dim_menu_item(
menu_item_id	varchar(50),
restaurant_id	varchar(50),
item_name	  varchar(100),
category	varchar(100),
is_veg	varchar(20),
price  decimal(5,2));

LOAD DATA LOCAL INFILE 'C:/Users/prasa/OneDrive/Documents/My_projects/Food_insights/Data/dim_menu_item.csv'
INTO TABLE dim_menu_item
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

select count(*) from dim_menu_item;

create table dim_restaurant(
restaurant_id	varchar(100),
restaurant_name	varchar(100),
city	varchar(100),
cuisine_type	varchar(100),
partner_type	varchar(100),
avg_prep_time_min	varchar(100),
is_active varchar(100));

LOAD DATA LOCAL INFILE 'C:/Users/prasa/OneDrive/Documents/My_projects/Food_insights/Data/dim_restaurant.csv'
INTO TABLE dim_restaurant
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

select * from dim_restaurant;

create table fact_delivery_performance(
order_id	varchar(50),
actual_delivery_time_mins	int,
expected_delivery_time_mins	 int,
distance_km decimal(3,2));

LOAD DATA LOCAL INFILE 'C:/Users/prasa/OneDrive/Documents/My_projects/Food_insights/Data/fact_delivery_performance.csv'
INTO TABLE fact_delivery_performance
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

select * from fact_delivery_performance;

create table fact_order_items(
order_id	varchar(50),
item_id	varchar(100),
menu_item_id	varchar(100),
restaurant_id	varchar(100),
quantity	int,
unit_price	decimal(10,2),
item_discount	decimal(10,2),
line_total decimal(10,2));

LOAD DATA LOCAL INFILE 'C:/Users/prasa/OneDrive/Documents/My_projects/Food_insights/Data/fact_order_itmes.csv'
INTO TABLE fact_order_items
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

CREATE TABLE fact_orders (
    order_id VARCHAR(100),
    customer_id VARCHAR(100),
    restaurant_id VARCHAR(100),
    delivery_partner_id VARCHAR(100),
    order_timestamp DATETIME,
    subtotal_amount DECIMAL(10,2),
    discount_amount DECIMAL(10,2),
    delivery_fee DECIMAL(10,2),
    total_amount DECIMAL(10,2),
    is_cod VARCHAR(10),
    is_cancelled VARCHAR(10)
);


LOAD DATA LOCAL INFILE 'C:/Users/prasa/OneDrive/Documents/My_projects/Food_insights/Data/fact_orders.csv'
INTO TABLE fact_orders
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"' 
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(order_id, customer_id, restaurant_id, delivery_partner_id, @order_timestamp, subtotal_amount, discount_amount, delivery_fee, total_amount, is_cod, is_cancelled)
SET order_timestamp = STR_TO_DATE(@order_timestamp, '%d-%m-%Y %H:%i');



select * from fact_orders;

create table fact_ratings(
order_id	varchar(50),
customer_id	varchar(50),
restaurant_id	varchar(50),
rating	decimal(10,2),
review_text	varchar(100),
review_timestamp	datetime,
sentiment_score decimal(10,2));

LOAD DATA LOCAL INFILE 'C:/Users/prasa/OneDrive/Documents/My_projects/Food_insights/Data/fact_ratings.csv'
INTO TABLE fact_ratings
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"' 
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(order_id, customer_id, restaurant_id, @rating, review_text, @review_timestamp, @sentiment_score)
SET 
    rating = NULLIF(@rating, ''),
    review_timestamp = STR_TO_DATE(NULLIF(@review_timestamp, ''), '%d-%m-%Y %H:%i'),
    sentiment_score = NULLIF(REPLACE(@sentiment_score, '\r', ''), '');

select * from fact_ratings;