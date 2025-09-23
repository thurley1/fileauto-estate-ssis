CREATE PROCEDURE dbo.usp_ReconcileBalances
    @Since DATETIME2 = NULL
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @count INT = 0;
    IF @Since IS NULL SET @Since = DATEADD(DAY, -1, SYSUTCDATETIME());

    SELECT @count = COUNT(*) FROM dbo.LoanBalance WHERE ChangedAt >= @Since;
    SELECT @count = COUNT(*) FROM dbo.PaymentTransaction WHERE ChangedAt >= @Since;

    IF @count = 0
    BEGIN
        RETURN 0;
    END

    INSERT INTO dbo.LoanBalance (LoanNumber, Status, ChangedAt)
    SELECT LoanNumber, 'Processed', SYSUTCDATETIME() FROM dbo.LoanBalance WHERE ChangedAt >= @Since;
    INSERT INTO dbo.AuditLog (LoanNumber, Status, ChangedAt)
    SELECT LoanNumber, 'Processed', SYSUTCDATETIME() FROM dbo.LoanBalance WHERE ChangedAt >= @Since;

    RETURN @count;
END
GO
-- rev 60
