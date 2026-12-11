--1. Looking for distinct values
select distinct
Supplier_ID
from dbo.Staging_SupplyChain
;
--2.Looking for nulls
select 
Supplier_ID
from dbo.Staging_SupplyChain
where Supplier_ID is null
;
--3.Gettig the distribution of values
select
Supplier_ID,
count(*)
from dbo.Staging_SupplyChain
group by Supplier_ID
;
-- No data quality issues found