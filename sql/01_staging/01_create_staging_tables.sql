USE InsuranceAnalytics;
GO

-- 1. Staging table for claims.csv
DROP TABLE IF EXISTS staging.claims;
CREATE TABLE staging.claims (
    claim_id           NVARCHAR(255),
    contract_id        NVARCHAR(255),
    occurrence_date    NVARCHAR(255),
    declaration_date   NVARCHAR(255),
    claim_type         NVARCHAR(255),
    damage_amount      NVARCHAR(255),
    indemnified_amount NVARCHAR(255),
    status             NVARCHAR(255),
    expert_id          NVARCHAR(255),
    liability          NVARCHAR(255)
);
GO

-- 2. Staging table for contracts.csv
DROP TABLE IF EXISTS staging.contracts;
CREATE TABLE staging.contracts (
    contract_id    NVARCHAR(255),
    client_id      NVARCHAR(255),
    client_name    NVARCHAR(255),
    product        NVARCHAR(255),
    start_date     NVARCHAR(255),
    end_date       NVARCHAR(255),
    annual_premium NVARCHAR(255),
    status         NVARCHAR(255),
    city_postal    NVARCHAR(255),
    risk_zone      NVARCHAR(255),
    client_age     NVARCHAR(255),
    channel        NVARCHAR(255),
    csp            NVARCHAR(255),
    gender         NVARCHAR(255)
);
GO

-- 3. Staging table for vehicles.csv
DROP TABLE IF EXISTS staging.vehicles;
CREATE TABLE staging.vehicles (
    contract_id     NVARCHAR(255),
    brand           NVARCHAR(255),
    model           NVARCHAR(255),
    year            NVARCHAR(255),
    power           NVARCHAR(255),
    fuel_type       NVARCHAR(255),
    current_value   NVARCHAR(255),
    color           NVARCHAR(255),
    usage           NVARCHAR(255),
    previous_claims NVARCHAR(255)
);
GO