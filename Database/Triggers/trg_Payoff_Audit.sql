CREATE TRIGGER dbo.trg_Payoff_Audit
ON dbo.Payoff
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO dbo.AuditLog (Component, LoggedAt)
    SELECT 'trg_Payoff_Audit', SYSUTCDATETIME() FROM INSERTED;
END
GO
-- rev 15
