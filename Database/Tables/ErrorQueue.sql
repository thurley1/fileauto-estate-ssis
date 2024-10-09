-- dbo.ErrorQueue
CREATE TABLE dbo.ErrorQueue (
    ErrorQueueId        INT IDENTITY NOT NULL,
    LoanId         INT NULL,
    LoanNumber     NVARCHAR(20) NOT NULL,
    Status         NVARCHAR(20) NOT NULL,
    Amount         DECIMAL(18,2) NULL,
    SourceFile     NVARCHAR(260) NULL,
    ChangedAt      DATETIME2 NOT NULL CONSTRAINT DF_ErrorQueue_ChangedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_ErrorQueue PRIMARY KEY (ErrorQueueId),
    CONSTRAINT FK_ErrorQueue_Loan FOREIGN KEY (LoanId) REFERENCES dbo.Loan (LoanId)
);
GO
