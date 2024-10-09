-- dbo.Valuation
CREATE TABLE dbo.Valuation (
    ValuationId        INT IDENTITY NOT NULL,
    LoanId         INT NULL,
    LoanNumber     NVARCHAR(20) NOT NULL,
    Status         NVARCHAR(20) NOT NULL,
    Amount         DECIMAL(18,2) NULL,
    SourceFile     NVARCHAR(260) NULL,
    ChangedAt      DATETIME2 NOT NULL CONSTRAINT DF_Valuation_ChangedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_Valuation PRIMARY KEY (ValuationId),
    CONSTRAINT FK_Valuation_Loan FOREIGN KEY (LoanId) REFERENCES dbo.Loan (LoanId)
);
GO
