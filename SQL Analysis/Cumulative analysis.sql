select
round(sum(Unit_Cost * units_sold),2) as total_cost,
round(sum(unit_price * units_sold),2) as total_revenue,
round(sum(unit_price * units_sold),2) - round(sum(Unit_Cost * units_sold),2)  as total_profit
from dbo.Staging_SupplyChain_clean
;
select 
year(Clean_date) as years,
sum(Units_Sold) as units_per_month,
month(Clean_date) as Months
from dbo.Staging_SupplyChain_clean 
group by month(Clean_date),year(Clean_date)
order by month(Clean_date) asc
;
select 
round(avg(Units_Sold),2) as units_per_month_avg,
month(Clean_date) as Months
from dbo.Staging_SupplyChain_clean 
group by month(Clean_date)
order by month(Clean_date) asc
;
select 
Months,
units_per_month,
sum(units_per_month) over (order by months asc)  as running_total_month,
round(avg(units_per_month) over (order by months asc),2)  as moving_average
from
(
select 
sum(Units_Sold) as units_per_month,
month(Clean_date) as Months
from dbo.Staging_SupplyChain_clean 
group by month(Clean_date)
) as t 

;
WITH MonthlySales AS (
    SELECT
        MONTH(Clean_date) AS Months,
        SUM(Units_Sold) AS units_per_month
    FROM dbo.Staging_SupplyChain_clean
    GROUP BY MONTH(Clean_date)
)
SELECT
    Months,
    units_per_month,
    SUM(units_per_month) OVER (ORDER BY Months ASC) AS running_total_month,
    LAG(units_per_month) OVER (ORDER BY Months ASC) AS prev_month_units,
    ROUND(
        (
            (CAST(units_per_month AS FLOAT) - LAG(units_per_month) OVER (ORDER BY Months ASC))
            / NULLIF(LAG(units_per_month) OVER (ORDER BY Months ASC), 0)
        ) * 100,
        2
    ) AS pct_change
FROM MonthlySales
ORDER BY Months ASC;
;