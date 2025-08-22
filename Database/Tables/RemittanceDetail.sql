-- dbo.RemittanceDetail
CREATE TABLE dbo.RemittanceDetail (
    RemittanceDetailId        INT IDENTITY NOT NULL,
    LoanId         INT NULL,
    LoanNumber     NVARCHAR(20) NOT NULL,
    Status         NVARCHAR(20) NOT NULL,
    Amount         DECIMAL(18,2) NULL,
    SourceFile     NVARCHAR(260) NULL,
    ChangedAt      DATETIME2 NOT NULL CONSTRAINT DF_RemittanceDetail_ChangedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_RemittanceDetail PRIMARY KEY (RemittanceDetailId),
    CONSTRAINT FK_RemittanceDetail_Loan FOREIGN KEY (LoanId) REFERENCES dbo.Loan (LoanId)
);
GO
-- rev 54
