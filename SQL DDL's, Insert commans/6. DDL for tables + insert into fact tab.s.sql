IF OBJECT_ID('Inventory', 'U') IS NOT NULL DROP TABLE Inventory;
IF OBJECT_ID('Product_data', 'U') IS NOT NULL DROP TABLE Product_data;
IF OBJECT_ID('Warehouse', 'U') IS NOT NULL DROP TABLE Warehouse;
IF OBJECT_ID('Supplier', 'U') IS NOT NULL DROP TABLE Supplier;
GO

-- Dimension tables
CREATE TABLE Supplier (
    Supplier_ID        NVARCHAR(50) NOT NULL,
    Avg_Lead_Time_Days FLOAT,
    Min_Lead_Time_Days FLOAT,
    Max_Lead_Time_Days FLOAT,
    Lead_Time_Category NVARCHAR(20),
    SKU_Count          INT,
    CONSTRAINT PK_Supplier PRIMARY KEY (Supplier_ID)
);
CREATE TABLE Warehouse (
    Warehouse_ID        NVARCHAR(50) NOT NULL,
    Avg_Inventory_Level FLOAT,
    CONSTRAINT PK_Warehouse PRIMARY KEY (Warehouse_ID)
);
CREATE TABLE Product_data (
    SKU_ID          NVARCHAR(50) NOT NULL,
    Avg_Unit_Price  FLOAT,
    Price_Category  NVARCHAR(20),
    CONSTRAINT PK_Products PRIMARY KEY (SKU_ID)
);
-- Facts table
CREATE TABLE Inventory (
    Clean_date              DATE         NOT NULL,
    SKU_ID                  NVARCHAR(50) NOT NULL,
    Warehouse_ID            NVARCHAR(50) NOT NULL,
    Supplier_ID             NVARCHAR(50) NOT NULL,
    Region                  NVARCHAR(50),
    Units_Sold              FLOAT,
    Unit_Price              FLOAT,
    Unit_Cost               FLOAT,
    Inventory_Level         FLOAT,
    Supplier_Lead_Time_Days FLOAT,
    Reorder_Point           FLOAT,
    Order_Quantity          FLOAT,
    Promotion_Flag          FLOAT,
    Stockout_Flag           FLOAT,
    Demand_Forecast         FLOAT,
    CONSTRAINT PK_Inventory PRIMARY KEY (Clean_date, SKU_ID, Warehouse_ID, Supplier_ID),
);
--Insert data into dimension tables
GO
INSERT INTO Supplier (Supplier_ID, Avg_Lead_Time_Days, Min_Lead_Time_Days,
                      Max_Lead_Time_Days, Lead_Time_Category,
                      SKU_Count)
SELECT Supplier_ID,
       ROUND(AVG(Supplier_Lead_Time_Days), 1),
       MIN(Supplier_Lead_Time_Days),
       MAX(Supplier_Lead_Time_Days),
       CASE WHEN AVG(Supplier_Lead_Time_Days) <= 6  THEN 'Fast'
            WHEN AVG(Supplier_Lead_Time_Days) <= 8 THEN 'Normal'
            ELSE 'Slow' END,
       COUNT(DISTINCT SKU_ID)
FROM Staging_SupplyChain_clean
WHERE Supplier_ID IS NOT NULL
GROUP BY Supplier_ID
;
INSERT INTO Warehouse (Warehouse_ID, 
                       Avg_Inventory_Level)
SELECT Warehouse_ID,
       ROUND(AVG(Inventory_Level), 1)
FROM Staging_SupplyChain_clean
WHERE Warehouse_ID IS NOT NULL
GROUP BY Warehouse_ID
;
INSERT INTO Product_data (SKU_ID, Avg_Unit_Price, Price_Category)
SELECT SKU_ID,
       AVG(Unit_Price),
       CASE WHEN AVG(Unit_Price) < 15 THEN 'Low'
            WHEN AVG(Unit_Price) < 20 THEN 'Medium'
            ELSE 'High' END      
FROM Staging_SupplyChain_clean
WHERE SKU_ID IS NOT NULL
GROUP BY SKU_ID
;
--Insert data into fact table
INSERT INTO Inventory (Clean_date, SKU_ID, Warehouse_ID, Supplier_ID,
                        Region,Units_Sold ,Unit_Price, Unit_Cost, Inventory_Level,Supplier_Lead_Time_Days, Reorder_Point, Order_Quantity,
                       Promotion_Flag, Stockout_Flag, Demand_Forecast)
SELECT DISTINCT
       Clean_date, SKU_ID, Warehouse_ID, Supplier_ID,
       Region, Units_Sold, Unit_Price, Unit_Cost, Inventory_Level, Supplier_Lead_Time_Days, Reorder_Point, Order_Quantity,
       Promotion_Flag, Stockout_Flag, Demand_Forecast
FROM Staging_SupplyChain_clean;
GO
