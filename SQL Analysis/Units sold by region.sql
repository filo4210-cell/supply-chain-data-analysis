  WITH Units_by_region AS (
    SELECT
        Region,
        sum(units_sold) as total_units_sold,
        ROUND(SUM(unit_price * units_sold), 2) AS total_revenue
    FROM dbo.Staging_SupplyChain_clean
    GROUP BY Region
)
SELECT
    Region,
    total_units_sold,
    total_revenue,
    ROUND(total_revenue * 100.0 / SUM(total_revenue) OVER (), 2) AS contribution_pct
FROM Units_by_region
ORDER BY contribution_pct DESC;