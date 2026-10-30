-- dbo.StagingInvestor
CREATE TABLE dbo.StagingInvestor (
    StagingInvestorId        INT IDENTITY NOT NULL,
    BatchId        UNIQUEIDENTIFIER NOT NULL,
    LoanId         INT NULL,
    LoanNumber     NVARCHAR(20) NOT NULL,
    Status         NVARCHAR(20) NOT NULL,
    Amount         DECIMAL(18,2) NULL,
    SourceFile     NVARCHAR(260) NULL,
    ChangedAt      DATETIME2 NOT NULL CONSTRAINT DF_StagingInvestor_ChangedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_StagingInvestor PRIMARY KEY (StagingInvestorId)
);
GO
-- rev 129
