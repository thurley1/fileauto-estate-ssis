-- dbo.Property
CREATE TABLE dbo.Property (
    PropertyId        INT IDENTITY NOT NULL,
    LoanId         INT NULL,
    LoanNumber     NVARCHAR(20) NOT NULL,
    Status         NVARCHAR(20) NOT NULL,
    Amount         DECIMAL(18,2) NULL,
    SourceFile     NVARCHAR(260) NULL,
    ChangedAt      DATETIME2 NOT NULL CONSTRAINT DF_Property_ChangedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_Property PRIMARY KEY (PropertyId),
    CONSTRAINT FK_Property_Loan FOREIGN KEY (LoanId) REFERENCES dbo.Loan (LoanId)
);
GO
