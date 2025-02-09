-- dbo.Borrower
CREATE TABLE dbo.Borrower (
    BorrowerId        INT IDENTITY NOT NULL,
    LoanId         INT NULL,
    LoanNumber     NVARCHAR(20) NOT NULL,
    Status         NVARCHAR(20) NOT NULL,
    Amount         DECIMAL(18,2) NULL,
    SourceFile     NVARCHAR(260) NULL,
    ChangedAt      DATETIME2 NOT NULL CONSTRAINT DF_Borrower_ChangedAt DEFAULT SYSUTCDATETIME(),
    TaxId          NVARCHAR(16) NULL,
    DisplayName    NVARCHAR(120) NULL,
    CONSTRAINT PK_Borrower PRIMARY KEY (BorrowerId),
    CONSTRAINT FK_Borrower_Loan FOREIGN KEY (LoanId) REFERENCES dbo.Loan (LoanId)
);
GO
-- rev 22
