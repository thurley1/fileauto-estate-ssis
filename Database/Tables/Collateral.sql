-- dbo.Collateral
CREATE TABLE dbo.Collateral (
    CollateralId        INT IDENTITY NOT NULL,
    LoanId         INT NULL,
    LoanNumber     NVARCHAR(20) NOT NULL,
    Status         NVARCHAR(20) NOT NULL,
    Amount         DECIMAL(18,2) NULL,
    SourceFile     NVARCHAR(260) NULL,
    ChangedAt      DATETIME2 NOT NULL CONSTRAINT DF_Collateral_ChangedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_Collateral PRIMARY KEY (CollateralId),
    CONSTRAINT FK_Collateral_Loan FOREIGN KEY (LoanId) REFERENCES dbo.Loan (LoanId)
);
GO
