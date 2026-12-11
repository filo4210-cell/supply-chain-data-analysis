--1. Finding total number of rows, unique rows and number of duplicates in the Staging_SupplyChain_clean table
SELECT
    (SELECT COUNT(*) FROM Staging_SupplyChain_clean) AS total_rows,
    (SELECT COUNT(*) FROM (SELECT DISTINCT * FROM Staging_SupplyChain_clean) u) AS unique_rows,
    (SELECT COUNT(*) FROM Staging_SupplyChain_clean) - (SELECT COUNT(*) FROM (SELECT DISTINCT * FROM Staging_SupplyChain_clean) u) AS number_of_dupicates
;
--2. Deleting duplicates from the Staging_SupplyChain_clean table 
BEGIN TRANSACTION;

WITH Dup AS (
    SELECT *,
           ROW_NUMBER() OVER (
               PARTITION BY
                   Clean_date,
                   SKU_ID,
                   Warehouse_ID,
                   Supplier_ID,
                   Region,
                   Units_Sold,
                   Inventory_Level,
                   Supplier_Lead_Time_Days,
                   Reorder_Point,
                   Order_Quantity,
                   Unit_Cost,
                   Unit_Price,
                   Promotion_Flag,
                   Stockout_Flag,
                   Demand_Forecast
               ORDER BY (SELECT NULL)
           ) AS rn
    FROM Staging_SupplyChain_clean
)

DELETE FROM Dup
WHERE rn > 1;

SELECT @@ROWCOUNT AS deleted_rows;

