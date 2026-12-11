SELECT
    Promotion_Flag,
    COUNT(*) AS Total_Records,
    SUM(Units_Sold) AS Total_Units_Sold,
    AVG(Units_Sold )
        AS Average_Units_Sold,
    SUM(Units_Sold * Unit_Price)
        AS Total_Revenue,
    round(AVG(Units_Sold * Unit_Price), 2)
        AS Average_Revenue,
    round(SUM(Units_Sold * Unit_Cost), 2)
        AS Total_COGS,
        round(SUM(Units_Sold * (Unit_Price - Unit_Cost)), 2)
        AS Gross_Profit,
        round(SUM(Units_Sold * (Unit_Price - Unit_Cost))
        * 100.0
        / NULLIF(SUM(Units_Sold * Unit_Price), 0), 2)
        
     AS Gross_Margin_Percentage

    from Staging_SupplyChain_clean
group by Promotion_Flag
;
--This query calculates the total number of promotions per month,
--the overall total promotions, and the percentage of promotions for each month.
with PromotionCTE as (
select
count(Promotion_Flag) as Promotion_Count,
month(Clean_date) as Clean_month
from Staging_SupplyChain_clean
where Promotion_Flag = 1
group by month(Clean_date)

)
select
Clean_month,
Promotion_Count,
sum(Promotion_Count) over () as total_promotion_count,
concat(cast(round(Promotion_Count * 100.0 / sum(Promotion_Count) over (), 2) as decimal(5,2)), '%') as percentage
from PromotionCTE
order by Clean_month
