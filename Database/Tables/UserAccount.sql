-- dbo.UserAccount
CREATE TABLE dbo.UserAccount (
    UserAccountId        INT IDENTITY NOT NULL,
    LoanId         INT NULL,
    LoanNumber     NVARCHAR(20) NOT NULL,
    Status         NVARCHAR(20) NOT NULL,
    Amount         DECIMAL(18,2) NULL,
    SourceFile     NVARCHAR(260) NULL,
    ChangedAt      DATETIME2 NOT NULL CONSTRAINT DF_UserAccount_ChangedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_UserAccount PRIMARY KEY (UserAccountId),
    CONSTRAINT FK_UserAccount_Loan FOREIGN KEY (LoanId) REFERENCES dbo.Loan (LoanId)
);
GO
