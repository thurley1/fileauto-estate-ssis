-- dbo.EscrowDisbursement
CREATE TABLE dbo.EscrowDisbursement (
    EscrowDisbursementId        INT IDENTITY NOT NULL,
    LoanId         INT NULL,
    LoanNumber     NVARCHAR(20) NOT NULL,
    Status         NVARCHAR(20) NOT NULL,
    Amount         DECIMAL(18,2) NULL,
    SourceFile     NVARCHAR(260) NULL,
    ChangedAt      DATETIME2 NOT NULL CONSTRAINT DF_EscrowDisbursement_ChangedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_EscrowDisbursement PRIMARY KEY (EscrowDisbursementId),
    CONSTRAINT FK_EscrowDisbursement_Loan FOREIGN KEY (LoanId) REFERENCES dbo.Loan (LoanId)
);
GO
