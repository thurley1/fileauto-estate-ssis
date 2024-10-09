-- dbo.PaymentTransaction
CREATE TABLE dbo.PaymentTransaction (
    PaymentTransactionId        INT IDENTITY NOT NULL,
    LoanId         INT NULL,
    LoanNumber     NVARCHAR(20) NOT NULL,
    Status         NVARCHAR(20) NOT NULL,
    Amount         DECIMAL(18,2) NULL,
    SourceFile     NVARCHAR(260) NULL,
    ChangedAt      DATETIME2 NOT NULL CONSTRAINT DF_PaymentTransaction_ChangedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_PaymentTransaction PRIMARY KEY (PaymentTransactionId),
    CONSTRAINT FK_PaymentTransaction_Loan FOREIGN KEY (LoanId) REFERENCES dbo.Loan (LoanId)
);
GO
