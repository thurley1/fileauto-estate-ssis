CREATE VIEW dbo.vPortfolioRollup
AS
SELECT a.LoanNumber,
       a.Status,
       a.ChangedAt
  FROM dbo.Loan a
    LEFT JOIN dbo.LoanBalance b ON b.LoanId = a.LoanId
    LEFT JOIN dbo.Investor c ON c.LoanId = a.LoanId;
GO
-- rev 56
