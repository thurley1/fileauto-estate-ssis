-- dbo.Covenant
CREATE TABLE dbo.Covenant (
    CovenantId        INT IDENTITY NOT NULL,
    LoanId         INT NULL,
    LoanNumber     NVARCHAR(20) NOT NULL,
    Status         NVARCHAR(20) NOT NULL,
    Amount         DECIMAL(18,2) NULL,
    SourceFile     NVARCHAR(260) NULL,
    ChangedAt      DATETIME2 NOT NULL CONSTRAINT DF_Covenant_ChangedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_Covenant PRIMARY KEY (CovenantId),
    CONSTRAINT FK_Covenant_Loan FOREIGN KEY (LoanId) REFERENCES dbo.Loan (LoanId)
);
GO
