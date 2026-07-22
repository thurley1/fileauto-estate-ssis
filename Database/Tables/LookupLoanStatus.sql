-- dbo.LookupLoanStatus
CREATE TABLE dbo.LookupLoanStatus (
    LookupLoanStatusId        INT IDENTITY NOT NULL,
    LoanId         INT NULL,
    LoanNumber     NVARCHAR(20) NOT NULL,
    Status         NVARCHAR(20) NOT NULL,
    Amount         DECIMAL(18,2) NULL,
    SourceFile     NVARCHAR(260) NULL,
    ChangedAt      DATETIME2 NOT NULL CONSTRAINT DF_LookupLoanStatus_ChangedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_LookupLoanStatus PRIMARY KEY (LookupLoanStatusId),
    CONSTRAINT FK_LookupLoanStatus_Loan FOREIGN KEY (LoanId) REFERENCES dbo.Loan (LoanId)
);
GO
-- rev 112
