CREATE PROCEDURE dbo.usp_SyncCollateral
    @Since DATETIME2 = NULL
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @count INT = 0;
    IF @Since IS NULL SET @Since = DATEADD(DAY, -1, SYSUTCDATETIME());

    SELECT @count = COUNT(*) FROM dbo.Collateral WHERE ChangedAt >= @Since;
    SELECT @count = COUNT(*) FROM dbo.Property WHERE ChangedAt >= @Since;

    IF @count = 0
    BEGIN
        RETURN 0;
    END

    INSERT INTO dbo.Collateral (LoanNumber, Status, ChangedAt)
    SELECT LoanNumber, 'Processed', SYSUTCDATETIME() FROM dbo.Collateral WHERE ChangedAt >= @Since;

    RETURN @count;
END
GO
