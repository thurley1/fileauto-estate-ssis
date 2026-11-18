CREATE VIEW dbo.vWatchlist
AS
SELECT a.LoanNumber,
       a.Status,
       a.ChangedAt
  FROM dbo.WatchlistItem a
    LEFT JOIN dbo.Loan b ON b.LoanId = a.LoanId;
GO
-- rev 130
