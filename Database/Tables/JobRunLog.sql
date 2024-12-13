-- dbo.JobRunLog
CREATE TABLE dbo.JobRunLog (
    JobRunLogId        INT IDENTITY NOT NULL,
    LoanId         INT NULL,
    LoanNumber     NVARCHAR(20) NOT NULL,
    Status         NVARCHAR(20) NOT NULL,
    Amount         DECIMAL(18,2) NULL,
    SourceFile     NVARCHAR(260) NULL,
    ChangedAt      DATETIME2 NOT NULL CONSTRAINT DF_JobRunLog_ChangedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_JobRunLog PRIMARY KEY (JobRunLogId),
    CONSTRAINT FK_JobRunLog_Loan FOREIGN KEY (LoanId) REFERENCES dbo.Loan (LoanId)
);
GO
-- rev 12
