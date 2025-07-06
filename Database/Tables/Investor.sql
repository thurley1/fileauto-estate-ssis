-- dbo.Investor
CREATE TABLE dbo.Investor (
    InvestorId        INT IDENTITY NOT NULL,
    LoanId         INT NULL,
    LoanNumber     NVARCHAR(20) NOT NULL,
    Status         NVARCHAR(20) NOT NULL,
    Amount         DECIMAL(18,2) NULL,
    SourceFile     NVARCHAR(260) NULL,
    ChangedAt      DATETIME2 NOT NULL CONSTRAINT DF_Investor_ChangedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_Investor PRIMARY KEY (InvestorId),
    CONSTRAINT FK_Investor_Loan FOREIGN KEY (LoanId) REFERENCES dbo.Loan (LoanId)
);
GO
-- rev 46
