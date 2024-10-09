-- dbo.WatchlistItem
CREATE TABLE dbo.WatchlistItem (
    WatchlistItemId        INT IDENTITY NOT NULL,
    LoanId         INT NULL,
    LoanNumber     NVARCHAR(20) NOT NULL,
    Status         NVARCHAR(20) NOT NULL,
    Amount         DECIMAL(18,2) NULL,
    SourceFile     NVARCHAR(260) NULL,
    ChangedAt      DATETIME2 NOT NULL CONSTRAINT DF_WatchlistItem_ChangedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_WatchlistItem PRIMARY KEY (WatchlistItemId),
    CONSTRAINT FK_WatchlistItem_Loan FOREIGN KEY (LoanId) REFERENCES dbo.Loan (LoanId)
);
GO
