CREATE PROCEDURE dbo.usp_SplitLockbox
    @Since DATETIME2 = NULL
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @count INT = 0;
    IF @Since IS NULL SET @Since = DATEADD(DAY, -1, SYSUTCDATETIME());

    SELECT @count = COUNT(*) FROM dbo.LockboxBatch WHERE ChangedAt >= @Since;

    IF @count = 0
    BEGIN
        RETURN 0;
    END

    INSERT INTO dbo.PaymentTransaction (LoanNumber, Status, ChangedAt)
    SELECT LoanNumber, 'Processed', SYSUTCDATETIME() FROM dbo.LockboxBatch WHERE ChangedAt >= @Since;
    INSERT INTO dbo.ErrorQueue (LoanNumber, Status, ChangedAt)
    SELECT LoanNumber, 'Processed', SYSUTCDATETIME() FROM dbo.LockboxBatch WHERE ChangedAt >= @Since;

    RETURN @count;
END
GO
-- rev 39
