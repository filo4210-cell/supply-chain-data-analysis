truncate table Staging_SupplyChain_clean;
insert into Staging_SupplyChain_clean (
    Clean_date,                
    SKU_ID,                 
    Warehouse_ID,         
    Supplier_ID,                
    Region,                   
    Units_Sold ,             
    Inventory_Level ,
    Inventory_Level_Category,
    Supplier_Lead_Time_Days,   
    Reorder_Point,             
    Order_Quantity,             
    Unit_Cost,                 
    Unit_Price,                 
    Promotion_Flag,             
    Stockout_Flag,                
    Demand_Forecast 
)
select 
    COALESCE(
            TRY_CONVERT(DATE, Date_time, 106),
            TRY_CONVERT(DATE, Date_time, 104),
            TRY_CAST(Date_time AS DATE))AS Clean_date,
    trim(upper(sku_id)) as SKU_ID,
    Warehouse_ID,
    Supplier_ID,
    CASE UPPER(LEFT(LTRIM(RTRIM(REPLACE(region, CHAR(160), ' '))), 1))
        WHEN 'N' THEN 'North'
        WHEN 'E' THEN 'East'
        WHEN 'S' THEN 'South'
        WHEN 'W' THEN 'West'
        ELSE 'Unknown' end as Region,
    case when Units_sold is null then 0 
    else Units_sold end as Units_sold,
    case when Inventory_Level <0 then abs(Inventory_Level) else Inventory_Level
    end as Invetory_level,
    CASE
            WHEN Inventory_Level < 350 THEN 'Low'
            WHEN Inventory_Level BETWEEN 350 AND 600 THEN 'Medium'
            WHEN Inventory_Level > 600 THEN 'High'
            ELSE 'Unknown' 
        END AS Inventory_Level_Category,
    Supplier_Lead_Time_Days,
    Reorder_Point,
    Order_Quantity,
    Unit_Cost,
    Unit_Price,
    case when Promotion_Flag = 'Yes' then 1
	 when Promotion_Flag = 'No' then 0
     when Promotion_Flag = 1 then 1
     when Promotion_Flag = 0 then 0
     when Promotion_Flag is null then 'n/a'
    else  Promotion_Flag end as Promotion_Flag,
    Stockout_Flag,
    Demand_Forecast

from Staging_SupplyChain
;
DELETE FROM Staging_SupplyChain_clean
WHERE Clean_date IS NULL;

