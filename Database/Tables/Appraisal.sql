-- dbo.Appraisal
CREATE TABLE dbo.Appraisal (
    AppraisalId        INT IDENTITY NOT NULL,
    LoanId         INT NULL,
    LoanNumber     NVARCHAR(20) NOT NULL,
    Status         NVARCHAR(20) NOT NULL,
    Amount         DECIMAL(18,2) NULL,
    SourceFile     NVARCHAR(260) NULL,
    ChangedAt      DATETIME2 NOT NULL CONSTRAINT DF_Appraisal_ChangedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_Appraisal PRIMARY KEY (AppraisalId),
    CONSTRAINT FK_Appraisal_Loan FOREIGN KEY (LoanId) REFERENCES dbo.Loan (LoanId)
);
GO
