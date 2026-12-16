-- ============================================================================
-- CONSULTAS, PROCEDIMIENTOS ALMACENADOS Y FUNCIONES POR INTEGRANTE: BD_Keel
-- Startup: DALERST | Producto: Keel
-- Requisito previo: create_bd_keel.sql y carga_datos_bd_keel.sql.
--
-- Cada integrante implementa cinco (5) elementos sobre el módulo que diseñó:
-- consultas, procedimientos almacenados y una función.
--   Q01-Q05  Lenin Giomar Castro Aguirre   Módulos 1 y 2: clientes, solicitudes y cotizaciones
--   Q06-Q10  Franz Pool Nuñez Villazana    Módulo 3: órdenes, trabajos y avances
--   Q11-Q15  Roy Farid Puris Ricaldi       Módulo 4: almacén, kardex y compras
--   Q16-Q20  Dair David Ramos Jacay        Módulo 5: calidad, SSOMA, cobranza y cierre
--
-- Los procedimientos y funciones se crean con CREATE OR ALTER, así que el
-- script puede ejecutarse varias veces. Las demostraciones de los
-- procedimientos se ejecutan dentro de una transacción que siempre se
-- revierte: el script no deja cambios en los datos.
-- Todas las consultas trabajan como el inquilino 1 (RLS activo). Las que
-- dependen de "hoy" usan la fecha de corte 2026-11-28 para que el resultado
-- sea reproducible.
-- ============================================================================
USE BD_Keel;
GO
SET NOCOUNT ON;
SET QUOTED_IDENTIFIER ON;
SET ANSI_NULLS ON;
GO

-- ============================================================================
-- LENIN GIOMAR CASTRO AGUIRRE - Módulos 1 y 2
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Q05 (función). fn_historial_embarcacion: todo lo que el taller hizo a una
-- nave, de la solicitud a la orden. Función de tabla en línea: el optimizador
-- la expande como una vista con parámetro.
-- ----------------------------------------------------------------------------
CREATE OR ALTER FUNCTION dbo.fn_historial_embarcacion (@id_embarcacion INT)
RETURNS TABLE
AS
RETURN
(
    SELECT s.id_solicitud,
           CAST(s.fecha_recepcion AS DATE) AS fecha_solicitud,
           s.urgencia,
           s.problema_reportado,
           c.numero  AS cotizacion,
           c.version AS version_aprobada,
           c.total   AS total_aprobado,
           os.numero AS orden,
           os.estado AS estado_orden,
           os.fecha_cierre
    FROM dbo.solicitud s
    LEFT JOIN dbo.cotizacion c
           ON c.id_solicitud = s.id_solicitud AND c.tipo = 'Principal' AND c.estado = 'Aprobada'
    LEFT JOIN dbo.orden_servicio os
           ON os.id_cotizacion = c.id_cotizacion
    WHERE s.id_embarcacion = @id_embarcacion
);
GO

-- ----------------------------------------------------------------------------
-- Q04 (procedimiento). sp_registrar_solicitud: registra el pedido de un
-- cliente validando antes, con un mensaje claro, lo que las FK compuestas
-- rechazarían con un error técnico: que el representante y la nave sean del
-- cliente y que el representante siga vigente. El inquilino sale del
-- contexto de sesión, nunca de un parámetro.
-- ----------------------------------------------------------------------------
CREATE OR ALTER PROCEDURE dbo.sp_registrar_solicitud
    @id_cliente INT,
    @id_representante INT,
    @id_embarcacion INT,
    @canal VARCHAR(20),
    @problema VARCHAR(500),
    @urgencia VARCHAR(10),
    @id_solicitud INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;
    DECLARE @tenant INT = TRY_CAST(SESSION_CONTEXT(N'id_tenant') AS INT);
    IF @tenant IS NULL
        THROW 50101, 'Defina el inquilino con sp_set_session_context antes de registrar.', 1;
    IF NOT EXISTS (SELECT 1 FROM dbo.representante
                   WHERE id_representante = @id_representante AND id_cliente = @id_cliente
                     AND (fecha_fin IS NULL OR fecha_fin >= CAST(SYSDATETIME() AS DATE)))
        THROW 50102, 'El representante no pertenece al cliente o ya no está vigente.', 1;
    IF NOT EXISTS (SELECT 1 FROM dbo.embarcacion
                   WHERE id_embarcacion = @id_embarcacion AND id_cliente = @id_cliente)
        THROW 50103, 'La embarcación no pertenece al cliente.', 1;

    INSERT INTO dbo.solicitud (id_tenant, id_cliente, id_representante, id_embarcacion, fecha_recepcion, canal, problema_reportado, urgencia)
    VALUES (@tenant, @id_cliente, @id_representante, @id_embarcacion, SYSDATETIME(), @canal, @problema, @urgencia);
    SET @id_solicitud = SCOPE_IDENTITY();
END;
GO

-- ----------------------------------------------------------------------------
-- Q01 (procedimiento). sp_reporte_embudo_comercial: solicitudes, órdenes y
-- montos aprobados por cliente en un rango de fechas.
-- ----------------------------------------------------------------------------
CREATE OR ALTER PROCEDURE dbo.sp_reporte_embudo_comercial
    @fecha_desde DATE,
    @fecha_hasta DATE,
    @min_solicitudes INT = 1
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        IF @fecha_desde IS NULL OR @fecha_hasta IS NULL OR @fecha_desde > @fecha_hasta
            THROW 50104, N'Indique un rango de fechas válido para el reporte.', 1;
        IF @min_solicitudes IS NULL OR @min_solicitudes < 1
            THROW 50105, N'El mínimo de solicitudes debe ser mayor o igual a 1.', 1;

        DECLARE @tenant INT = TRY_CAST(SESSION_CONTEXT(N'id_tenant') AS INT);
        IF @tenant IS NULL
            THROW 50106, N'Defina el inquilino con sp_set_session_context antes de consultar.', 1;

        DECLARE @fin_del_dia DATETIME2(0) =
            DATEADD(SECOND, 86399, CONVERT(DATETIME2(0), @fecha_hasta));

        WITH solicitudes_del_periodo AS (
            SELECT id_tenant, id_solicitud, id_cliente
            FROM dbo.solicitud
            WHERE id_tenant = @tenant
              AND fecha_recepcion >= @fecha_desde
              AND fecha_recepcion <= @fin_del_dia
        ),
        cotizaciones_aprobadas AS (
            SELECT c.id_solicitud,
                   MAX(CASE WHEN c.tipo = 'Principal' THEN 1 ELSE 0 END) AS principal_aprobada,
                   SUM(c.total) AS monto_aprobado
            FROM dbo.cotizacion c
            JOIN solicitudes_del_periodo s
              ON s.id_tenant = c.id_tenant AND s.id_solicitud = c.id_solicitud
            WHERE c.estado = 'Aprobada'
              AND (c.tipo = 'Adicional' OR c.version = (
                    SELECT MAX(v.version)
                    FROM dbo.cotizacion v
                    WHERE v.id_tenant = c.id_tenant
                      AND v.numero = c.numero
                      AND v.tipo = 'Principal'
              ))
            GROUP BY c.id_solicitud
        ),
        ordenes_por_solicitud AS (
            SELECT c.id_solicitud, COUNT(*) AS ordenes
            FROM dbo.cotizacion c
            JOIN solicitudes_del_periodo s
              ON s.id_tenant = c.id_tenant AND s.id_solicitud = c.id_solicitud
            JOIN dbo.orden_servicio os
              ON os.id_tenant = c.id_tenant AND os.id_cotizacion = c.id_cotizacion
            GROUP BY c.id_solicitud
        )
        SELECT cl.razon_social AS cliente,
               COUNT(DISTINCT s.id_solicitud) AS solicitudes,
               SUM(ISNULL(c.principal_aprobada, 0)) AS con_cotizacion_aprobada,
               SUM(ISNULL(o.ordenes, 0)) AS ordenes,
               CAST(100.0 * SUM(ISNULL(o.ordenes, 0))
                    / NULLIF(COUNT(DISTINCT s.id_solicitud), 0) AS DECIMAL(5,1)) AS conversion_pct,
               SUM(ISNULL(c.monto_aprobado, 0)) AS monto_aprobado
        FROM solicitudes_del_periodo s
        JOIN dbo.cliente cl ON cl.id_tenant = s.id_tenant AND cl.id_cliente = s.id_cliente
        LEFT JOIN cotizaciones_aprobadas c ON c.id_solicitud = s.id_solicitud
        LEFT JOIN ordenes_por_solicitud o ON o.id_solicitud = s.id_solicitud
        GROUP BY cl.id_cliente, cl.razon_social
        HAVING COUNT(DISTINCT s.id_solicitud) >= @min_solicitudes
        ORDER BY monto_aprobado DESC, cl.razon_social;
    END TRY
    BEGIN CATCH
        THROW;
    END CATCH;
