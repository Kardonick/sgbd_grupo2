-- ============================================================================
-- MEDICIÓN DE LA PRUEBA DE VOLUMEN EN SQL SERVER: V2, V3 y espacio
-- Requisito previo: create_bd_keel.sql, carga_datos_bd_keel.sql y
-- carga_volumen_bd_keel.sql. Solo lee datos.
--
-- Casos (inquilino 3, mismos parámetros que MongoDB):
--   V2. Historial de inspecciones de la embarcación 100001 (30 inspecciones):
--       solicitud + inspeccion, ordenado por fecha. En MongoDB, como N03.
--   V3. Avance de la orden 100001 (3 trabajos, 6 avances): una fila por
--       trabajo con su último porcentaje. En MongoDB, las 3 bitácoras de la
--       orden con $match + $group, como N04.
-- Cada caso se mide dos veces, sin borrar índices:
--   recorrido completo: WITH (INDEX(0)) en las dos tablas del caso;
--   con índice: ix_solicitud_embarcacion + ix_inspeccion_solicitud (V2) y
--               ix_trabajo_orden + ix_avance_trabajo (V3).
-- Cada variante se ejecuta 6 veces: la primera calienta la caché y no se
-- cuenta; en la segunda se activa STATISTICS IO (lecturas en Messages) y las
-- 5 últimas dan la mediana del tiempo. Con "Include Actual Execution Plan"
-- (Ctrl+M) en SSMS, el plan de cada variante es el de cualquiera de sus
-- ejecuciones. Al final imprime el resumen y el espacio (sp_spaceused).
-- El tiempo se toma con SYSDATETIME() alrededor de cada ejecución; por debajo
-- de 1 ms queda cerca de la resolución del reloj (puede salir 0.000).
-- Guardar la salida con el nivel de crecimiento. Para emitir también los
-- planes reales como XML, establecer SESSION_CONTEXT('keel_plan_volumen') = 1.
-- ============================================================================
USE BD_Keel;
GO
SET NOCOUNT ON;
EXEC sys.sp_set_session_context @key = N'id_tenant', @value = 3;
GO

IF NOT EXISTS (SELECT 1 FROM dbo.avance_trabajo WHERE id_tenant = 3)
    THROW 50604, 'Falta el volumen: ejecute carga_volumen_bd_keel.sql.', 1;

IF (SELECT COUNT(*) FROM dbo.solicitud s JOIN dbo.inspeccion i
    ON i.id_tenant = s.id_tenant AND i.id_solicitud = s.id_solicitud
    WHERE s.id_tenant = 3 AND s.id_embarcacion = 100001) <> 30
    OR (SELECT COUNT(*) FROM dbo.trabajo WHERE id_tenant = 3 AND id_orden = 100001) <> 3
    OR (SELECT COUNT(*) FROM dbo.trabajo t JOIN dbo.avance_trabajo a
        ON a.id_tenant = t.id_tenant AND a.id_trabajo = t.id_trabajo
        WHERE t.id_tenant = 3 AND t.id_orden = 100001) <> 6
    THROW 50605, 'V2 debe devolver 30 inspecciones y V3, 3 trabajos con 6 avances.', 1;
GO

IF OBJECT_ID('tempdb..#medicion') IS NOT NULL DROP TABLE #medicion;
CREATE TABLE #medicion (
    caso VARCHAR(4), variante VARCHAR(30), ejecucion INT,
    filas INT, lecturas_logicas BIGINT NULL, ms DECIMAL(10,3)
);
GO

