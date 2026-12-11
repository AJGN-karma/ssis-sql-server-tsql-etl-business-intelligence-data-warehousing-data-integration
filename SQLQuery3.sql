CREATE TABLE dbo.FactPurchase
(
    BillId          NVARCHAR(20)  NOT NULL PRIMARY KEY,
    ItemId          NVARCHAR(50)  NOT NULL,
    PatientId       INT           NOT NULL,
    QuantityOrdered INT           NOT NULL,
    TotalAmount     DECIMAL(10,2) NULL,
    PurchaseDate    DATETIME      NULL,
    PaymentMode     NVARCHAR(20)  NULL
);