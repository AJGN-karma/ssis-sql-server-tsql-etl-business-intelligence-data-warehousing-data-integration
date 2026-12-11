CREATE TABLE dbo.DimPatient
(
    PatientId    INT           NOT NULL ,
    PatientName  NVARCHAR(100) NULL,
    Gender       NVARCHAR(10)  NULL,
    Disease      NVARCHAR(50)  NULL,
    DateOfBirth  DATETIME      NULL,
    PhoneNumber  NVARCHAR(30)  NULL
);