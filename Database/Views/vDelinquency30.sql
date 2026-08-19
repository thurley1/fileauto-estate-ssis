CREATE VIEW dbo.vDelinquency30
AS
SELECT a.LoanNumber,
       a.Status,
       a.ChangedAt
  FROM dbo.Delinquency a
    LEFT JOIN dbo.Loan b ON b.LoanId = a.LoanId;
GO
-- rev 117
