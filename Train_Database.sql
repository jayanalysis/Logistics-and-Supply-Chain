create database train;
use train;
create table train_database(
Row_ID	bigint,
Order_ID	bigint,
Order_Date	date,
Ship_Date	date,
Ship_Mode	varchar (300),
Customer_ID	bigint,
Customer_Name	varchar (300),
Segment	varchar (300),
Country	varchar (300),
City	varchar (300),
State	varchar (300),
Postal_Code	bigint,
Region	varchar (300),
Product_ID	varchar (300),
Category	varchar (300),
Sub_Category	varchar (300),
Product_Name varchar (300),
Sales bigint
);
select * from train_database;
select * from train;

drop table train_database;

-- Percentage of Deliveries That are Late
select 
    COUNT(*) as Total_Deliveries,
    SUM(case when Ship_Date > Order_Date then 1 else 0 end) as Late_Deliveries,
    (SUM(case when Ship_Date > Order_Date then 1 else 0 end) * 100.0 / COUNT(*)) as Late_Delivery_Percentage
from train;

-- Shipping Mode That is Most Cost Effective
select ship_mode,
count(*) as Most_Cost_Effective
from train
group by ship_mode
order by Most_Cost_Effective desc;

-- Product Category That Incurs The Highest Shipping Cost
select category,
sum(sales) as Highest_Shipping_Cost
from train
group by category
order by Highest_Shipping_Cost;

-- Average Delivery Time By Region 
select region,
avg(ship_date) as Average_Delivery_Time
from train
group by region
order by Average_Delivery_Time;

