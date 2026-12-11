--1. Checking for negative values
select 
Units_Sold
from dbo.Staging_SupplyChain
where Units_Sold < 0 
;
--2.Checking for null's
select *
from dbo.Staging_SupplyChain
where  Units_Sold is null 
--3. Updating the nulls to 0
select 
Units_sold,
case when Units_sold is null then 0 
else Units_sold end as units_sold_clean
from dbo.Staging_SupplyChain
;
--4.Checking for outliers 
select 
PERCENTILE_CONT(0.25) within group ( order by cast(Units_sold as float)) over() as Q1,
PERCENTILE_CONT(0.50) within group ( order by cast(Units_sold as float)) over() as Q2_median,
PERCENTILE_CONT(0.75) within group ( order by cast(Units_sold as float)) over() as Q3,
PERCENTILE_CONT(0.99) within group ( order by cast(Units_sold as float)) over() as Extreme_upper_value,
PERCENTILE_CONT(0.01) within group ( order by cast(Units_sold as float)) over() as Extreme_lower_value,
PERCENTILE_CONT(0.75) within group ( order by cast(Units_sold as float)) over() - PERCENTILE_CONT(0.25) within group ( order by cast(Units_sold as float)) over() as IQR
from dbo.Staging_SupplyChain

