
WITH Units_by_warehouse AS (
    SELECT
        Warehouse_ID,
        sum(units_sold) as total_units_sold,
        ROUND(SUM(unit_price * units_sold), 2) AS total_revenue
    FROM dbo.Staging_SupplyChain_clean
    GROUP BY Warehouse_ID
)
SELECT
    Warehouse_ID,
    total_units_sold,
    total_revenue,
    ROUND(total_revenue * 100.0 / SUM(total_revenue) OVER (), 2) AS contribution_pct
FROM Units_by_warehouse
ORDER BY contribution_pct DESC;
select 
supplier_id,
avg(Supplier_Lead_Time_Days) as avg_lead_time,
max(Supplier_Lead_Time_Days) as max_lead_time,
min(Supplier_Lead_Time_Days) as min_lead_time
from Staging_SupplyChain_clean
group by supplier_id
;