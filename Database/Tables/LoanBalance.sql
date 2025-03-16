-- dbo.LoanBalance
CREATE TABLE dbo.LoanBalance (
    LoanBalanceId        INT IDENTITY NOT NULL,
    LoanId         INT NULL,
    LoanNumber     NVARCHAR(20) NOT NULL,
    Status         NVARCHAR(20) NOT NULL,
    Amount         DECIMAL(18,2) NULL,
    SourceFile     NVARCHAR(260) NULL,
    ChangedAt      DATETIME2 NOT NULL CONSTRAINT DF_LoanBalance_ChangedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_LoanBalance PRIMARY KEY (LoanBalanceId),
    CONSTRAINT FK_LoanBalance_Loan FOREIGN KEY (LoanId) REFERENCES dbo.Loan (LoanId)
);
GO
-- rev 28
