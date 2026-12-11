IF OBJECT_ID('Staging_SupplyChain_clean', 'U') IS NOT NULL
    DROP TABLE Staging_SupplyChain_clean ;
GO
create table
Staging_SupplyChain_clean (
    Clean_date                   date,
    SKU_ID                       NVARCHAR(50),
    Warehouse_ID                 NVARCHAR(50),
    Supplier_ID                  NVARCHAR(50),
    Region                       NVARCHAR(50),
    Units_Sold                   int,
    Inventory_Level              int,
    Inventory_Level_Category     NVARCHAR(50),
    Supplier_Lead_Time_Days      int,
    Reorder_Point                float,
    Order_Quantity               int,
    Unit_Cost                    float,
    Unit_Price                   float,
    Promotion_Flag               int,
    Stockout_Flag                int,
    Demand_Forecast              float
);
