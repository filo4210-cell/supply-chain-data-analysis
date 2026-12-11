--1. Checking for negative values
select 
Supplier_Lead_Time_Days
from dbo.Staging_SupplyChain
where Supplier_Lead_Time_Days <0
;
--2.Checking for null's
select *
from dbo.Staging_SupplyChain
where  Supplier_Lead_Time_Days is null 
;
--3. Checking for possible outliers ,average or range for how many days can  delivery time takes
select
min(cast(Supplier_Lead_Time_Days as float)) as min_days,
max(cast(Supplier_Lead_Time_Days as float)) as max_days,
avg(cast(Supplier_Lead_Time_Days as float)) as avg_delivery_days
from dbo.Staging_SupplyChain
--Everything is on point so ther's no need to change the column 
