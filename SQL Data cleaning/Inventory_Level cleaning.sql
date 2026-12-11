--1. Checking for negative values
select 
Inventory_Level
from dbo.Staging_SupplyChain
where Inventory_Level < 0 
;
--2. Handling negative values ( since the negative values can't logically exist in the inventory,
--  i'll assume that the values are meant to be positive).
select 
Inventory_Level,
case when Inventory_Level <0 then abs(Inventory_Level) else Inventory_Level
end as Invetory_level_clean
from dbo.Staging_SupplyChain
where Inventory_Level < 0

--3.Checking for null's
select *
from dbo.Staging_SupplyChain
where  Inventory_Level is null 
;
--4.Checking for max, min, average values
select
min(cast(Inventory_Level as float)) as min_level,
max(cast(Inventory_Level as float)) as max_level,
avg(cast(Inventory_Level as float)) as avg_level
from dbo.Staging_SupplyChain
;
--5.Checking for outliers 
select 
PERCENTILE_CONT(0.25) within group ( order by cast(Inventory_Level as float)) over() as Q1,
PERCENTILE_CONT(0.50) within group ( order by cast(Inventory_Level as float)) over() as Q2_median,
PERCENTILE_CONT(0.75) within group ( order by cast(Inventory_Level as float)) over() as Q3,
PERCENTILE_CONT(0.99) within group ( order by cast(Inventory_Level as float)) over() as Extreme_upper_value,
PERCENTILE_CONT(0.01) within group ( order by cast(Inventory_Level as float)) over() as Extreme_lower_value,
PERCENTILE_CONT(0.75) within group ( order by cast(Inventory_Level as float)) over() - PERCENTILE_CONT(0.25) within group ( order by cast(Inventory_Level as float)) over() as IQR
from dbo.Staging_SupplyChain
;
-- 6. Sorting the values by Inventory_Level for clarity and counting records by Inventory_Level category 

WITH CTE AS (
    SELECT
        CASE
            WHEN Inventory_Level < 350 THEN 'Low'
            WHEN Inventory_Level BETWEEN 350 AND 600 THEN 'Medium'
            WHEN Inventory_Level > 600 THEN 'High'
            ELSE 'Unknown' 
        END AS Inventory_Level_Category
    FROM dbo.Staging_SupplyChain_clean
)
SELECT
    Inventory_Level_Category,
    COUNT(*) AS count_of_records
FROM CTE
GROUP BY Inventory_Level_Category
ORDER BY
    CASE Inventory_Level_Category
        WHEN 'Low' THEN 1
        WHEN 'Medium' THEN 2
        WHEN 'High' THEN 3
        ELSE 4
    END;