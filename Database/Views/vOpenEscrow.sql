CREATE VIEW dbo.vOpenEscrow
AS
SELECT a.LoanNumber,
       a.Status,
       a.ChangedAt
  FROM dbo.Escrow a
    LEFT JOIN dbo.EscrowDisbursement b ON b.LoanId = a.LoanId;
GO
