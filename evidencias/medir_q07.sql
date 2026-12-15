-- ============================================================================
-- MEDICIÓN DE LA Q07: cursor (sp_reporte_carga_tecnicos) contra conjuntos
-- Requisito previo: create_bd_keel.sql, carga_datos_bd_keel.sql y
-- consultas_integrantes_bd_keel.sql (instala el procedimiento).
--
-- Mide tres casos en una sola ejecución (lecturas lógicas, STATISTICS IO):
--   A1. Cursor con el índice original ix_participacion_empleado (sin INCLUDE)
--   A2. Cursor con el índice de create_bd_keel.sql (con INCLUDE)
--   B.  Versión basada en conjuntos (misma consulta, GROUP BY + CASE)
-- La sección C mide CPU y tiempo (STATISTICS TIME) por separado, para que
-- la pestaña Messages de las secciones A y B muestre solo las lecturas.
--
-- En SSMS, con "Include Actual Execution Plan" (Ctrl+M) se obtienen también
-- los planes reales. El script cambia el índice temporalmente y siempre lo
-- deja como lo crea create_bd_keel.sql; no modifica datos.
-- ============================================================================
USE BD_Keel;
GO
SET NOCOUNT ON;
EXEC sys.sp_set_session_context @key = N'id_tenant', @value = 1;
GO

-- Índice original (sin INCLUDE) y llamada de calentamiento, sin medir.
CREATE NONCLUSTERED INDEX ix_participacion_empleado
    ON dbo.participacion_trabajo (id_tenant, id_empleado)
    WITH (DROP_EXISTING = ON);
EXEC dbo.sp_reporte_carga_tecnicos @horas_umbral = 20;
GO

SET STATISTICS IO ON;
PRINT '== A1. Cursor con el índice original (sin INCLUDE): esperado Key Lookup sobre participacion_trabajo';
EXEC dbo.sp_reporte_carga_tecnicos @horas_umbral = 20;
SET STATISTICS IO OFF;
GO

-- Índice de create_bd_keel.sql (con INCLUDE) y calentamiento, sin medir.
CREATE NONCLUSTERED INDEX ix_participacion_empleado
    ON dbo.participacion_trabajo (id_tenant, id_empleado)
    INCLUDE (horas_trabajadas, funcion)
    WITH (DROP_EXISTING = ON);
EXEC dbo.sp_reporte_carga_tecnicos @horas_umbral = 20;
GO

SET STATISTICS IO ON;
PRINT '== A2. Cursor con el índice con INCLUDE (horas_trabajadas, funcion)';
EXEC dbo.sp_reporte_carga_tecnicos @horas_umbral = 20;
GO

PRINT '== B. Versión basada en conjuntos (GROUP BY + CASE)';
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
SET STATISTICS IO OFF;
GO

-- ----------------------------------------------------------------------------
-- C. CPU y tiempo transcurrido (con el índice con INCLUDE)
-- ----------------------------------------------------------------------------
SET STATISTICS TIME ON;
PRINT '== C1. Tiempo del cursor';
EXEC dbo.sp_reporte_carga_tecnicos @horas_umbral = 20;
GO
PRINT '== C2. Tiempo de la versión por conjuntos';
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
SET STATISTICS TIME OFF;
GO

-- Garantía: el índice queda como lo define create_bd_keel.sql, aunque una
-- sección anterior haya fallado.
CREATE NONCLUSTERED INDEX ix_participacion_empleado
    ON dbo.participacion_trabajo (id_tenant, id_empleado)
    INCLUDE (horas_trabajadas, funcion)
    WITH (DROP_EXISTING = ON);
GO
