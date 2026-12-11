--This querries are for handling incorrect date formats , deleting nulls, and handling overall data quality
-- 1.Checking for null values
 select 
Date_time
from dbo.Staging_SupplyChain
where date_time is null;

-- 2.Deleting the null values
DELETE FROM dbo.Staging_SupplyChain
WHERE date_time IS NULL;

-- 3. Checking the possible scope of date's
select 
min(Date_time) as mindate,
max(Date_time) as maxdate
from dbo.Staging_SupplyChain
;
-- 4. Checking the possibily of different date format type by figuring out the length of characters in date
--( different date formats can have different length )
select 
len(Date_time),
Date_time as original_value
from dbo.Staging_SupplyChain
where len(Date_time) != 10
;
-- 5.  creating new column in table to add clean date values 
--Try convert to convert to data type date from various date formats that i've found out in step before


UPDATE dbo.Staging_SupplyChain_clean
SET clean_date = COALESCE(
        TRY_CONVERT(DATE, Date_time, 106),
        TRY_CONVERT(DATE, Date_time, 104),
        TRY_CAST(Date_time AS DATE));

-- 6. Comparing the original format and cleaned format 
SELECT 
    Date_time AS original_value,
    COALESCE(
        TRY_CONVERT(DATE, Date_time, 106),
        TRY_CONVERT(DATE, Date_time, 104), 
        TRY_CAST(Date_time AS DATE)
    ) AS clean_date
FROM dbo.Staging_SupplyChain
 where len(date_time) != 10




