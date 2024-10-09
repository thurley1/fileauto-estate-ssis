CREATE TRIGGER dbo.trg_Loan_Audit
ON dbo.Loan
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO dbo.AuditLog (Component, LoggedAt)
    SELECT 'trg_Loan_Audit', SYSUTCDATETIME() FROM INSERTED;
END
GO