END;
GO

-- ============================================================================
-- FRANZ POOL NUÑEZ VILLAZANA - Módulo 3
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Q10 (función). fn_porcentaje_avance_orden: promedio del último avance
-- reportado de cada trabajo de la orden. Un trabajo Terminado cuenta 100 %
-- aunque no tenga reportes; uno sin reportes y sin terminar cuenta 0 %.
-- ----------------------------------------------------------------------------
CREATE OR ALTER FUNCTION dbo.fn_porcentaje_avance_orden (@id_orden INT)
RETURNS DECIMAL(5,2)
AS
BEGIN
    DECLARE @r DECIMAL(5,2);
    SELECT @r = AVG(CAST(CASE WHEN t.estado = 'Terminado' THEN 100 ELSE ISNULL(u.porcentaje_avance, 0) END AS DECIMAL(5,2)))
    FROM dbo.trabajo t
    OUTER APPLY (SELECT TOP (1) a.porcentaje_avance
                 FROM dbo.avance_trabajo a
                 WHERE a.id_trabajo = t.id_trabajo
                 ORDER BY a.fecha_hora DESC) u
    WHERE t.id_orden = @id_orden;
    RETURN ISNULL(@r, 0);
END;
GO

-- ----------------------------------------------------------------------------
-- Q09 (procedimiento). sp_registrar_avance: el técnico reporta avance. Valida
-- que participe en el trabajo, que el porcentaje no retroceda y que el
-- trabajo no esté terminado; luego actualiza el estado del trabajo en la
-- misma transacción (Terminado al llegar a 100 %).
-- ----------------------------------------------------------------------------
CREATE OR ALTER PROCEDURE dbo.sp_registrar_avance
    @id_trabajo INT,
    @id_empleado INT,
    @descripcion VARCHAR(500),
    @porcentaje DECIMAL(5,2),
    @estado VARCHAR(30)
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;
    DECLARE @tenant INT = TRY_CAST(SESSION_CONTEXT(N'id_tenant') AS INT);
    DECLARE @estado_actual VARCHAR(30), @ultimo DECIMAL(5,2);

    SELECT @estado_actual = estado FROM dbo.trabajo WHERE id_trabajo = @id_trabajo;
    IF @estado_actual IS NULL
        THROW 50201, 'El trabajo no existe para este inquilino.', 1;
    IF @estado_actual = 'Terminado'
        THROW 50202, 'El trabajo ya está terminado; no admite más avances.', 1;
    IF NOT EXISTS (SELECT 1 FROM dbo.participacion_trabajo WHERE id_trabajo = @id_trabajo AND id_empleado = @id_empleado)
        THROW 50203, 'El empleado no participa en este trabajo.', 1;
    SELECT @ultimo = MAX(porcentaje_avance) FROM dbo.avance_trabajo WHERE id_trabajo = @id_trabajo;
    IF @porcentaje < ISNULL(@ultimo, 0)
        THROW 50204, 'El porcentaje de avance no puede ser menor que el último reportado.', 1;

    IF @porcentaje = 100 SET @estado = 'Terminado';

    BEGIN TRANSACTION;
        INSERT INTO dbo.avance_trabajo (id_tenant, id_trabajo, id_empleado, fecha_hora, descripcion, estado_reportado, porcentaje_avance)
        VALUES (@tenant, @id_trabajo, @id_empleado, SYSDATETIME(), @descripcion, @estado, @porcentaje);
        UPDATE dbo.trabajo
           SET estado = @estado,
               fecha_inicio_real = ISNULL(fecha_inicio_real, CAST(SYSDATETIME() AS DATE)),
               fecha_fin_real = CASE WHEN @estado = 'Terminado' THEN CAST(SYSDATETIME() AS DATE) ELSE fecha_fin_real END,
               motivo_espera = CASE WHEN @estado = 'En espera' THEN motivo_espera END
         WHERE id_trabajo = @id_trabajo;
    COMMIT TRANSACTION;
END;
GO

