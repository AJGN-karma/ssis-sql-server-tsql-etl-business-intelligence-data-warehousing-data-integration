USE HealthyYou;
GO

CREATE TABLE dbo.DimItem (
    ItemId NVARCHAR(50) NOT NULL,
    ItemName NVARCHAR(100) NULL,
    UnitPrice NVARCHAR(50) NULL,
    CleanItemName NVARCHAR(100) NULL,
    CleanUnitPrice NVARCHAR(50) NULL,
    ItemType NVARCHAR(50) NULL,
    ConvertedUnitPrice DECIMAL(10,2) NULL);