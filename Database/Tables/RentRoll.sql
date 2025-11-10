-- dbo.RentRoll
CREATE TABLE dbo.RentRoll (
    RentRollId        INT IDENTITY NOT NULL,
    LoanId         INT NULL,
    LoanNumber     NVARCHAR(20) NOT NULL,
    Status         NVARCHAR(20) NOT NULL,
    Amount         DECIMAL(18,2) NULL,
    SourceFile     NVARCHAR(260) NULL,
    ChangedAt      DATETIME2 NOT NULL CONSTRAINT DF_RentRoll_ChangedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_RentRoll PRIMARY KEY (RentRollId),
    CONSTRAINT FK_RentRoll_Loan FOREIGN KEY (LoanId) REFERENCES dbo.Loan (LoanId)
);
GO
-- rev 69
