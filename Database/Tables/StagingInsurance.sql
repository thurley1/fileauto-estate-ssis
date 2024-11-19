-- dbo.StagingInsurance
CREATE TABLE dbo.StagingInsurance (
    StagingInsuranceId        INT IDENTITY NOT NULL,
    BatchId        UNIQUEIDENTIFIER NOT NULL,
    LoanId         INT NULL,
    LoanNumber     NVARCHAR(20) NOT NULL,
    Status         NVARCHAR(20) NOT NULL,
    Amount         DECIMAL(18,2) NULL,
    SourceFile     NVARCHAR(260) NULL,
    ChangedAt      DATETIME2 NOT NULL CONSTRAINT DF_StagingInsurance_ChangedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_StagingInsurance PRIMARY KEY (StagingInsuranceId)
);
GO
-- rev 8
