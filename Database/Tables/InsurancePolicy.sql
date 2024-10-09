-- dbo.InsurancePolicy
CREATE TABLE dbo.InsurancePolicy (
    InsurancePolicyId        INT IDENTITY NOT NULL,
    LoanId         INT NULL,
    LoanNumber     NVARCHAR(20) NOT NULL,
    Status         NVARCHAR(20) NOT NULL,
    Amount         DECIMAL(18,2) NULL,
    SourceFile     NVARCHAR(260) NULL,
    ChangedAt      DATETIME2 NOT NULL CONSTRAINT DF_InsurancePolicy_ChangedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_InsurancePolicy PRIMARY KEY (InsurancePolicyId),
    CONSTRAINT FK_InsurancePolicy_Loan FOREIGN KEY (LoanId) REFERENCES dbo.Loan (LoanId)
);
GO
