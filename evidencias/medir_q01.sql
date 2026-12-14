-- Ejecutar en una base de pruebas con la carga del escenario y la Q01 instaladas.
USE BD_Keel;
GO

SET NOCOUNT ON;

IF @@TRANCOUNT <> 0
BEGIN
    RAISERROR(N'Ejecute la medición en una sesión sin transacciones abiertas.', 16, 1);
    RETURN;
END;

IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE object_id = OBJECT_ID(N'dbo.solicitud') AND name = N'ix_solicitud_tenant_fecha'
)
    THROW 50911, N'Falta el índice ix_solicitud_tenant_fecha.', 1;

SET XACT_ABORT ON;
DECLARE @inquilino_original SQL_VARIANT = SESSION_CONTEXT(N'id_tenant');

BEGIN TRY
    EXEC sys.sp_set_session_context @key = N'id_tenant', @value = 1;
    BEGIN TRANSACTION;

    WITH solicitudes_base AS (
        SELECT id_cliente, id_representante, id_embarcacion,
               ROW_NUMBER() OVER (ORDER BY id_solicitud) AS fila,
               COUNT(*) OVER () AS total
        FROM dbo.solicitud
        WHERE id_tenant = 1
    )
    INSERT dbo.solicitud (id_tenant, id_cliente, id_representante, id_embarcacion,
                          fecha_recepcion, canal, problema_reportado, urgencia)
    SELECT 1, s.id_cliente, s.id_representante, s.id_embarcacion,
           DATEADD(DAY, n.value % 365, CONVERT(DATETIME2(0), '20260101')),
           'Correo', 'Solicitud de prueba de rendimiento', 'Media'
    FROM GENERATE_SERIES(0, 11999) n
    JOIN solicitudes_base s ON s.fila = 1 + (n.value / 365) % s.total;

    IF @@ROWCOUNT <> 12000
        THROW 50912, N'No se generaron las 12000 solicitudes. Ejecute la carga del escenario.', 1;

    SELECT COUNT(*) AS solicitudes_del_inquilino,
           COUNT(CASE WHEN fecha_recepcion >= '20261103' AND fecha_recepcion < '20261104' THEN 1 END)
               AS solicitudes_del_dia
    FROM dbo.solicitud;

    UPDATE STATISTICS dbo.solicitud WITH FULLSCAN;
    SAVE TRANSACTION con_indice;
    DROP INDEX ix_solicitud_tenant_fecha ON dbo.solicitud;

    -- Ejecutar una vez sin la captura de métricas para calentar la caché.
    EXEC dbo.sp_reporte_embudo_comercial '20261103', '20261103';

    PRINT 'Q01 sin índice por fecha';
    SET STATISTICS IO ON;
    SET STATISTICS TIME ON;
    SET STATISTICS XML ON;
    EXEC dbo.sp_reporte_embudo_comercial '20261103', '20261103';
    SET STATISTICS XML OFF;
    SET STATISTICS TIME OFF;
    SET STATISTICS IO OFF;

    -- Restaurar el índice sin retirar las solicitudes de prueba.
    ROLLBACK TRANSACTION con_indice;
    EXEC dbo.sp_reporte_embudo_comercial '20261103', '20261103';

    PRINT 'Q01 con índice por fecha';
    SET STATISTICS IO ON;
    SET STATISTICS TIME ON;
    SET STATISTICS XML ON;
    EXEC dbo.sp_reporte_embudo_comercial '20261103', '20261103';
    SET STATISTICS XML OFF;
    SET STATISTICS TIME OFF;
    SET STATISTICS IO OFF;

    ROLLBACK TRANSACTION;
END TRY
BEGIN CATCH
    IF XACT_STATE() <> 0
        ROLLBACK TRANSACTION;
    SET STATISTICS XML OFF;
    SET STATISTICS TIME OFF;
    SET STATISTICS IO OFF;
    EXEC sys.sp_set_session_context @key = N'id_tenant', @value = @inquilino_original;
    THROW;
END CATCH;

EXEC sys.sp_set_session_context @key = N'id_tenant', @value = @inquilino_original;
GO
