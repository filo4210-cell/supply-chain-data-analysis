--1. Looking for null's
SELECT
*
FROM dbo.Staging_SupplyChain
where demand_forecast is null
;
--2.Looking for negative values
SELECT
*
FROM dbo.Staging_SupplyChain
where cast(Demand_Forecast as float) <0
--No negative values or null's this time
--Unfortunately, i couldn't find a sql function where we can perform correlations between
--the values, so i ran correlation in software jamovi(with screenshot provided in the files) ,
--result of the correlation between
--units_sold and demand_forecast is 0,949 which is very strong correlation 
--proving that the calculated demand forecast was actually accurate.