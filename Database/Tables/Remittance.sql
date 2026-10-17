-- dbo.Remittance
CREATE TABLE dbo.Remittance (
    RemittanceId        INT IDENTITY NOT NULL,
    LoanId         INT NULL,
    LoanNumber     NVARCHAR(20) NOT NULL,
    Status         NVARCHAR(20) NOT NULL,
    Amount         DECIMAL(18,2) NULL,
    SourceFile     NVARCHAR(260) NULL,
    ChangedAt      DATETIME2 NOT NULL CONSTRAINT DF_Remittance_ChangedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_Remittance PRIMARY KEY (RemittanceId),
    CONSTRAINT FK_Remittance_Loan FOREIGN KEY (LoanId) REFERENCES dbo.Loan (LoanId)
);
GO
-- rev 125
