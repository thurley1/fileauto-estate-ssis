-- dbo.LookupState
CREATE TABLE dbo.LookupState (
    LookupStateId        INT IDENTITY NOT NULL,
    LoanId         INT NULL,
    LoanNumber     NVARCHAR(20) NOT NULL,
    Status         NVARCHAR(20) NOT NULL,
    Amount         DECIMAL(18,2) NULL,
    SourceFile     NVARCHAR(260) NULL,
    ChangedAt      DATETIME2 NOT NULL CONSTRAINT DF_LookupState_ChangedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_LookupState PRIMARY KEY (LookupStateId),
    CONSTRAINT FK_LookupState_Loan FOREIGN KEY (LoanId) REFERENCES dbo.Loan (LoanId)
);
GO