-- ----------------------------------------------------------------------------
-- Q07 (procedimiento). sp_reporte_carga_tecnicos: carga de horas-hombre de
-- cada técnico con ranking y clasificación. Recorre a los técnicos con un
-- cursor y clasifica cada fila con IF...ELSE: SOBRECARGADO si supera el
-- umbral, NORMAL entre el 50 % y el 100 % del umbral y DISPONIBLE por debajo.
-- Valida los parámetros con TRY...CATCH y libera el cursor también si falla.
-- ----------------------------------------------------------------------------
CREATE OR ALTER PROCEDURE dbo.sp_reporte_carga_tecnicos
    @horas_umbral DECIMAL(6,2) = 20,
    @id_orden INT = NULL
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @reporte TABLE (
        id_empleado INT NOT NULL PRIMARY KEY,
        tecnico VARCHAR(201) NOT NULL,
        especialidad VARCHAR(100) NULL,
        como_responsable INT NOT NULL,
        como_apoyo INT NOT NULL,
        horas DECIMAL(9,2) NOT NULL,
        carga VARCHAR(12) NOT NULL
    );
    DECLARE @id_empleado INT, @tecnico VARCHAR(201), @especialidad VARCHAR(100),
            @como_responsable INT, @como_apoyo INT, @horas DECIMAL(9,2),
            @carga VARCHAR(12);

    BEGIN TRY
        IF @horas_umbral IS NULL OR @horas_umbral <= 0
            THROW 50205, N'El umbral de horas debe ser mayor que cero.', 1;

        DECLARE @tenant INT = TRY_CAST(SESSION_CONTEXT(N'id_tenant') AS INT);
        IF @tenant IS NULL
            THROW 50206, N'Defina el inquilino con sp_set_session_context antes de consultar.', 1;

        IF @id_orden IS NOT NULL AND NOT EXISTS (
            SELECT 1 FROM dbo.orden_servicio
            WHERE id_orden = @id_orden AND id_tenant = @tenant)
            THROW 50207, N'La orden indicada no existe para este inquilino.', 1;

        DECLARE cur CURSOR LOCAL FAST_FORWARD FOR
            SELECT e.id_empleado,
                   e.nombres + ' ' + e.apellidos,
                   e.especialidad,
                   SUM(CASE WHEN p.funcion = 'Responsable' THEN 1 ELSE 0 END),
                   SUM(CASE WHEN p.funcion = 'Apoyo' THEN 1 ELSE 0 END),
                   SUM(p.horas_trabajadas)
            FROM dbo.participacion_trabajo p
            JOIN dbo.empleado e ON e.id_empleado = p.id_empleado
            JOIN dbo.trabajo t ON t.id_trabajo = p.id_trabajo
            WHERE p.id_tenant = @tenant
              AND (@id_orden IS NULL OR t.id_orden = @id_orden)
            GROUP BY e.id_empleado, e.nombres, e.apellidos, e.especialidad;

        OPEN cur;
        FETCH NEXT FROM cur INTO @id_empleado, @tecnico, @especialidad,
                                 @como_responsable, @como_apoyo, @horas;
        WHILE @@FETCH_STATUS = 0
        BEGIN
            IF @horas > @horas_umbral
                SET @carga = 'SOBRECARGADO';
            ELSE IF @horas >= @horas_umbral * 0.5
                SET @carga = 'NORMAL';
            ELSE
                SET @carga = 'DISPONIBLE';

            INSERT INTO @reporte (id_empleado, tecnico, especialidad, como_responsable, como_apoyo, horas, carga)
            VALUES (@id_empleado, @tecnico, @especialidad, @como_responsable, @como_apoyo, @horas, @carga);

            FETCH NEXT FROM cur INTO @id_empleado, @tecnico, @especialidad,
                                     @como_responsable, @como_apoyo, @horas;
        END;
        CLOSE cur;
        DEALLOCATE cur;

        SELECT DENSE_RANK() OVER (ORDER BY r.horas DESC) AS ranking,
               r.tecnico, r.especialidad, r.como_responsable, r.como_apoyo, r.horas,
               CAST(100.0 * r.horas / @horas_umbral AS DECIMAL(6,1)) AS pct_umbral,
               r.carga
        FROM @reporte r
        ORDER BY ranking, r.tecnico;
    END TRY
    BEGIN CATCH
        -- -1 = cerrado, >= 0 = abierto, -3 = no existe: se libera en ambos casos.
        IF CURSOR_STATUS('local', 'cur') >= -1
        BEGIN
            IF CURSOR_STATUS('local', 'cur') >= 0
                CLOSE cur;
            DEALLOCATE cur;
        END;
        THROW;
    END CATCH;
END;
GO

-- ============================================================================
-- ROY FARID PURIS RICALDI - Módulo 4
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Q15 (función). fn_kardex_articulo: movimientos de un artículo con su efecto
-- firmado y el saldo acumulado (SUM ... OVER), como en una tarjeta de kardex.
-- ----------------------------------------------------------------------------
CREATE OR ALTER FUNCTION dbo.fn_kardex_articulo (@id_articulo INT)
RETURNS TABLE
AS
RETURN
(
    SELECT m.id_movimiento,
           m.fecha,
           m.tipo,
           m.cantidad,
           x.efecto,
           SUM(x.efecto) OVER (ORDER BY m.fecha, m.id_movimiento ROWS UNBOUNDED PRECEDING) AS saldo,
           m.id_trabajo,
           m.observacion
    FROM dbo.movimiento_almacen m
    CROSS APPLY (SELECT CASE WHEN m.tipo IN ('Ingreso', 'Devolucion', 'Ajuste entrada') THEN m.cantidad
                             ELSE -m.cantidad END AS efecto) x
    WHERE m.id_articulo = @id_articulo
);
GO

-- ----------------------------------------------------------------------------
-- Q14 (procedimiento). sp_registrar_salida: almacén entrega material a un
-- trabajo. Valida con mensajes claros (stock suficiente, trabajo abierto,
-- roles de quien entrega y quien recibe) antes de que actúen los CHECK; el
-- trigger del kardex descuenta el stock.
-- ----------------------------------------------------------------------------
CREATE OR ALTER PROCEDURE dbo.sp_registrar_salida
    @id_articulo INT,
    @id_trabajo INT,
    @id_entrega INT,
    @id_recibe INT,
    @cantidad DECIMAL(10,2),
    @observacion VARCHAR(255) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;
    DECLARE @tenant INT = TRY_CAST(SESSION_CONTEXT(N'id_tenant') AS INT);
    DECLARE @stock DECIMAL(10,2), @estado_trabajo VARCHAR(30), @msg NVARCHAR(300);

    SELECT @stock = stock_actual FROM dbo.articulo WHERE id_articulo = @id_articulo;
    IF @stock IS NULL
        THROW 50301, 'El artículo no existe para este inquilino.', 1;
    SELECT @estado_trabajo = estado FROM dbo.trabajo WHERE id_trabajo = @id_trabajo;
    IF @estado_trabajo IS NULL OR @estado_trabajo = 'Terminado'
        THROW 50302, 'El trabajo no existe o ya está terminado.', 1;
    IF NOT EXISTS (SELECT 1 FROM dbo.empleado WHERE id_empleado = @id_entrega AND rol = 'Almacen' AND activo = 1)
        THROW 50303, 'Quien entrega debe ser personal de almacén activo.', 1;
    IF NOT EXISTS (SELECT 1 FROM dbo.participacion_trabajo WHERE id_trabajo = @id_trabajo AND id_empleado = @id_recibe)
        THROW 50304, 'Quien recibe debe participar en el trabajo.', 1;
    IF @cantidad > @stock
    BEGIN
        SET @msg = CONCAT('Stock insuficiente: se piden ', @cantidad, ' y hay ', @stock, '.');
        THROW 50305, @msg, 1;
    END;

    INSERT INTO dbo.movimiento_almacen (id_tenant, id_articulo, id_trabajo, id_empleado_entrega, id_empleado_recibe, tipo, cantidad, fecha, observacion)
    VALUES (@tenant, @id_articulo, @id_trabajo, @id_entrega, @id_recibe, 'Salida', @cantidad, SYSDATETIME(), @observacion);
END;
GO

-- ============================================================================
-- DAIR DAVID RAMOS JACAY - Módulo 5
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Q20 (función). fn_saldo_orden: total aprobado de la orden (cotización
-- principal más adicionales aprobados) menos los pagos verificados.
-- ----------------------------------------------------------------------------
CREATE OR ALTER FUNCTION dbo.fn_saldo_orden (@id_orden INT)
RETURNS DECIMAL(12,2)
AS
BEGIN
    DECLARE @aprobado DECIMAL(12,2), @pagado DECIMAL(12,2);
    SELECT @aprobado = SUM(c.total)
    FROM dbo.cotizacion c
    JOIN dbo.orden_servicio os ON os.id_orden = @id_orden
    WHERE c.estado = 'Aprobada' AND (c.id_cotizacion = os.id_cotizacion OR c.id_orden = os.id_orden);
    SELECT @pagado = SUM(monto) FROM dbo.pago WHERE id_orden = @id_orden AND verificado = 1;
    RETURN ISNULL(@aprobado, 0) - ISNULL(@pagado, 0);
