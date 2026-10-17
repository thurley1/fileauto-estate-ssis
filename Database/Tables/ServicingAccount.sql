-- dbo.ServicingAccount
CREATE TABLE dbo.ServicingAccount (
    ServicingAccountId        INT IDENTITY NOT NULL,
    LoanId         INT NULL,
    LoanNumber     NVARCHAR(20) NOT NULL,
    Status         NVARCHAR(20) NOT NULL,
    Amount         DECIMAL(18,2) NULL,
    SourceFile     NVARCHAR(260) NULL,
    ChangedAt      DATETIME2 NOT NULL CONSTRAINT DF_ServicingAccount_ChangedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_ServicingAccount PRIMARY KEY (ServicingAccountId),
    CONSTRAINT FK_ServicingAccount_Loan FOREIGN KEY (LoanId) REFERENCES dbo.Loan (LoanId)
);
GO
-- rev 125
