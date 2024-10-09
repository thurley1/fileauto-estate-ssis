CREATE PROCEDURE dbo.usp_MergeBorrower
    @Since DATETIME2 = NULL
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @count INT = 0;
    IF @Since IS NULL SET @Since = DATEADD(DAY, -1, SYSUTCDATETIME());

    SELECT @count = COUNT(*) FROM dbo.Borrower WHERE ChangedAt >= @Since;

    IF @count = 0
    BEGIN
        RETURN 0;
    END

    INSERT INTO dbo.Borrower (LoanNumber, Status, ChangedAt)
    SELECT LoanNumber, 'Processed', SYSUTCDATETIME() FROM dbo.Borrower WHERE ChangedAt >= @Since;
    INSERT INTO dbo.AuditLog (LoanNumber, Status, ChangedAt)
    SELECT LoanNumber, 'Processed', SYSUTCDATETIME() FROM dbo.Borrower WHERE ChangedAt >= @Since;

    RETURN @count;
END
GO
