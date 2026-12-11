select *
from dbo.Staging_SupplyChain
where Stockout_Flag !=0
;
select *
from dbo.Staging_SupplyChain
where Stockout_Flag is null
-- Stockout flag is supposed to be a column that's a ENUM type menaing 
--0 =  case when products were available and sold in warehouse, so there was no stock shortage
--1 =  stock shortage
--in our case,since there is only 0 so no stock shortages were happening 
--knowing this we can proceed to next column
