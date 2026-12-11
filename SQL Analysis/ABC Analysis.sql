select
sum(Units_Sold) as total_units,
sku_id
from Staging_SupplyChain_clean
group by SKU_ID
order by SKU_ID desc
;
WITH sku_value AS (
    -- 1. Step: revenue and margin for each SKU
    SELECT
        SKU_ID,
        SUM(Units_sold)                              AS total_units_sold,
        SUM(Units_Sold * Unit_Price)                 AS revenue,
        SUM(Units_Sold * (Unit_Price - Unit_Cost))   AS margin
    FROM Staging_SupplyChain_clean
    GROUP BY SKU_ID
),
ranked AS (
    -- 2. Step: share of total and cumulative share (ordered from highest to lowest)
    SELECT
        SKU_ID,
        total_units_sold,
        revenue,
        margin,
        revenue * 100.0 / SUM(revenue) OVER ()       AS share_pct,
        SUM(revenue) OVER (ORDER BY revenue DESC
                         ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)
            * 100.0 / SUM(revenue) OVER ()           AS cumulative_share_pct,
        ROW_NUMBER() OVER (ORDER BY revenue DESC)    AS ranking
    FROM sku_value
)
-- 3. Step: classification into A / B / C categories
SELECT
    ranking,
    SKU_ID,
    ROUND(revenue, 2)                  AS revenue,
    ROUND(margin, 2)                   AS margin,
    ROUND(share_pct, 2)                AS share_pct,
    ROUND(cumulative_share_pct, 2)     AS cumulative_share_pct,
    CASE
        WHEN cumulative_share_pct - share_pct < 70 THEN 'A'
        WHEN cumulative_share_pct - share_pct < 95 THEN 'B'
        ELSE 'C'
    END                                AS category
FROM ranked
ORDER BY ranking;
--although, we know that sku with the highest sales is sku_9, it has on of the lower margins,
--product that creates highest revenue is sku_38 due to its margin and unit sold.