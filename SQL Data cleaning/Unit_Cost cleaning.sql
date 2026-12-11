--1. Checking for negative values
select 
cast(Unit_Cost as float) as unit_cost
from 
dbo.Staging_SupplyChain
where cast(Unit_Cost as float) <0
;
--2. Checking for null values
select 
*
from dbo.Staging_SupplyChain
where Unit_Cost is null
;
--3.Checking for max, min, average values
select
min(cast(Unit_Cost as float)) as min_unit_cost,
max(cast(Unit_Cost as float)) as max_unit_cost,
avg(cast(Unit_Cost as float)) as avg_unit_cost
from dbo.Staging_SupplyChain
;
select distinct
unit_cost
from dbo.Staging_SupplyChain
--Doing data distribution in this column is not necessary, because it's data that describes price