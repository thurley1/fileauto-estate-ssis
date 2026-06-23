CREATE VIEW dbo.vInvestorRemittance
AS
SELECT a.LoanNumber,
       a.Status,
       a.ChangedAt
  FROM dbo.RemittanceDetail a
    LEFT JOIN dbo.Investor b ON b.LoanId = a.LoanId;
GO
-- rev 106
