--1. Checking for negative values
select 
*
from dbo.Staging_SupplyChain
where Reorder_Point < 0 
;
--2. Checking for null values
select 
*
from dbo.Staging_SupplyChain
where Reorder_Point is null
;
--3.Checking for max, min, average values
select
min(cast(Reorder_point as float)) as min_level,
max(cast(Reorder_point as float)) as max_level,
avg(cast(Reorder_point as float)) as avg_level
from dbo.Staging_SupplyChain
;
--4.Checking for outliers 
select 
PERCENTILE_CONT(0.25) within group ( order by cast(Reorder_point as float)) over() as Q1,
PERCENTILE_CONT(0.50) within group ( order by cast(Reorder_point as float)) over() as Q2_median,
PERCENTILE_CONT(0.75) within group ( order by cast(Reorder_point as float)) over() as Q3,
PERCENTILE_CONT(0.99) within group ( order by cast(Reorder_point as float)) over() as Extreme_upper_value,
PERCENTILE_CONT(0.01) within group ( order by cast(Reorder_point as float)) over() as Extreme_lower_value,
PERCENTILE_CONT(0.75) within group ( order by cast(Reorder_point as float)) over() - PERCENTILE_CONT(0.25) within group ( order by cast(Reorder_point as float)) over() as IQR
from dbo.Staging_SupplyChain
--Everything is fine, so there's no need to change anything