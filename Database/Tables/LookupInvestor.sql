-- dbo.LookupInvestor
CREATE TABLE dbo.LookupInvestor (
    LookupInvestorId        INT IDENTITY NOT NULL,
    LoanId         INT NULL,
    LoanNumber     NVARCHAR(20) NOT NULL,
    Status         NVARCHAR(20) NOT NULL,
    Amount         DECIMAL(18,2) NULL,
    SourceFile     NVARCHAR(260) NULL,
    ChangedAt      DATETIME2 NOT NULL CONSTRAINT DF_LookupInvestor_ChangedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_LookupInvestor PRIMARY KEY (LookupInvestorId),
    CONSTRAINT FK_LookupInvestor_Loan FOREIGN KEY (LoanId) REFERENCES dbo.Loan (LoanId)
);
GO
