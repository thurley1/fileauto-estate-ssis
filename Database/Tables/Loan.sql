-- dbo.Loan
CREATE TABLE dbo.Loan (
    LoanId        INT IDENTITY NOT NULL,
    LoanId         INT NULL,
    LoanNumber     NVARCHAR(20) NOT NULL,
    Status         NVARCHAR(20) NOT NULL,
    Amount         DECIMAL(18,2) NULL,
    SourceFile     NVARCHAR(260) NULL,
    ChangedAt      DATETIME2 NOT NULL CONSTRAINT DF_Loan_ChangedAt DEFAULT SYSUTCDATETIME(),
    InvestorId     INT NULL,
    OriginationDate DATE NULL,
    CONSTRAINT PK_Loan PRIMARY KEY (LoanId)
);
GO
-- rev 24
