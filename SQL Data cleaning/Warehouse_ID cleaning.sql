--1. Looking for distinct values
select distinct
Warehouse_ID
from dbo.Staging_SupplyChain

--2.Looking for nulls
select 
*
from dbo.Staging_SupplyChain
where Warehouse_ID is null

--3.Gettig the distribution of values
select 
Warehouse_ID,
count(*)
from dbo.Staging_SupplyChain
group by Warehouse_ID

--4. Looking for any incosistencies
select 
Warehouse_ID
from dbo.Staging_SupplyChain
where Warehouse_ID not in('WH_5','WH_4','WH_3','WH_2','WH_1')
-- No data quality issues found