--Column Promotion flag cases when product was sold in time that promotion of the product
--was active at the time of product purchase.
--1. looking for distinct values
select 
distinct 
Promotion_Flag
from dbo.Staging_SupplyChain
;
--2. fixing the issue
select 
case when Promotion_Flag = 'Yes' then 1
	 when Promotion_Flag = 'No' then 0
     when Promotion_Flag = 1 then 1
     when Promotion_Flag = 0 then 0
     when Promotion_Flag is null then 'n/a'
    else  Promotion_Flag end as Promotion_Flag,
from dbo.Staging_SupplyChain