END;
GO

-- ----------------------------------------------------------------------------
-- Q19 (procedimiento). sp_cerrar_orden: cierra la orden solo si todos los
-- trabajos están terminados, el último intento de cada prueba técnica es
-- conforme, el informe tiene conformidad, no hay controles SSOMA abiertos y
-- el saldo es cero; calcula el fin de la garantía. Devuelve en un solo
-- mensaje todos los motivos que impiden el cierre.
-- ----------------------------------------------------------------------------
CREATE OR ALTER PROCEDURE dbo.sp_cerrar_orden
    @id_orden INT,
    @fecha_cierre DATE,
    @dias_garantia INT,
    @condiciones VARCHAR(255)
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;
    DECLARE @motivos NVARCHAR(1000) = N'';

    IF NOT EXISTS (SELECT 1 FROM dbo.orden_servicio WHERE id_orden = @id_orden)
        THROW 50501, 'La orden no existe para este inquilino.', 1;
    IF EXISTS (SELECT 1 FROM dbo.trabajo WHERE id_orden = @id_orden AND estado <> 'Terminado')
        SET @motivos += N' trabajos sin terminar;';
    IF EXISTS (
        SELECT 1
        FROM (
            SELECT p.resultado,
                   ROW_NUMBER() OVER (
                       PARTITION BY p.id_trabajo, p.tipo_prueba, p.parametro
                       ORDER BY p.numero_intento DESC, p.id_prueba DESC
                   ) AS rn
            FROM dbo.prueba p
            JOIN dbo.trabajo t ON t.id_trabajo = p.id_trabajo
            WHERE t.id_orden = @id_orden
        ) ult
        WHERE ult.rn = 1 AND ult.resultado = 'No conforme'
    )
        SET @motivos += N' pruebas técnicas no conformes;';
    IF NOT EXISTS (SELECT 1 FROM dbo.informe_tecnico WHERE id_orden = @id_orden AND estado_conformidad = 'Conforme')
        SET @motivos += N' informe sin conformidad del cliente;';
    IF EXISTS (SELECT 1 FROM dbo.observacion_ssoma WHERE id_orden = @id_orden AND estado = 'Abierta')
        SET @motivos += N' observaciones SSOMA abiertas;';
    IF dbo.fn_saldo_orden(@id_orden) > 0
        SET @motivos += N' saldo pendiente de ' + CAST(dbo.fn_saldo_orden(@id_orden) AS NVARCHAR(20)) + N';';
    IF @motivos <> N''
    BEGIN
        SET @motivos = N'No se puede cerrar la orden:' + @motivos;
        THROW 50502, @motivos, 1;
    END;

    UPDATE dbo.orden_servicio
       SET estado = 'Cerrada', fecha_cierre = @fecha_cierre,
           condiciones_garantia = @condiciones,
           fecha_fin_garantia = DATEADD(DAY, @dias_garantia, @fecha_cierre)
     WHERE id_orden = @id_orden;
END;
GO

-- ============================================================================
-- EJECUCIÓN: a partir de aquí se trabaja como el inquilino 1
-- ============================================================================
EXEC sys.sp_set_session_context @key = N'id_tenant', @value = 1;
GO

-- ----------------------------------------------------------------------------
-- Q01 (Castro). Embudo comercial por cliente
-- Esperado: Pesquera Diamante y Pesquera Bahía Azul tienen una solicitud,
-- una aprobación y una orden cada una. Montos: 5770.20 y 2666.80.
-- El segundo llamado rechaza las fechas invertidas (50104).
-- ----------------------------------------------------------------------------
PRINT '== Q01. Embudo comercial por cliente (Castro)';
EXEC dbo.sp_reporte_embudo_comercial @fecha_desde = '20261101', @fecha_hasta = '20261130';

BEGIN TRY
    EXEC dbo.sp_reporte_embudo_comercial @fecha_desde = '20261130', @fecha_hasta = '20261101';
    THROW 50107, N'La Q01 aceptó un rango de fechas invertido.', 1;
END TRY
BEGIN CATCH
    IF ERROR_NUMBER() <> 50104
        THROW;
    PRINT ERROR_MESSAGE();
END CATCH;
GO

-- ----------------------------------------------------------------------------
-- Q02 (Castro). Negociación: variación entre versiones de una cotización
-- Propósito: mostrar cómo cambió el monto en cada nueva versión (LAG).
-- Esperado: en COT-2026-0041 la v2 quita 4 horas de mano de obra pero añade
-- el aceite: pasa de 5074.00 a 5121.20 (+47.20, +0.93 %). COT-2026-0052
-- tiene una sola versión.
-- ----------------------------------------------------------------------------
PRINT '== Q02. Variacion entre versiones de cotizacion (Castro)';
SELECT c.numero, c.version, c.fecha_emision, c.estado, c.total,
       LAG(c.total) OVER (PARTITION BY c.numero ORDER BY c.version) AS total_version_anterior,
       c.total - LAG(c.total) OVER (PARTITION BY c.numero ORDER BY c.version) AS variacion,
       CAST(100.0 * (c.total - LAG(c.total) OVER (PARTITION BY c.numero ORDER BY c.version))
            / NULLIF(LAG(c.total) OVER (PARTITION BY c.numero ORDER BY c.version), 0) AS DECIMAL(6,2)) AS variacion_pct
FROM dbo.cotizacion c
WHERE c.tipo = 'Principal'
ORDER BY c.numero, c.version;
GO

-- ----------------------------------------------------------------------------
-- Q03 (Castro). Tiempo de respuesta comercial
-- Propósito: medir los días entre la solicitud, la inspección, la primera
-- cotización, la aprobación y la apertura de la orden (indicador de la
-- problemática 1.2.1: demoras en cotizar).
-- Esperado: OS-2026-0018 aprueba a los 3 días y abre a los 4;
-- OS-2026-0021 aprueba a los 3 días y abre a los 4.
-- ----------------------------------------------------------------------------
PRINT '== Q03. Tiempo de respuesta comercial (Castro)';
SELECT s.id_solicitud, cl.razon_social AS cliente,
       CAST(s.fecha_recepcion AS DATE) AS recibida,
       DATEDIFF(DAY, s.fecha_recepcion, i.fecha)            AS dias_a_inspeccion,
       DATEDIFF(DAY, s.fecha_recepcion, c1.primera_emision) AS dias_a_primera_cotizacion,
       DATEDIFF(DAY, s.fecha_recepcion, ca.fecha_aprobacion) AS dias_a_aprobacion,
       DATEDIFF(DAY, s.fecha_recepcion, os.fecha_apertura)  AS dias_a_orden,
       os.numero AS orden
FROM dbo.solicitud s
JOIN dbo.cliente cl ON cl.id_cliente = s.id_cliente
LEFT JOIN dbo.inspeccion i ON i.id_solicitud = s.id_solicitud
OUTER APPLY (SELECT MIN(fecha_emision) AS primera_emision FROM dbo.cotizacion WHERE id_solicitud = s.id_solicitud AND tipo = 'Principal') c1
LEFT JOIN dbo.cotizacion ca ON ca.id_solicitud = s.id_solicitud AND ca.tipo = 'Principal' AND ca.estado = 'Aprobada'
LEFT JOIN dbo.orden_servicio os ON os.id_cotizacion = ca.id_cotizacion
ORDER BY s.id_solicitud;
GO

