-- Builds its statement at run time. What it touches is decided by the caller.
CREATE PROCEDURE dbo.usp_ArchiveDynamic
    @TableName SYSNAME,
    @Cutoff    DATETIME2
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @sql NVARCHAR(MAX);
    SET @sql = N'INSERT INTO dbo.AuditLog (Component, LoggedAt) SELECT ''archive'', SYSUTCDATETIME() FROM '
             + QUOTENAME(@TableName) + N' WHERE ChangedAt < @cutoff';

    EXEC sp_executesql @sql, N'@cutoff DATETIME2', @cutoff = @Cutoff;
END
GO
