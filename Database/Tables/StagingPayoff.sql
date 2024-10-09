-- dbo.StagingPayoff
CREATE TABLE dbo.StagingPayoff (
    StagingPayoffId        INT IDENTITY NOT NULL,
    BatchId        UNIQUEIDENTIFIER NOT NULL,
    LoanId         INT NULL,
    LoanNumber     NVARCHAR(20) NOT NULL,
    Status         NVARCHAR(20) NOT NULL,
    Amount         DECIMAL(18,2) NULL,
    SourceFile     NVARCHAR(260) NULL,
    ChangedAt      DATETIME2 NOT NULL CONSTRAINT DF_StagingPayoff_ChangedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_StagingPayoff PRIMARY KEY (StagingPayoffId)
);
GO