-- ----------------------------------------------------------------------------
-- Consultas de cada caso. @p es la embarcación (V2) o la orden (V3).
-- ----------------------------------------------------------------------------
DECLARE @consultas TABLE (caso VARCHAR(4), variante VARCHAR(30), orden INT, sql NVARCHAR(MAX), p INT);
INSERT @consultas VALUES
('V2', 'recorrido completo', 1, N'
SELECT i.id_inspeccion, i.fecha, s.id_solicitud, i.observaciones
FROM dbo.solicitud s WITH (INDEX(0))
JOIN dbo.inspeccion i WITH (INDEX(0)) ON i.id_tenant = s.id_tenant AND i.id_solicitud = s.id_solicitud
WHERE s.id_tenant = 3 AND s.id_embarcacion = @p
ORDER BY i.fecha DESC;
SET @salida = @@ROWCOUNT;', 100001),
('V2', 'con indice', 2, N'
SELECT i.id_inspeccion, i.fecha, s.id_solicitud, i.observaciones
FROM dbo.solicitud s WITH (INDEX(ix_solicitud_embarcacion))
JOIN dbo.inspeccion i WITH (INDEX(ix_inspeccion_solicitud)) ON i.id_tenant = s.id_tenant AND i.id_solicitud = s.id_solicitud
WHERE s.id_tenant = 3 AND s.id_embarcacion = @p
ORDER BY i.fecha DESC;
SET @salida = @@ROWCOUNT;', 100001),
('V3', 'recorrido completo', 3, N'
SELECT t.id_trabajo, t.estado, COUNT(*) AS avances,
       MAX(a.porcentaje_avance) AS ultimo_porcentaje, MAX(a.fecha_hora) AS ultimo_reporte
FROM dbo.trabajo t WITH (INDEX(0))
JOIN dbo.avance_trabajo a WITH (INDEX(0)) ON a.id_tenant = t.id_tenant AND a.id_trabajo = t.id_trabajo
WHERE t.id_tenant = 3 AND t.id_orden = @p
GROUP BY t.id_trabajo, t.estado
ORDER BY t.id_trabajo;
SET @salida = @@ROWCOUNT;', 100001),
('V3', 'con indice', 4, N'
SELECT t.id_trabajo, t.estado, COUNT(*) AS avances,
       MAX(a.porcentaje_avance) AS ultimo_porcentaje, MAX(a.fecha_hora) AS ultimo_reporte
FROM dbo.trabajo t WITH (INDEX(ix_trabajo_orden))
JOIN dbo.avance_trabajo a WITH (INDEX(ix_avance_trabajo)) ON a.id_tenant = t.id_tenant AND a.id_trabajo = t.id_trabajo
WHERE t.id_tenant = 3 AND t.id_orden = @p
GROUP BY t.id_trabajo, t.estado
ORDER BY t.id_trabajo;
SET @salida = @@ROWCOUNT;', 100001);

DECLARE @caso VARCHAR(4), @variante VARCHAR(30), @sql NVARCHAR(MAX), @p INT, @orden INT = 0;
DECLARE @i INT, @t0 DATETIME2(7), @ms DECIMAL(10,3), @filas INT, @lect0 BIGINT, @lect BIGINT;

WHILE 1 = 1
BEGIN
    SELECT TOP (1) @orden = orden, @caso = caso, @variante = variante, @sql = sql, @p = p
    FROM @consultas WHERE orden > @orden ORDER BY orden;
    IF @@ROWCOUNT = 0 BREAK;

    PRINT CONCAT('== ', @caso, ', ', @variante, ' (parametro ', @p, ')');
    SET @i = 0;
    WHILE @i <= 5
    BEGIN
        IF @i = 1 SET STATISTICS IO ON;
        SELECT @lect0 = logical_reads FROM sys.dm_exec_requests WHERE session_id = @@SPID;
        SET @t0 = SYSDATETIME();
        EXEC sys.sp_executesql @sql, N'@p INT, @salida INT OUTPUT', @p = @p, @salida = @filas OUTPUT;
        SET @ms = DATEDIFF(MICROSECOND, @t0, SYSDATETIME()) / 1000.0;
        SELECT @lect = logical_reads - @lect0 FROM sys.dm_exec_requests WHERE session_id = @@SPID;
        IF @i = 1 SET STATISTICS IO OFF;
        IF @i >= 1
            INSERT #medicion VALUES (@caso, @variante, @i, @filas, IIF(@i = 1, @lect, NULL), @ms);
        SET @i += 1;
    END;

    IF TRY_CONVERT(INT, SESSION_CONTEXT(N'keel_plan_volumen')) = 1
    BEGIN
        PRINT CONCAT('== Plan real ', @caso, ' | ', @variante);
        SET STATISTICS XML ON;
        EXEC sys.sp_executesql @sql, N'@p INT, @salida INT OUTPUT', @p = @p, @salida = @filas OUTPUT;
        SET STATISTICS XML OFF;
    END;
END;
GO

-- ----------------------------------------------------------------------------
-- Resumen: filas devueltas, lecturas lógicas y mediana de 5 ejecuciones
-- ----------------------------------------------------------------------------
PRINT '== Resumen de V2 y V3';
SELECT DISTINCT m.caso, m.variante,
       MAX(m.filas) OVER (PARTITION BY m.caso, m.variante) AS filas_devueltas,
       MAX(m.lecturas_logicas) OVER (PARTITION BY m.caso, m.variante) AS lecturas_logicas,
       CAST(PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY m.ms) OVER (PARTITION BY m.caso, m.variante) AS DECIMAL(10,3)) AS mediana_ms,
       CAST(MIN(m.ms) OVER (PARTITION BY m.caso, m.variante) AS DECIMAL(10,3)) AS minimo_ms,
       CAST(MAX(m.ms) OVER (PARTITION BY m.caso, m.variante) AS DECIMAL(10,3)) AS maximo_ms
FROM #medicion m
ORDER BY m.caso, m.variante DESC;

PRINT '== Tiempos de las 5 ejecuciones (ms)';
SELECT caso, variante, ejecucion, ms FROM #medicion ORDER BY caso, variante DESC, ejecucion;
GO

-- ----------------------------------------------------------------------------
-- Espacio ocupado (sp_spaceused). Incluye las pocas filas de los inquilinos 1 y 2.
-- ----------------------------------------------------------------------------
IF OBJECT_ID('tempdb..#espacio') IS NOT NULL DROP TABLE #espacio;
CREATE TABLE #espacio (tabla SYSNAME, filas VARCHAR(20), reservado VARCHAR(20), datos VARCHAR(20), indices VARCHAR(20), sin_usar VARCHAR(20));
DECLARE @tabla SYSNAME;
DECLARE tablas CURSOR LOCAL FAST_FORWARD FOR
    SELECT name FROM (VALUES ('solicitud'), ('inspeccion'), ('cotizacion'), ('cotizacion_historial'), ('detalle_cotizacion'),
                             ('orden_servicio'), ('trabajo'), ('avance_trabajo'), ('informe_tecnico'),
                             ('cliente'), ('representante'), ('embarcacion'), ('empleado'), ('equipo')) AS t(name);
OPEN tablas;
FETCH NEXT FROM tablas INTO @tabla;
WHILE @@FETCH_STATUS = 0
BEGIN
    INSERT #espacio EXEC sp_spaceused @tabla;
    FETCH NEXT FROM tablas INTO @tabla;
END;
CLOSE tablas;
DEALLOCATE tablas;

PRINT '== Espacio por tabla (sp_spaceused)';
WITH e AS (
    SELECT tabla, CAST(filas AS INT) AS filas,
           CAST(REPLACE(datos, ' KB', '') AS DECIMAL(12,0)) / 1024.0 AS datos_mb,
           CAST(REPLACE(indices, ' KB', '') AS DECIMAL(12,0)) / 1024.0 AS indices_mb,
           CAST(REPLACE(reservado, ' KB', '') AS DECIMAL(12,0)) / 1024.0 AS reservado_mb
    FROM #espacio
)
SELECT tabla, filas, CAST(datos_mb AS DECIMAL(10,2)) AS datos_mb, CAST(indices_mb AS DECIMAL(10,2)) AS indices_mb,
       CAST(reservado_mb AS DECIMAL(10,2)) AS reservado_mb
FROM e
UNION ALL
SELECT 'TOTAL', SUM(filas), CAST(SUM(datos_mb) AS DECIMAL(10,2)), CAST(SUM(indices_mb) AS DECIMAL(10,2)), CAST(SUM(reservado_mb) AS DECIMAL(10,2))
FROM e;

PRINT '== Espacio de la base (sp_spaceused)';
EXEC sp_spaceused;

PRINT '== Equipo y version';
SELECT @@VERSION AS version_sql_server,
       (SELECT cpu_count FROM sys.dm_os_sys_info) AS cpus_logicas,
       (SELECT CAST(physical_memory_kb / 1048576.0 AS DECIMAL(6,1)) FROM sys.dm_os_sys_info) AS ram_gb;

EXEC sys.sp_set_session_context @key = N'id_tenant', @value = NULL;
GO
