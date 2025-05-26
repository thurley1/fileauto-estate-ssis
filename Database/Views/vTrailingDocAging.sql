CREATE VIEW dbo.vTrailingDocAging
AS
SELECT a.LoanNumber,
       a.Status,
       a.ChangedAt
  FROM dbo.TrailingDoc a
    LEFT JOIN dbo.Loan b ON b.LoanId = a.LoanId;
GO
-- rev 40
