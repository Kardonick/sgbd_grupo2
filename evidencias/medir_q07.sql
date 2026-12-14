-- ============================================================================
-- MEDICIÓN DE LA Q07: cursor (sp_reporte_carga_tecnicos) contra conjuntos
-- Requisito previo: create_bd_keel.sql, carga_datos_bd_keel.sql y
-- consultas_integrantes_bd_keel.sql (instala el procedimiento).
--
-- En SSMS: activar "Include Actual Execution Plan" (Ctrl+M) antes de
-- ejecutar. Las métricas salen en la pestaña Messages; los planes, en la
-- pestaña Execution plan (clic derecho > Save Execution Plan As...).
-- El script solo lee datos: no deja cambios.
-- ============================================================================
USE BD_Keel;
GO
SET NOCOUNT ON;
EXEC sys.sp_set_session_context @key = N'id_tenant', @value = 1;
GO

-- Calentar la caché para que ambas versiones se midan en las mismas condiciones.
EXEC dbo.sp_reporte_carga_tecnicos @horas_umbral = 20;
GO

SET STATISTICS IO ON;
SET STATISTICS TIME ON;
GO

PRINT '== A. Versión con cursor (sp_reporte_carga_tecnicos)';
EXEC dbo.sp_reporte_carga_tecnicos @horas_umbral = 20;
GO

PRINT '== B. Versión basada en conjuntos (GROUP BY + CASE)';
-- Misma consulta que el cursor (incluido el filtro opcional por orden), sin recorrido fila a fila.
DECLARE @horas_umbral DECIMAL(6,2) = 20, @id_orden INT = NULL;
WITH carga AS (
    SELECT e.id_empleado,
           e.nombres + ' ' + e.apellidos AS tecnico,
           e.especialidad,
           SUM(CASE WHEN p.funcion = 'Responsable' THEN 1 ELSE 0 END) AS como_responsable,
           SUM(CASE WHEN p.funcion = 'Apoyo' THEN 1 ELSE 0 END) AS como_apoyo,
           SUM(p.horas_trabajadas) AS horas
    FROM dbo.participacion_trabajo p
    JOIN dbo.empleado e ON e.id_empleado = p.id_empleado
    JOIN dbo.trabajo t ON t.id_trabajo = p.id_trabajo
    WHERE (@id_orden IS NULL OR t.id_orden = @id_orden)
    GROUP BY e.id_empleado, e.nombres, e.apellidos, e.especialidad
)
SELECT DENSE_RANK() OVER (ORDER BY horas DESC) AS ranking,
       tecnico, especialidad, como_responsable, como_apoyo, horas,
       CAST(100.0 * horas / @horas_umbral AS DECIMAL(6,1)) AS pct_umbral,
       CASE WHEN horas > @horas_umbral THEN 'SOBRECARGADO'
            WHEN horas >= @horas_umbral * 0.5 THEN 'NORMAL'
            ELSE 'DISPONIBLE' END AS carga
FROM carga
ORDER BY ranking, tecnico;
GO

SET STATISTICS IO OFF;
SET STATISTICS TIME OFF;
GO

-- ----------------------------------------------------------------------------
-- Índice de apoyo. create_bd_keel.sql crea ix_participacion_empleado con
-- INCLUDE (horas_trabajadas, funcion): sin esas columnas, el plan del cursor
-- hacía un Key Lookup a participacion_trabajo (16 lecturas lógicas en lugar
-- de 2). Para reproducir el "antes", ejecutar el bloque siguiente, volver a
-- medir las secciones A y B, y restaurar el índice con el INCLUDE.
-- ----------------------------------------------------------------------------
-- CREATE NONCLUSTERED INDEX ix_participacion_empleado
--     ON dbo.participacion_trabajo (id_tenant, id_empleado)
--     WITH (DROP_EXISTING = ON);
-- GO
