-- Promotes a staged batch into the live tables.
CREATE PROCEDURE dbo.usp_PromoteEscrow
    @BatchId UNIQUEIDENTIFIER,
    @Since   DATETIME2 = NULL
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM dbo.StagingEscrow WHERE BatchId = @BatchId)
    BEGIN
        INSERT INTO dbo.ErrorQueue (LoanNumber, Status, SourceFile, ChangedAt)
        VALUES ('-', 'EmptyBatch', CONVERT(NVARCHAR(36), @BatchId), SYSUTCDATETIME());
        RETURN 0;
    END

    BEGIN TRY
        BEGIN TRANSACTION;

    INSERT INTO dbo.Escrow (LoanId, LoanNumber, Status, Amount, SourceFile, ChangedAt)
    SELECT s.LoanId, s.LoanNumber, 'Open', s.Amount, s.SourceFile, SYSUTCDATETIME()
      FROM dbo.StagingEscrow s
     WHERE s.BatchId = @BatchId
       AND NOT EXISTS (SELECT 1 FROM dbo.Escrow t WHERE t.LoanNumber = s.LoanNumber);

    INSERT INTO dbo.EscrowDisbursement (LoanId, LoanNumber, Status, Amount, SourceFile, ChangedAt)
    SELECT s.LoanId, s.LoanNumber, 'Open', s.Amount, s.SourceFile, SYSUTCDATETIME()
      FROM dbo.StagingEscrow s
     WHERE s.BatchId = @BatchId
       AND NOT EXISTS (SELECT 1 FROM dbo.EscrowDisbursement t WHERE t.LoanNumber = s.LoanNumber);

        UPDATE b
           SET b.Amount = b.Amount + s.Amount,
               b.ChangedAt = SYSUTCDATETIME()
          FROM dbo.LoanBalance b
         INNER JOIN dbo.StagingEscrow s ON s.LoanId = b.LoanId
         WHERE s.BatchId = @BatchId;

        DELETE FROM dbo.StagingEscrow WHERE BatchId = @BatchId;

        INSERT INTO dbo.AuditLog (Component, LoggedAt)
        VALUES ('usp_PromoteEscrow', SYSUTCDATETIME());

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;

        INSERT INTO dbo.ErrorQueue (LoanNumber, Status, SourceFile, ChangedAt)
        VALUES ('-', ERROR_MESSAGE(), 'usp_PromoteEscrow', SYSUTCDATETIME());
        THROW;
    END CATCH

    EXEC dbo.usp_ArchiveDynamic @TableName = 'StagingEscrow', @Cutoff = @Since;

    RETURN 0;
END
GO
