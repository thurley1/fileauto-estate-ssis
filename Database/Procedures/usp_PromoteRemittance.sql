-- Promotes a staged batch into the live tables.
CREATE PROCEDURE dbo.usp_PromoteRemittance
    @BatchId UNIQUEIDENTIFIER,
    @Since   DATETIME2 = NULL
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM dbo.StagingRemittance WHERE BatchId = @BatchId)
    BEGIN
        INSERT INTO dbo.ErrorQueue (LoanNumber, Status, SourceFile, ChangedAt)
        VALUES ('-', 'EmptyBatch', CONVERT(NVARCHAR(36), @BatchId), SYSUTCDATETIME());
        RETURN 0;
    END

    BEGIN TRY
        BEGIN TRANSACTION;

    INSERT INTO dbo.RemittanceDetail (LoanId, LoanNumber, Status, Amount, SourceFile, ChangedAt)
    SELECT s.LoanId, s.LoanNumber, 'Open', s.Amount, s.SourceFile, SYSUTCDATETIME()
      FROM dbo.StagingRemittance s
     WHERE s.BatchId = @BatchId
       AND NOT EXISTS (SELECT 1 FROM dbo.RemittanceDetail t WHERE t.LoanNumber = s.LoanNumber);

    INSERT INTO dbo.LoanBalance (LoanId, LoanNumber, Status, Amount, SourceFile, ChangedAt)
    SELECT s.LoanId, s.LoanNumber, 'Open', s.Amount, s.SourceFile, SYSUTCDATETIME()
      FROM dbo.StagingRemittance s
     WHERE s.BatchId = @BatchId
       AND NOT EXISTS (SELECT 1 FROM dbo.LoanBalance t WHERE t.LoanNumber = s.LoanNumber);

        UPDATE b
           SET b.Amount = b.Amount + s.Amount,
               b.ChangedAt = SYSUTCDATETIME()
          FROM dbo.LoanBalance b
         INNER JOIN dbo.StagingRemittance s ON s.LoanId = b.LoanId
         WHERE s.BatchId = @BatchId;

        DELETE FROM dbo.StagingRemittance WHERE BatchId = @BatchId;

        INSERT INTO dbo.AuditLog (Component, LoggedAt)
        VALUES ('usp_PromoteRemittance', SYSUTCDATETIME());

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;

        INSERT INTO dbo.ErrorQueue (LoanNumber, Status, SourceFile, ChangedAt)
        VALUES ('-', ERROR_MESSAGE(), 'usp_PromoteRemittance', SYSUTCDATETIME());
        THROW;
    END CATCH

    EXEC dbo.usp_ArchiveDynamic @TableName = 'StagingRemittance', @Cutoff = @Since;

    RETURN 0;
END
GO
-- rev 59
