truncate table Staging_SupplyChain;
BULK INSERT Staging_SupplyChain
FROM 'C:\Users\filo4\OneDrive\Desktop\SupplyChainProject\Dataset1\supply_chain_dataset.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    TABLOCK,
    CODEPAGE = '65001'
);