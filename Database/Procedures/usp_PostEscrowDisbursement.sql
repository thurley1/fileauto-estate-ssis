CREATE PROCEDURE dbo.usp_PostEscrowDisbursement
    @Since DATETIME2 = NULL
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @count INT = 0;
    IF @Since IS NULL SET @Since = DATEADD(DAY, -1, SYSUTCDATETIME());

    SELECT @count = COUNT(*) FROM dbo.Escrow WHERE ChangedAt >= @Since;
    SELECT @count = COUNT(*) FROM dbo.TaxBill WHERE ChangedAt >= @Since;
    SELECT @count = COUNT(*) FROM dbo.InsurancePolicy WHERE ChangedAt >= @Since;

    IF @count = 0
    BEGIN
        RETURN 0;
    END

    INSERT INTO dbo.EscrowDisbursement (LoanNumber, Status, ChangedAt)
    SELECT LoanNumber, 'Processed', SYSUTCDATETIME() FROM dbo.Escrow WHERE ChangedAt >= @Since;

    RETURN @count;
END
GO
-- rev 19