-- ----------------------------------------------------------------------------
-- Q04 (Castro). Demostración de sp_registrar_solicitud
-- Esperado: la primera llamada registra la solicitud; la segunda se rechaza
-- porque la representante de Bahía Azul no pertenece a Pesquera Diamante.
-- ----------------------------------------------------------------------------
PRINT '== Q04. sp_registrar_solicitud (Castro)';
DECLARE @res TABLE (llamada VARCHAR(60), resultado VARCHAR(12), detalle NVARCHAR(300));
DECLARE @cli INT = (SELECT id_cliente FROM dbo.cliente WHERE ruc = '20159473148');
DECLARE @rep INT = (SELECT id_representante FROM dbo.representante WHERE id_cliente = @cli);
DECLARE @rep_otro INT = (SELECT id_representante FROM dbo.representante WHERE id_cliente <> @cli);
DECLARE @emb INT = (SELECT id_embarcacion FROM dbo.embarcacion WHERE matricula = 'CO-21458-PM');
DECLARE @nuevo INT;
BEGIN TRANSACTION;
BEGIN TRY
    EXEC dbo.sp_registrar_solicitud @cli, @rep, @emb, 'Plataforma Web', 'Ruido anormal en el compresor de bodega.', 'Media', @nuevo OUTPUT;
    INSERT @res SELECT 'Diamante + su representante + Polar IV', 'REGISTRADA', 'solicitud en estado ' + estado FROM dbo.solicitud WHERE id_solicitud = @nuevo;
END TRY
BEGIN CATCH
    INSERT @res VALUES ('Diamante + su representante + Polar IV', 'RECHAZADA', ERROR_MESSAGE());
END CATCH;
BEGIN TRY
    EXEC dbo.sp_registrar_solicitud @cli, @rep_otro, @emb, 'Correo', 'Prueba de coherencia.', 'Baja', @nuevo OUTPUT;
    INSERT @res VALUES ('Diamante + representante de Bahía Azul', 'REGISTRADA', '');
END TRY
BEGIN CATCH
    INSERT @res VALUES ('Diamante + representante de Bahía Azul', 'RECHAZADA', ERROR_MESSAGE());
END CATCH;
IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
SELECT * FROM @res;
GO

-- ----------------------------------------------------------------------------
-- Q05 (Castro). Uso de fn_historial_embarcacion
-- Esperado: E/P Polar IV con la solicitud de noviembre, COT-2026-0041 v2
-- (5121.20) y OS-2026-0018 Cerrada.
-- ----------------------------------------------------------------------------
PRINT '== Q05. fn_historial_embarcacion (Castro)';
SELECT h.*
FROM dbo.embarcacion e
CROSS APPLY dbo.fn_historial_embarcacion(e.id_embarcacion) h
WHERE e.matricula = 'CO-21458-PM';
GO

-- ----------------------------------------------------------------------------
-- Q06 (Nuñez). Avance de cada orden de servicio
-- Propósito: tablero del jefe técnico: trabajos totales, terminados y en
-- espera, y el porcentaje de avance de la orden (fn_porcentaje_avance_orden).
-- Esperado: OS-2026-0018 2/2 terminados, 100.00; OS-2026-0021 1/2
-- terminados, 1 en espera, 65.00.
-- ----------------------------------------------------------------------------
PRINT '== Q06. Avance por orden (Nunez)';
SELECT os.numero, os.estado,
       COUNT(*) AS trabajos,
       SUM(CASE WHEN t.estado = 'Terminado' THEN 1 ELSE 0 END) AS terminados,
       SUM(CASE WHEN t.estado = 'En espera' THEN 1 ELSE 0 END) AS en_espera,
       dbo.fn_porcentaje_avance_orden(os.id_orden) AS avance_pct
FROM dbo.orden_servicio os
JOIN dbo.trabajo t ON t.id_orden = os.id_orden
GROUP BY os.id_orden, os.numero, os.estado
ORDER BY os.numero;
GO

-- ----------------------------------------------------------------------------
-- Q07 (Nuñez). Carga de los técnicos (procedimiento con cursor)
-- Propósito: ranking de horas-hombre de la cuadrilla (DENSE_RANK), en cuántos
-- trabajos fue responsable o apoyo cada técnico y su nivel de carga.
-- Esperado: con umbral 20, Luis Huamán (25.0 h) y Miguel Paredes (22.0 h)
-- salen SOBRECARGADO; con umbral 24, solo Luis (Miguel queda NORMAL).
-- El tercer llamado rechaza el umbral 0 (50205) y el cuarto una orden que
-- no existe (50207).
-- ----------------------------------------------------------------------------
PRINT '== Q07. Carga de los tecnicos con cursor (Nunez)';
EXEC dbo.sp_reporte_carga_tecnicos @horas_umbral = 20;
EXEC dbo.sp_reporte_carga_tecnicos @horas_umbral = 24;

BEGIN TRY
    EXEC dbo.sp_reporte_carga_tecnicos @horas_umbral = 0;
    THROW 50208, N'La Q07 aceptó un umbral de horas igual a cero.', 1;
END TRY
BEGIN CATCH
    IF ERROR_NUMBER() <> 50205
        THROW;
    PRINT ERROR_MESSAGE();
END CATCH;

BEGIN TRY
    EXEC dbo.sp_reporte_carga_tecnicos @horas_umbral = 20, @id_orden = -1;
    THROW 50208, N'La Q07 aceptó una orden inexistente.', 1;
END TRY
BEGIN CATCH
    IF ERROR_NUMBER() <> 50207
        THROW;
    PRINT ERROR_MESSAGE();
END CATCH;
GO

-- ----------------------------------------------------------------------------
-- Q08 (Nuñez). Trabajos atrasados o detenidos a la fecha de corte
-- Propósito: alertar los trabajos que pasaron su fin previsto sin terminar o
-- que están en espera, con el motivo y el trabajo del que dependen.
-- Esperado (corte 2026-11-28): el cambio de válvula de OS-2026-0021, En
-- espera, sin atraso todavía (vence ese día) y con el motivo registrado.
-- ----------------------------------------------------------------------------
PRINT '== Q08. Trabajos atrasados o en espera (Nunez)';
DECLARE @corte DATE = '2026-11-28';
SELECT os.numero, t.id_trabajo, t.descripcion, t.estado,
       t.fecha_fin_prevista,
       CASE WHEN @corte > t.fecha_fin_prevista THEN DATEDIFF(DAY, t.fecha_fin_prevista, @corte) ELSE 0 END AS dias_atraso,
       e.nombres + ' ' + e.apellidos AS responsable,
       tp.descripcion AS depende_de,
       t.motivo_espera
FROM dbo.trabajo t
JOIN dbo.orden_servicio os ON os.id_orden = t.id_orden
JOIN dbo.empleado e ON e.id_empleado = t.id_responsable
LEFT JOIN dbo.trabajo tp ON tp.id_trabajo = t.id_trabajo_previo
WHERE t.estado <> 'Terminado'
  AND (t.estado = 'En espera' OR t.fecha_fin_prevista < @corte)
ORDER BY dias_atraso DESC;
GO

