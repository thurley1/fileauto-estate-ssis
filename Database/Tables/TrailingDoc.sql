-- dbo.TrailingDoc
CREATE TABLE dbo.TrailingDoc (
    TrailingDocId        INT IDENTITY NOT NULL,
    LoanId         INT NULL,
    LoanNumber     NVARCHAR(20) NOT NULL,
    Status         NVARCHAR(20) NOT NULL,
    Amount         DECIMAL(18,2) NULL,
    SourceFile     NVARCHAR(260) NULL,
    ChangedAt      DATETIME2 NOT NULL CONSTRAINT DF_TrailingDoc_ChangedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_TrailingDoc PRIMARY KEY (TrailingDocId),
    CONSTRAINT FK_TrailingDoc_Loan FOREIGN KEY (LoanId) REFERENCES dbo.Loan (LoanId)
);
GO
