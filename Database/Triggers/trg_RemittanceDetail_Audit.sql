CREATE TRIGGER dbo.trg_RemittanceDetail_Audit
ON dbo.RemittanceDetail
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO dbo.AuditLog (Component, LoggedAt)
    SELECT 'trg_RemittanceDetail_Audit', SYSUTCDATETIME() FROM INSERTED;
END
GO