-- ----------------------------------------------------------------------------
-- Q09 (Nuñez). Demostración de sp_registrar_avance
-- Esperado: Miguel Paredes reporta 60 % en el cambio de válvula (aceptado y
-- el trabajo pasa a En ejecucion); Luis Huamán no participa en ese trabajo
-- (rechazado); un 20 % posterior se rechaza porque retrocede.
-- ----------------------------------------------------------------------------
PRINT '== Q09. sp_registrar_avance (Nunez)';
DECLARE @res TABLE (llamada VARCHAR(60), resultado VARCHAR(12), detalle NVARCHAR(300));
DECLARE @tr INT = (SELECT id_trabajo FROM dbo.trabajo WHERE estado = 'En espera');
DECLARE @miguel INT = (SELECT id_empleado FROM dbo.empleado WHERE dni = '46325874');
DECLARE @luis INT = (SELECT id_empleado FROM dbo.empleado WHERE dni = '47852369');
BEGIN TRANSACTION;
BEGIN TRY
    EXEC dbo.sp_registrar_avance @tr, @miguel, 'Válvula recibida e instalada; falta soldar.', 60, 'En ejecucion';
    INSERT @res SELECT 'Miguel Paredes, 60 %', 'REGISTRADO', 'trabajo en estado ' + estado FROM dbo.trabajo WHERE id_trabajo = @tr;
END TRY
BEGIN CATCH
    INSERT @res VALUES ('Miguel Paredes, 60 %', 'RECHAZADO', ERROR_MESSAGE());
END CATCH;
BEGIN TRY
    EXEC dbo.sp_registrar_avance @tr, @luis, 'Avance de otro técnico.', 70, 'En ejecucion';
    INSERT @res VALUES ('Luis Huamán, 70 %', 'REGISTRADO', '');
END TRY
BEGIN CATCH
    INSERT @res VALUES ('Luis Huamán, 70 %', 'RECHAZADO', ERROR_MESSAGE());
END CATCH;
BEGIN TRY
    EXEC dbo.sp_registrar_avance @tr, @miguel, 'Corrección a la baja.', 20, 'En ejecucion';
    INSERT @res VALUES ('Miguel Paredes, 20 %', 'REGISTRADO', '');
END TRY
BEGIN CATCH
    INSERT @res VALUES ('Miguel Paredes, 20 %', 'RECHAZADO', ERROR_MESSAGE());
END CATCH;
IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
SELECT * FROM @res;
GO

-- ----------------------------------------------------------------------------
-- Q10 (Nuñez). Uso de fn_porcentaje_avance_orden con el último avance de
-- cada trabajo. Esperado: OS-2026-0021 = (100 + 30) / 2 = 65.00.
-- ----------------------------------------------------------------------------
PRINT '== Q10. fn_porcentaje_avance_orden (Nunez)';
SELECT os.numero, t.id_trabajo, t.estado,
       (SELECT TOP (1) a.porcentaje_avance FROM dbo.avance_trabajo a
         WHERE a.id_trabajo = t.id_trabajo ORDER BY a.fecha_hora DESC) AS ultimo_avance,
       dbo.fn_porcentaje_avance_orden(os.id_orden) AS avance_orden
FROM dbo.orden_servicio os
JOIN dbo.trabajo t ON t.id_orden = os.id_orden
WHERE os.numero = 'OS-2026-0021';
GO

-- ----------------------------------------------------------------------------
-- Q11 (Puris). Reposición: artículos en o bajo el stock mínimo
-- Propósito: decidir qué comprar descontando lo que ya está pedido y no ha
-- llegado (pedido - recibido de compras no anuladas).
-- Esperado: REP-VET-01 (stock 1 = mínimo, 1 en camino, no reponer) y
-- HER-BVA-01 (stock 1 = mínimo, nada pedido: reponer 1).
-- ----------------------------------------------------------------------------
PRINT '== Q11. Reposicion de inventario (Puris)';
SELECT a.codigo, a.descripcion, a.tipo, a.stock_actual, a.stock_minimo,
       ISNULL(p.en_camino, 0) AS en_camino,
       CASE WHEN a.stock_actual + ISNULL(p.en_camino, 0) <= a.stock_minimo
            THEN a.stock_minimo + 1 - a.stock_actual - ISNULL(p.en_camino, 0) ELSE 0 END AS sugerido_comprar
FROM dbo.articulo a
OUTER APPLY (SELECT SUM(dc.cantidad_pedida - dc.cantidad_recibida) AS en_camino
             FROM dbo.detalle_compra dc
             JOIN dbo.orden_compra oc ON oc.id_compra = dc.id_compra
             WHERE dc.id_articulo = a.id_articulo AND oc.estado <> 'Anulada') p
WHERE a.stock_actual <= a.stock_minimo
ORDER BY sugerido_comprar DESC, a.codigo;
GO

-- ----------------------------------------------------------------------------
-- Q12 (Puris). Valorización del inventario por tipo de artículo
-- Propósito: capital inmovilizado en almacén con subtotales por tipo y total
-- general (GROUPING SETS).
-- Esperado: Gas 1824.00, Herramienta 6000.00, Material 640.00,
-- Repuesto 705.00; total 9169.00.
-- ----------------------------------------------------------------------------
PRINT '== Q12. Valorizacion del inventario (Puris)';
SELECT CASE WHEN GROUPING(a.tipo) = 1 THEN 'TOTAL' ELSE a.tipo END AS tipo,
       CASE WHEN GROUPING(a.codigo) = 1 THEN '(subtotal)' ELSE a.codigo END AS codigo,
       SUM(a.stock_actual) AS unidades,
       CAST(SUM(a.stock_actual * a.precio_unitario) AS DECIMAL(12,2)) AS valor_soles
FROM dbo.articulo a
GROUP BY GROUPING SETS ((a.tipo, a.codigo), (a.tipo), ())
ORDER BY GROUPING(a.tipo), a.tipo, GROUPING(a.codigo), a.codigo;
GO

-- ----------------------------------------------------------------------------
-- Q13 (Puris). Materiales: cotizado contra consumido por orden
-- Propósito: comparar lo que se cotizó al cliente por cada artículo con lo
-- que realmente salió del almacén (salidas menos devoluciones) valorizado a
-- costo, para ver el margen de materiales.
-- Esperado: en OS-2026-0018 se cotizaron 25 kg de R-507 y se consumieron 22;
-- los repuestos y el aceite coinciden con lo cotizado.
-- ----------------------------------------------------------------------------
PRINT '== Q13. Cotizado contra consumido (Puris)';
WITH consumo AS (
    SELECT t.id_orden, m.id_articulo,
           SUM(CASE WHEN m.tipo = 'Salida' THEN m.cantidad WHEN m.tipo = 'Devolucion' THEN -m.cantidad ELSE 0 END) AS neto
    FROM dbo.movimiento_almacen m
    JOIN dbo.trabajo t ON t.id_trabajo = m.id_trabajo
    WHERE m.tipo IN ('Salida', 'Devolucion')
    GROUP BY t.id_orden, m.id_articulo
),
cotizado AS (
    SELECT os.id_orden, d.id_articulo, SUM(d.cantidad) AS cantidad, SUM(d.subtotal) AS precio_venta
    FROM dbo.orden_servicio os
    JOIN dbo.detalle_cotizacion d ON d.id_cotizacion = os.id_cotizacion
    WHERE d.id_articulo IS NOT NULL
    GROUP BY os.id_orden, d.id_articulo
)
SELECT os.numero, a.codigo, a.tipo,
       ISNULL(c.cantidad, 0) AS cotizado,
       ISNULL(k.neto, 0)     AS consumido,
       ISNULL(c.cantidad, 0) - ISNULL(k.neto, 0) AS diferencia,
       ISNULL(c.precio_venta, 0) AS venta,
       CAST(ISNULL(k.neto, 0) * a.precio_unitario AS DECIMAL(12,2)) AS costo,
       CAST(ISNULL(c.precio_venta, 0) - ISNULL(k.neto, 0) * a.precio_unitario AS DECIMAL(12,2)) AS margen
