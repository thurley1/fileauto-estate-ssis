-- Promotes a staged batch into the live tables.
CREATE PROCEDURE dbo.usp_PromoteInvestor
    @BatchId UNIQUEIDENTIFIER,
    @Since   DATETIME2 = NULL
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM dbo.StagingInvestor WHERE BatchId = @BatchId)
    BEGIN
        INSERT INTO dbo.ErrorQueue (LoanNumber, Status, SourceFile, ChangedAt)
        VALUES ('-', 'EmptyBatch', CONVERT(NVARCHAR(36), @BatchId), SYSUTCDATETIME());
        RETURN 0;
    END

    BEGIN TRY
        BEGIN TRANSACTION;

    INSERT INTO dbo.Investor (LoanId, LoanNumber, Status, Amount, SourceFile, ChangedAt)
    SELECT s.LoanId, s.LoanNumber, 'Open', s.Amount, s.SourceFile, SYSUTCDATETIME()
      FROM dbo.StagingInvestor s
     WHERE s.BatchId = @BatchId
       AND NOT EXISTS (SELECT 1 FROM dbo.Investor t WHERE t.LoanNumber = s.LoanNumber);

    INSERT INTO dbo.ReportSubscription (LoanId, LoanNumber, Status, Amount, SourceFile, ChangedAt)
    SELECT s.LoanId, s.LoanNumber, 'Open', s.Amount, s.SourceFile, SYSUTCDATETIME()
      FROM dbo.StagingInvestor s
     WHERE s.BatchId = @BatchId
       AND NOT EXISTS (SELECT 1 FROM dbo.ReportSubscription t WHERE t.LoanNumber = s.LoanNumber);

        UPDATE b
           SET b.Amount = b.Amount + s.Amount,
               b.ChangedAt = SYSUTCDATETIME()
          FROM dbo.LoanBalance b
         INNER JOIN dbo.StagingInvestor s ON s.LoanId = b.LoanId
         WHERE s.BatchId = @BatchId;

        DELETE FROM dbo.StagingInvestor WHERE BatchId = @BatchId;

        INSERT INTO dbo.AuditLog (Component, LoggedAt)
        VALUES ('usp_PromoteInvestor', SYSUTCDATETIME());

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;

        INSERT INTO dbo.ErrorQueue (LoanNumber, Status, SourceFile, ChangedAt)
        VALUES ('-', ERROR_MESSAGE(), 'usp_PromoteInvestor', SYSUTCDATETIME());
        THROW;
    END CATCH

    EXEC dbo.usp_ArchiveDynamic @TableName = 'StagingInvestor', @Cutoff = @Since;

    RETURN 0;
END
GO
-- rev 31
