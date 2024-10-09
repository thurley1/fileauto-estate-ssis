-- dbo.StagingValuation
CREATE TABLE dbo.StagingValuation (
    StagingValuationId        INT IDENTITY NOT NULL,
    BatchId        UNIQUEIDENTIFIER NOT NULL,
    LoanId         INT NULL,
    LoanNumber     NVARCHAR(20) NOT NULL,
    Status         NVARCHAR(20) NOT NULL,
    Amount         DECIMAL(18,2) NULL,
    SourceFile     NVARCHAR(260) NULL,
    ChangedAt      DATETIME2 NOT NULL CONSTRAINT DF_StagingValuation_ChangedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_StagingValuation PRIMARY KEY (StagingValuationId)
);
GO
