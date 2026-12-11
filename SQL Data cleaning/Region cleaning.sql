--1.Looking for distinct values
select distinct
region
from dbo.Staging_SupplyChain
;
select 
region
from dbo.Staging_SupplyChain
where Region not in ('East','North','West','South')
;
--2. Handling non trimmed values
select distinct
trim(region) as trimmed_region
from dbo.Staging_SupplyChain
--3. Handling other errors
SELECT DISTINCT
    region AS raw_region,
    LEN(region) AS lenght,
    CASE UPPER(LEFT(LTRIM(RTRIM(REPLACE(region, CHAR(160), ' '))), 1))
        WHEN 'N' THEN 'North'
        WHEN 'E' THEN 'East'
        WHEN 'S' THEN 'South'
        WHEN 'W' THEN 'West'
        ELSE 'Unknown'
    END AS clean_region
FROM dbo.Staging_SupplyChain
ORDER BY clean_region
;
--4. Updating the table
UPDATE dbo.Staging_SupplyChain
SET region =
    CASE UPPER(LEFT(LTRIM(RTRIM(REPLACE(region, CHAR(160), ' '))), 1))
        WHEN 'N' THEN 'North'
        WHEN 'E' THEN 'East'
        WHEN 'S' THEN 'South'
        WHEN 'W' THEN 'West'
        ELSE 'Unknown'
    END;
