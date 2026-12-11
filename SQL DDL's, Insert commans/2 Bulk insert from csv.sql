--These commands are for creating staging table with basic DDL commands and for bulk inserting data from csv  
IF OBJECT_ID('Staging_SupplyChain', 'U') IS NOT NULL
    DROP TABLE Staging_SupplyChain;
GO
	CREATE TABLE Staging_SupplyChain (
    Date_time                    NVARCHAR(50),
    SKU_ID                       NVARCHAR(50),
    Warehouse_ID                 NVARCHAR(50),
    Supplier_ID                  NVARCHAR(50),
    Region                       NVARCHAR(50),
    Units_Sold                   NVARCHAR(50),
    Inventory_Level              NVARCHAR(50),
    Supplier_Lead_Time_Days      NVARCHAR(50),
    Reorder_Point                NVARCHAR(50),
    Order_Quantity               NVARCHAR(50),
    Unit_Cost                    NVARCHAR(50),
    Unit_Price                   NVARCHAR(50),
    Promotion_Flag               NVARCHAR(50),
    Stockout_Flag                NVARCHAR(50),
    Demand_Forecast              NVARCHAR(50)
);
truncate table Staging_SupplyChain;
BULK INSERT Staging_SupplyChain
FROM 'C:\Users\filo4\OneDrive\Desktop\SupplyChainProject\Dataset1\supply_chain_dataset.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    TABLOCK,
    CODEPAGE = '65001'
);
		
	