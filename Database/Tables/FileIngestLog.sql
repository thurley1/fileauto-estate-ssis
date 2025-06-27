-- dbo.FileIngestLog
CREATE TABLE dbo.FileIngestLog (
    FileIngestLogId        INT IDENTITY NOT NULL,
    LoanId         INT NULL,
    LoanNumber     NVARCHAR(20) NOT NULL,
    Status         NVARCHAR(20) NOT NULL,
    Amount         DECIMAL(18,2) NULL,
    SourceFile     NVARCHAR(260) NULL,
    ChangedAt      DATETIME2 NOT NULL CONSTRAINT DF_FileIngestLog_ChangedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_FileIngestLog PRIMARY KEY (FileIngestLogId),
    CONSTRAINT FK_FileIngestLog_Loan FOREIGN KEY (LoanId) REFERENCES dbo.Loan (LoanId)
);
GO
-- rev 45
