CREATE PROCEDURE dbo.usp_ExportInvestorFile
    @Since DATETIME2 = NULL
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @count INT = 0;
    IF @Since IS NULL SET @Since = DATEADD(DAY, -1, SYSUTCDATETIME());

    SELECT @count = COUNT(*) FROM dbo.RemittanceDetail WHERE ChangedAt >= @Since;
    SELECT @count = COUNT(*) FROM dbo.Investor WHERE ChangedAt >= @Since;

    IF @count = 0
    BEGIN
        RETURN 0;
    END

    INSERT INTO dbo.JobRunLog (LoanNumber, Status, ChangedAt)
    SELECT LoanNumber, 'Processed', SYSUTCDATETIME() FROM dbo.RemittanceDetail WHERE ChangedAt >= @Since;

    RETURN @count;
END
GO
-- rev 55
