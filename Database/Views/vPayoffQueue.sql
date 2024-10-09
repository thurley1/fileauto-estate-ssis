CREATE VIEW dbo.vPayoffQueue
AS
SELECT a.LoanNumber,
       a.Status,
       a.ChangedAt
  FROM dbo.Payoff a
    LEFT JOIN dbo.Loan b ON b.LoanId = a.LoanId;
GO
