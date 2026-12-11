--1. Checking for negative values
select 
*
from dbo.Staging_SupplyChain
where Order_Quantity< 0 
;
--2. Checking for null values
select 
*
from dbo.Staging_SupplyChain
where Order_Quantity is null
;
--3.Checking for max, min, average values
select
min(cast(Order_Quantity as float)) as min_level,
max(cast(Order_Quantity as float)) as max_level,
avg(cast(Order_Quantity as float)) as avg_level
from dbo.Staging_SupplyChain
;
--4.Checking for outliers 
select 
PERCENTILE_CONT(0.25) within group ( order by cast(Order_Quantity as float)) over() as Q1,
PERCENTILE_CONT(0.50) within group ( order by cast(Order_Quantity as float)) over() as Q2_median,
PERCENTILE_CONT(0.75) within group ( order by cast(Order_Quantity as float)) over() as Q3,
PERCENTILE_CONT(0.99) within group ( order by cast(Order_Quantity as float)) over() as Extreme_upper_value,
PERCENTILE_CONT(0.01) within group ( order by cast(Order_Quantity as float)) over() as Extreme_lower_value,
PERCENTILE_CONT(0.75) within group ( order by cast(Order_Quantity as float)) over() - PERCENTILE_CONT(0.25) within group ( order by cast(Order_Quantity as float)) over() as IQR
from dbo.Staging_SupplyChain

--5.Checking the distribution of data
select 
count(*) as total_count
from dbo.Staging_SupplyChain
where Order_Quantity = 0
;
select 
count(*) as total_count
from dbo.Staging_SupplyChain
where Order_Quantity != 0
-- We found out that 86247 rows out of 912750 have order_quantity 0 , so the 0 in the quartiles and IQR is 
--affected by distribution, and not because of data quality issues.
--With that in mind, we can proceed to the next columnn