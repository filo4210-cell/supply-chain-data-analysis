--1. Checking for negative values
select 
cast(Unit_Price as float) as unit_price
from 
dbo.Staging_SupplyChain
where cast(Unit_Price as float) <0
;
--2. Checking for null values
select 
*
from dbo.Staging_SupplyChain
where Unit_Price is null
;
--3.Checking for max, min, average values
select
min(cast(Unit_Price as float)) as min_unit_price,
max(cast(Unit_Price as float)) as max_unit_price,
avg(cast(Unit_Price as float)) as avg_unit_cprice
from dbo.Staging_SupplyChain
;
select distinct
Unit_Price
from dbo.Staging_SupplyChain
--Doing data distribution in this column like in the unit_cost is not necessary, because it's data that describes price