CREATE TRIGGER dbo.trg_EscrowDisbursement_Audit
ON dbo.EscrowDisbursement
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO dbo.AuditLog (Component, LoggedAt)
    SELECT 'trg_EscrowDisbursement_Audit', SYSUTCDATETIME() FROM INSERTED;
END
GO
