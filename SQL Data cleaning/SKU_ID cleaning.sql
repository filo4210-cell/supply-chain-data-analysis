--1. Checking for null values
SELECT 
sku_id
from dbo.Staging_SupplyChain
where SKU_ID is null
;
--2. Checking for empty spaces and cases where lower case is applied, Checking for duplicates
SELECT 
sku_id
from dbo.Staging_SupplyChain
where SKU_ID != trim(sku_id)  or SKU_ID !=upper(sku_id)
group by sku_id
HAVING COUNT(SKU_ID) > 1
--3.Exposing the duplicates
SELECT 
*
from dbo.Staging_SupplyChain
 where sku_id in  (' SKU_34',' SKU_18')
 ;
-- 4. Handling the values
select distinct
trim(upper(sku_id)) from dbo.Staging_SupplyChain



