-- dbo.TaxBill
CREATE TABLE dbo.TaxBill (
    TaxBillId        INT IDENTITY NOT NULL,
    LoanId         INT NULL,
    LoanNumber     NVARCHAR(20) NOT NULL,
    Status         NVARCHAR(20) NOT NULL,
    Amount         DECIMAL(18,2) NULL,
    SourceFile     NVARCHAR(260) NULL,
    ChangedAt      DATETIME2 NOT NULL CONSTRAINT DF_TaxBill_ChangedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_TaxBill PRIMARY KEY (TaxBillId),
    CONSTRAINT FK_TaxBill_Loan FOREIGN KEY (LoanId) REFERENCES dbo.Loan (LoanId)
);
GO