FROM cotizado c
FULL JOIN consumo k ON k.id_orden = c.id_orden AND k.id_articulo = c.id_articulo
JOIN dbo.orden_servicio os ON os.id_orden = COALESCE(c.id_orden, k.id_orden)
JOIN dbo.articulo a ON a.id_articulo = COALESCE(c.id_articulo, k.id_articulo)
WHERE a.tipo <> 'Herramienta'
ORDER BY os.numero, a.codigo;
GO

-- ----------------------------------------------------------------------------
-- Q14 (Puris). Demostración de sp_registrar_salida
-- Esperado: 5 kg de R-507 a un trabajo abierto se registran y el stock baja
-- de 38 a 33; 5 válvulas con stock 1 se rechazan con el mensaje de stock
-- insuficiente; una salida a un trabajo terminado se rechaza.
-- ----------------------------------------------------------------------------
PRINT '== Q14. sp_registrar_salida (Puris)';
DECLARE @res TABLE (llamada VARCHAR(60), resultado VARCHAR(12), detalle NVARCHAR(300));
DECLARE @gas INT = (SELECT id_articulo FROM dbo.articulo WHERE codigo = 'GAS-507-01');
DECLARE @valv INT = (SELECT id_articulo FROM dbo.articulo WHERE codigo = 'REP-VET-01');
DECLARE @alm INT = (SELECT id_empleado FROM dbo.empleado WHERE dni = '43698521');
DECLARE @miguel INT = (SELECT id_empleado FROM dbo.empleado WHERE dni = '46325874');
DECLARE @abierto INT = (SELECT id_trabajo FROM dbo.trabajo WHERE estado = 'En espera');
DECLARE @cerrado INT = (SELECT MIN(id_trabajo) FROM dbo.trabajo WHERE estado = 'Terminado');
BEGIN TRANSACTION;
BEGIN TRY
    EXEC dbo.sp_registrar_salida @gas, @abierto, @alm, @miguel, 5, 'Recarga parcial';
    INSERT @res SELECT '5 kg de R-507 al trabajo en espera', 'REGISTRADA', CONCAT('stock R-507 ahora ', stock_actual) FROM dbo.articulo WHERE id_articulo = @gas;
END TRY
BEGIN CATCH
    INSERT @res VALUES ('5 kg de R-507 al trabajo en espera', 'RECHAZADA', ERROR_MESSAGE());
END CATCH;
BEGIN TRY
    EXEC dbo.sp_registrar_salida @valv, @abierto, @alm, @miguel, 5;
    INSERT @res VALUES ('5 válvulas con stock 1', 'REGISTRADA', '');
END TRY
BEGIN CATCH
    INSERT @res VALUES ('5 válvulas con stock 1', 'RECHAZADA', ERROR_MESSAGE());
END CATCH;
BEGIN TRY
    EXEC dbo.sp_registrar_salida @gas, @cerrado, @alm, @miguel, 1;
    INSERT @res VALUES ('Salida a un trabajo terminado', 'REGISTRADA', '');
END TRY
BEGIN CATCH
    INSERT @res VALUES ('Salida a un trabajo terminado', 'RECHAZADA', ERROR_MESSAGE());
END CATCH;
IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
SELECT * FROM @res;
GO

-- ----------------------------------------------------------------------------
-- Q15 (Puris). Uso de fn_kardex_articulo: tarjeta del filtro secador
-- Esperado: 1 (inicial) + 2 (recepción 1) - 3 (salida) + 2 (recepción 2)
-- + 1 (devolución) = saldo final 3, igual a articulo.stock_actual.
-- ----------------------------------------------------------------------------
PRINT '== Q15. fn_kardex_articulo (Puris)';
SELECT k.fecha, k.tipo, k.cantidad, k.efecto, k.saldo, k.observacion
FROM dbo.articulo a
CROSS APPLY dbo.fn_kardex_articulo(a.id_articulo) k
WHERE a.codigo = 'REP-FSD-02'
ORDER BY k.fecha, k.id_movimiento;
GO

-- ----------------------------------------------------------------------------
-- Q16 (Ramos). Calidad: conformidad al primer intento por tipo de prueba
-- Propósito: medir el retrabajo; una prueba que necesita un segundo intento
-- indica que el trabajo no quedó bien a la primera.
-- Esperado: temperatura 0 % al primer intento (2 intentos), presión y
-- caudal 100 %.
-- ----------------------------------------------------------------------------
PRINT '== Q16. Conformidad al primer intento (Ramos)';
SELECT p.tipo_prueba,
       COUNT(*) AS registros,
       COUNT(DISTINCT CONCAT(p.id_trabajo, '|', p.parametro)) AS pruebas,
       SUM(CASE WHEN p.numero_intento = 1 AND p.resultado = 'Conforme' THEN 1 ELSE 0 END) AS conformes_primer_intento,
       CAST(100.0 * SUM(CASE WHEN p.numero_intento = 1 AND p.resultado = 'Conforme' THEN 1 ELSE 0 END)
            / COUNT(DISTINCT CONCAT(p.id_trabajo, '|', p.parametro)) AS DECIMAL(5,1)) AS primer_intento_pct,
       MAX(p.numero_intento) AS max_intentos
FROM dbo.prueba p
GROUP BY p.tipo_prueba
ORDER BY primer_intento_pct;
GO

-- ----------------------------------------------------------------------------
-- Q17 (Ramos). SSOMA: observaciones abiertas por riesgo
-- Propósito: lista de pendientes de seguridad con antigüedad a la fecha de
-- corte y el trabajo que bloquean.
-- Esperado (corte 2026-11-28): 1 abierta en OS-2026-0021, riesgo de caída en
-- la escotilla, 2 días abierta.
-- ----------------------------------------------------------------------------
PRINT '== Q17. Observaciones SSOMA abiertas (Ramos)';
DECLARE @corte DATE = '2026-11-28';
SELECT os.numero, o.momento, o.tipo, o.riesgo, o.accion_requerida,
       DATEDIFF(DAY, o.fecha, @corte) AS dias_abierta,
       t.estado AS estado_trabajo,
       e.nombres + ' ' + e.apellidos AS responsable_ssoma
FROM dbo.observacion_ssoma o
JOIN dbo.orden_servicio os ON os.id_orden = o.id_orden
LEFT JOIN dbo.trabajo t ON t.id_trabajo = o.id_trabajo
JOIN dbo.empleado e ON e.id_empleado = o.id_responsable
WHERE o.estado = 'Abierta'
ORDER BY dias_abierta DESC;
GO

