CREATE PROCEDURE dbo.usp_LoadLookupCache
    @Since DATETIME2 = NULL
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @count INT = 0;
    IF @Since IS NULL SET @Since = DATEADD(DAY, -1, SYSUTCDATETIME());

    SELECT @count = COUNT(*) FROM dbo.LookupState WHERE ChangedAt >= @Since;
    SELECT @count = COUNT(*) FROM dbo.LookupInvestor WHERE ChangedAt >= @Since;
    SELECT @count = COUNT(*) FROM dbo.LookupLoanStatus WHERE ChangedAt >= @Since;

    IF @count = 0
    BEGIN
        RETURN 0;
    END

    INSERT INTO dbo.AuditLog (LoanNumber, Status, ChangedAt)
    SELECT LoanNumber, 'Processed', SYSUTCDATETIME() FROM dbo.LookupState WHERE ChangedAt >= @Since;

    RETURN @count;
END
GO
