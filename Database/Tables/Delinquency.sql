-- dbo.Delinquency
CREATE TABLE dbo.Delinquency (
    DelinquencyId        INT IDENTITY NOT NULL,
    LoanId         INT NULL,
    LoanNumber     NVARCHAR(20) NOT NULL,
    Status         NVARCHAR(20) NOT NULL,
    Amount         DECIMAL(18,2) NULL,
    SourceFile     NVARCHAR(260) NULL,
    ChangedAt      DATETIME2 NOT NULL CONSTRAINT DF_Delinquency_ChangedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_Delinquency PRIMARY KEY (DelinquencyId),
    CONSTRAINT FK_Delinquency_Loan FOREIGN KEY (LoanId) REFERENCES dbo.Loan (LoanId)
);
GO
-- rev 48