-- ----------------------------------------------------------------------------
-- Q18 (Ramos). Cuentas por cobrar por orden
-- Propósito: lo aprobado, lo pagado y verificado, lo pagado sin verificar y
-- el saldo (fn_saldo_orden) de cada orden.
-- Esperado: OS-2026-0018 saldo 0.00; OS-2026-0021 saldo 1333.40.
-- ----------------------------------------------------------------------------
PRINT '== Q18. Cuentas por cobrar (Ramos)';
SELECT os.numero, cl.razon_social AS cliente, os.estado,
       ISNULL(SUM(CASE WHEN p.verificado = 1 THEN p.monto END), 0) AS pagado_verificado,
       ISNULL(SUM(CASE WHEN p.verificado = 0 THEN p.monto END), 0) AS por_verificar,
       dbo.fn_saldo_orden(os.id_orden) AS saldo
FROM dbo.orden_servicio os
JOIN dbo.embarcacion e ON e.id_embarcacion = os.id_embarcacion
JOIN dbo.cliente cl ON cl.id_cliente = e.id_cliente
LEFT JOIN dbo.pago p ON p.id_orden = os.id_orden
GROUP BY os.id_orden, os.numero, cl.razon_social, os.estado
ORDER BY saldo DESC;
GO

-- ----------------------------------------------------------------------------
-- Q19 (Ramos). Demostración de sp_cerrar_orden
-- Esperado: OS-2026-0021 se rechaza con sus cuatro motivos (trabajo sin
-- terminar, sin informe conforme, SSOMA abierta y saldo 1333.40); OS-2026-0018
-- cierra cuando se revierte a Pagada porque el intento 2 de temperatura pasó;
-- al insertar un intento nuevo No conforme, se rechaza solo por pruebas.
-- ----------------------------------------------------------------------------
PRINT '== Q19. sp_cerrar_orden (Ramos)';
DECLARE @res TABLE (llamada VARCHAR(60), resultado VARCHAR(12), detalle NVARCHAR(400));
DECLARE @os21 INT = (SELECT id_orden FROM dbo.orden_servicio WHERE numero = 'OS-2026-0021');
DECLARE @os18 INT = (SELECT id_orden FROM dbo.orden_servicio WHERE numero = 'OS-2026-0018');
DECLARE @tr18 INT = (
    SELECT TOP 1 p.id_trabajo
    FROM dbo.prueba p
    JOIN dbo.trabajo t ON t.id_trabajo = p.id_trabajo
    WHERE t.id_orden = @os18 AND p.tipo_prueba LIKE 'Prueba de presi%'
);
DECLARE @tec18 INT = (SELECT id_responsable FROM dbo.trabajo WHERE id_trabajo = @tr18);

BEGIN TRANSACTION;
BEGIN TRY
    EXEC dbo.sp_cerrar_orden @os21, '2026-11-28', 60, 'Garantía de 60 días.';
    INSERT @res VALUES ('Cerrar OS-2026-0021', 'CERRADA', '');
END TRY
BEGIN CATCH
    INSERT @res VALUES ('Cerrar OS-2026-0021', 'RECHAZADA', ERROR_MESSAGE());
END CATCH;
IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;

BEGIN TRANSACTION;
UPDATE dbo.orden_servicio
   SET estado = 'Pagada', fecha_cierre = NULL, condiciones_garantia = NULL, fecha_fin_garantia = NULL
 WHERE id_orden = @os18;
BEGIN TRY
    EXEC dbo.sp_cerrar_orden @os18, '2026-11-16', 90, 'Garantía de 90 días sobre repuestos y mano de obra.';
    INSERT @res VALUES ('Cerrar OS-2026-0018 (último intento conforme)', 'CERRADA', 'cierre permitido; el intento 2 conforme prevalece sobre el 1');
END TRY
BEGIN CATCH
    INSERT @res VALUES ('Cerrar OS-2026-0018 (último intento conforme)', 'RECHAZADA', ERROR_MESSAGE());
END CATCH;
IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;

BEGIN TRANSACTION;
UPDATE dbo.orden_servicio
   SET estado = 'Pagada', fecha_cierre = NULL, condiciones_garantia = NULL, fecha_fin_garantia = NULL
 WHERE id_orden = @os18;
INSERT INTO dbo.prueba (id_tenant, id_trabajo, id_empleado, tipo_prueba, parametro, valor_medido, unidad, valor_minimo, valor_maximo, resultado, numero_intento, fecha)
VALUES (1, @tr18, @tec18, 'Prueba de presión', 'Presión de descarga', 12.5, 'bar', 14.0, 18.0, 'No conforme', 2, '2026-11-13');
BEGIN TRY
    EXEC dbo.sp_cerrar_orden @os18, '2026-11-16', 90, 'Garantía de 90 días sobre repuestos y mano de obra.';
    INSERT @res VALUES ('Cerrar OS-2026-0018 (con intento 2 no conforme)', 'CERRADA', '');
END TRY
BEGIN CATCH
    INSERT @res VALUES ('Cerrar OS-2026-0018 (con intento 2 no conforme)', 'RECHAZADA', ERROR_MESSAGE());
END CATCH;
IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;

SELECT * FROM @res;
GO

-- ----------------------------------------------------------------------------
-- Q20 (Ramos). Uso de fn_saldo_orden: saldo antes y después de un pago
-- Esperado: OS-2026-0021 pasa de 1333.40 a 0.00 al registrar y verificar el
-- pago del saldo (dentro de una transacción que se revierte).
-- ----------------------------------------------------------------------------
PRINT '== Q20. fn_saldo_orden (Ramos)';
DECLARE @res TABLE (momento VARCHAR(30), saldo DECIMAL(12,2));
DECLARE @os INT = (SELECT id_orden FROM dbo.orden_servicio WHERE numero = 'OS-2026-0021');
INSERT @res VALUES ('Antes del pago', dbo.fn_saldo_orden(@os));
BEGIN TRANSACTION;
INSERT INTO dbo.pago (id_tenant, id_orden, fecha, monto, moneda, medio_pago, numero_operacion, verificado, fecha_verificacion, tipo_comprobante, numero_comprobante)
VALUES (1, @os, '2026-11-28', dbo.fn_saldo_orden(@os), 'PEN', 'Transferencia', 'OP-DEMO-0001', 1, '2026-11-28', 'Factura', 'F001-DEMO');
INSERT @res VALUES ('Después del pago verificado', dbo.fn_saldo_orden(@os));
ROLLBACK TRANSACTION;
INSERT @res VALUES ('Después del ROLLBACK', dbo.fn_saldo_orden(@os));
SELECT * FROM @res;
GO

-- ----------------------------------------------------------------------------
-- Objetos creados por este script
-- Esperado: 6 procedimientos y 4 funciones.
-- ----------------------------------------------------------------------------
PRINT '== Objetos programables';
SELECT o.type_desc AS tipo, o.name AS objeto
FROM sys.objects o
WHERE o.name IN ('sp_reporte_embudo_comercial', 'sp_registrar_solicitud', 'sp_reporte_carga_tecnicos',
                 'sp_registrar_avance', 'sp_registrar_salida', 'sp_cerrar_orden',
                 'fn_historial_embarcacion', 'fn_porcentaje_avance_orden', 'fn_kardex_articulo', 'fn_saldo_orden')
ORDER BY o.type_desc, o.name;
GO

EXEC sys.sp_set_session_context @key = N'id_tenant', @value = NULL;
GO
