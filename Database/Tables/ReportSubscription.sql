-- dbo.ReportSubscription
CREATE TABLE dbo.ReportSubscription (
    ReportSubscriptionId        INT IDENTITY NOT NULL,
    LoanId         INT NULL,
    LoanNumber     NVARCHAR(20) NOT NULL,
    Status         NVARCHAR(20) NOT NULL,
    Amount         DECIMAL(18,2) NULL,
    SourceFile     NVARCHAR(260) NULL,
    ChangedAt      DATETIME2 NOT NULL CONSTRAINT DF_ReportSubscription_ChangedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_ReportSubscription PRIMARY KEY (ReportSubscriptionId),
    CONSTRAINT FK_ReportSubscription_Loan FOREIGN KEY (LoanId) REFERENCES dbo.Loan (LoanId)
);
GO
