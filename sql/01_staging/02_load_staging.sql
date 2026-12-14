USE InsuranceAnalytics
GO
TRUNCATE TABLE Staging.claims;
BULK INSERT Staging.claims
FROM 'C:\Temp\DataProjectInsuranceData\claims.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    CODEPAGE = '65001',
    TABLOCK
);
GO
TRUNCATE TABLE Staging.contracts;
BULK INSERT Staging.contracts
FROM 'C:\Temp\DataProjectInsuranceData\contracts.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    CODEPAGE = '65001',
    TABLOCK
);
GO

-- 3. Load vehicles.csv
TRUNCATE TABLE Staging.vehicles;
BULK INSERT Staging.vehicles
FROM 'C:\Temp\DataProjectInsuranceData\vehicles.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    CODEPAGE = '65001',
    TABLOCK
);
GO