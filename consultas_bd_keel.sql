-- ============================================================================
-- SCRIPT DE CONSULTAS Y PRUEBAS DE INTEGRIDAD: BD_Keel
-- Startup: DALERST | Producto: Keel
-- Requisito previo: create_bd_keel.sql y carga_datos_bd_keel.sql.
-- Cada bloque indica el resultado esperado. Las pruebas negativas se ejecutan
-- dentro de una transacción que siempre se revierte, así que el script puede
-- correrse varias veces sin alterar los datos.
-- ============================================================================
USE BD_Keel;
GO
SET NOCOUNT ON;
EXEC sys.sp_set_session_context @key = N'id_tenant', @value = NULL;
GO

-- ----------------------------------------------------------------------------
-- C0. Identificación del equipo y de la instancia donde se ejecuta el script
-- Esperado: nombre real del equipo y de la instancia (no "localhost").
-- ----------------------------------------------------------------------------
PRINT '== C0. Equipo e instancia';
SELECT CAST(SERVERPROPERTY('MachineName') AS VARCHAR(50))  AS equipo,
       @@SERVERNAME                                        AS servidor_instancia,
       CAST(SERVERPROPERTY('InstanceName') AS VARCHAR(30)) AS instancia,
       HOST_NAME()                                         AS host_cliente,
       SUSER_SNAME()                                       AS usuario,
       DB_NAME()                                           AS base_datos,
       CAST(SERVERPROPERTY('Edition') AS VARCHAR(60))      AS edicion,
       CAST(SERVERPROPERTY('ProductVersion') AS VARCHAR(20)) AS version,
       CONVERT(VARCHAR(19), SYSDATETIME(), 120)            AS fecha_hora_ejecucion;
GO

-- ----------------------------------------------------------------------------
-- C1. Objetos del esquema
-- Esperado: 26 tablas, 72 FK, 66 CHECK, 14 UNIQUE, 28 índices ix_*, 5 triggers
-- y 1 política RLS.
-- ----------------------------------------------------------------------------
PRINT '== C1. Objetos del esquema';
SELECT (SELECT COUNT(*) FROM sys.tables WHERE is_ms_shipped = 0)          AS tablas,
       (SELECT COUNT(*) FROM sys.foreign_keys)                            AS claves_foraneas,
       (SELECT COUNT(*) FROM sys.check_constraints)                       AS restricciones_check,
       (SELECT COUNT(*) FROM sys.key_constraints WHERE type = 'UQ')       AS restricciones_unique,
       (SELECT COUNT(*) FROM sys.indexes i JOIN sys.tables t ON t.object_id = i.object_id
                 WHERE t.is_ms_shipped = 0 AND i.name LIKE 'ix[_]%')              AS indices_no_agrupados,
       (SELECT COUNT(*) FROM sys.triggers WHERE parent_class = 1)         AS triggers,
       (SELECT COUNT(*) FROM sys.security_policies)                       AS politicas_rls;
GO

-- ----------------------------------------------------------------------------
-- C2. Filas cargadas por tabla
-- Esperado: las 26 tablas con al menos una fila.
-- ----------------------------------------------------------------------------
PRINT '== C2. Filas por tabla';
SELECT t.name AS tabla, SUM(p.rows) AS filas
FROM sys.tables t
JOIN sys.partitions p ON p.object_id = t.object_id AND p.index_id IN (0, 1)
WHERE t.is_ms_shipped = 0
GROUP BY t.name
ORDER BY t.name;
GO

-- A partir de aquí se trabaja como el inquilino 1 (RLS activo)
EXEC sys.sp_set_session_context @key = N'id_tenant', @value = 1;
GO

-- ----------------------------------------------------------------------------
-- C3. Expediente de la reparación OS-2026-0018 (de la solicitud al cierre)
-- Esperado: Pesquera Diamante S.A., E/P Polar IV, cotización v2 aprobada,
-- 2 trabajos terminados, orden Cerrada el 2026-11-16.
-- ----------------------------------------------------------------------------
PRINT '== C3. Expediente de la orden';
SELECT os.numero AS orden, cl.razon_social AS cliente, e.nombre AS embarcacion,
       r.nombres + ' ' + r.apellidos AS representante,
       CONVERT(VARCHAR(10), s.fecha_recepcion, 120) AS solicitud,
       c.numero + ' v' + CAST(c.version AS VARCHAR(3)) AS cotizacion_aprobada,
       c.total AS total_cotizacion,
       (SELECT COUNT(*) FROM dbo.trabajo t WHERE t.id_orden = os.id_orden AND t.estado = 'Terminado') AS trabajos_terminados,
       os.estado, os.fecha_apertura, os.fecha_cierre
FROM dbo.orden_servicio os
JOIN dbo.cotizacion c     ON c.id_cotizacion = os.id_cotizacion
JOIN dbo.solicitud s      ON s.id_solicitud = c.id_solicitud
JOIN dbo.cliente cl       ON cl.id_cliente = s.id_cliente
JOIN dbo.representante r  ON r.id_representante = s.id_representante
JOIN dbo.embarcacion e    ON e.id_embarcacion = s.id_embarcacion
WHERE os.numero = 'OS-2026-0018';
GO

-- ----------------------------------------------------------------------------
-- C4. Versiones y adicionales cotizados para la reparación
-- Esperado: v1 Rechazada, v2 Aprobada (5121.20) y adicional Aprobado (649.00);
-- además COT-2026-0052 v1 Aprobada (2666.80) de la segunda reparación.
-- ----------------------------------------------------------------------------
PRINT '== C4. Cotizaciones';
SELECT c.numero, c.version, c.tipo, c.estado, c.subtotal, c.igv, c.total,
       ISNULL(r.nombres + ' ' + r.apellidos, '-') AS aprobada_por, c.fecha_aprobacion
FROM dbo.cotizacion c
LEFT JOIN dbo.representante r ON r.id_representante = c.id_representante_aprueba
ORDER BY c.id_cotizacion;
GO

-- ----------------------------------------------------------------------------
-- C5. Contraste compras vs. kardex (observación de la EP)
-- Esperado: en la compra 1, 2 recepciones; cantidad_recibida = suma de
-- ingresos; diferencia 0; orden 'Recibida'. La compra 2 (OS-2026-0021) sigue
-- 'Solicitada' con 0 recibido y diferencia 0.
-- ----------------------------------------------------------------------------
PRINT '== C5. Recepciones contra movimientos';
SELECT oc.id_compra, oc.estado AS estado_oc, a.codigo, dc.cantidad_pedida, dc.cantidad_recibida,
       ISNULL(k.suma_ingresos, 0) AS suma_ingresos_kardex,
       ISNULL(k.recepciones, 0)   AS recepciones,
       dc.cantidad_recibida - ISNULL(k.suma_ingresos, 0) AS diferencia,
       dc.fecha_recepcion AS ultima_recepcion
FROM dbo.detalle_compra dc
JOIN dbo.orden_compra oc ON oc.id_compra = dc.id_compra
JOIN dbo.articulo a      ON a.id_articulo = dc.id_articulo
OUTER APPLY (SELECT SUM(m.cantidad) AS suma_ingresos, COUNT(*) AS recepciones
             FROM dbo.movimiento_almacen m
             WHERE m.id_detalle_compra = dc.id_detalle_compra AND m.tipo = 'Ingreso') k
ORDER BY dc.id_detalle_compra;
GO

-- ----------------------------------------------------------------------------
-- C6. Kardex: quién entrega y quién recibe cada movimiento (observación de la EP)
-- Esperado: en Salida/Prestamo entrega almacén y recibe un técnico; en
-- Devolucion al revés; en Ingreso entrega el proveedor y recibe almacén.
-- ----------------------------------------------------------------------------
PRINT '== C6. Kardex con entrega y recepcion';
SELECT m.id_movimiento, CONVERT(VARCHAR(16), m.fecha, 120) AS fecha, m.tipo, a.codigo, m.cantidad,
       COALESCE(ee.nombres + ' ' + ee.apellidos, pr.razon_social, '-') AS entrega,
       ISNULL(er.nombres + ' ' + er.apellidos, '-') AS recibe,
       ISNULL(CAST(m.id_trabajo AS VARCHAR(10)), '-') AS trabajo
FROM dbo.movimiento_almacen m
JOIN dbo.articulo a ON a.id_articulo = m.id_articulo
LEFT JOIN dbo.empleado ee ON ee.id_empleado = m.id_empleado_entrega
LEFT JOIN dbo.empleado er ON er.id_empleado = m.id_empleado_recibe
LEFT JOIN dbo.detalle_compra dc ON dc.id_detalle_compra = m.id_detalle_compra
LEFT JOIN dbo.orden_compra oc ON oc.id_compra = dc.id_compra
LEFT JOIN dbo.proveedor pr ON pr.id_proveedor = oc.id_proveedor
ORDER BY m.fecha, m.id_movimiento;
GO

-- ----------------------------------------------------------------------------
-- C7. Stock de cada artículo contra la suma firmada del kardex
-- Esperado: diferencia 0 en todos los artículos.
-- ----------------------------------------------------------------------------
PRINT '== C7. Stock contra kardex';
SELECT a.codigo, a.tipo, a.stock_actual, a.stock_minimo,
       ISNULL(k.saldo, 0) AS saldo_kardex,
       a.stock_actual - ISNULL(k.saldo, 0) AS diferencia,
       CASE WHEN a.stock_actual < a.stock_minimo THEN 'Reponer' ELSE 'OK' END AS alerta
FROM dbo.articulo a
OUTER APPLY (SELECT SUM(CASE WHEN m.tipo IN ('Ingreso', 'Devolucion', 'Ajuste entrada') THEN m.cantidad ELSE -m.cantidad END) AS saldo
             FROM dbo.movimiento_almacen m WHERE m.id_articulo = a.id_articulo) k
ORDER BY a.codigo;
GO

-- ----------------------------------------------------------------------------
-- C8. Consumo neto de materiales por trabajo (salidas - devoluciones)
-- Esperado: trabajo 1 usa 1 válvula y 2 filtros; trabajo 2 usa 22 kg de R-507
-- y 2 galones de aceite; las herramientas prestadas quedan en 0 (devueltas).
-- ----------------------------------------------------------------------------
PRINT '== C8. Consumo neto por trabajo';
SELECT m.id_trabajo, a.codigo, a.tipo,
       SUM(CASE WHEN m.tipo IN ('Salida', 'Prestamo') THEN m.cantidad ELSE 0 END) AS entregado,
       SUM(CASE WHEN m.tipo = 'Devolucion' THEN m.cantidad ELSE 0 END)            AS devuelto,
       SUM(CASE WHEN m.tipo IN ('Salida', 'Prestamo') THEN m.cantidad ELSE -m.cantidad END) AS neto
FROM dbo.movimiento_almacen m
JOIN dbo.articulo a ON a.id_articulo = m.id_articulo
WHERE m.id_trabajo IS NOT NULL
GROUP BY m.id_trabajo, a.codigo, a.tipo
ORDER BY m.id_trabajo, a.codigo;
GO

-- ----------------------------------------------------------------------------
-- C9. Pruebas técnicas por intento
-- Esperado: temperatura No conforme en el intento 1 y Conforme en el intento 2.
-- ----------------------------------------------------------------------------
PRINT '== C9. Pruebas';
SELECT p.id_trabajo, p.tipo_prueba, p.numero_intento, p.valor_medido, p.unidad,
       p.valor_minimo, p.valor_maximo, p.resultado, p.fecha
FROM dbo.prueba p
ORDER BY p.id_trabajo, p.tipo_prueba, p.numero_intento;
GO

-- ----------------------------------------------------------------------------
-- C10. Evidencias y su origen
-- Esperado: 7 evidencias, todas con un origen identificado.
-- ----------------------------------------------------------------------------
PRINT '== C10. Evidencias';
SELECT ev.id_evidencia, ev.tipo,
       CASE WHEN ev.id_inspeccion  IS NOT NULL THEN 'Inspeccion '  + CAST(ev.id_inspeccion  AS VARCHAR(10))
            WHEN ev.id_avance      IS NOT NULL THEN 'Avance '      + CAST(ev.id_avance      AS VARCHAR(10))
            WHEN ev.id_prueba      IS NOT NULL THEN 'Prueba '      + CAST(ev.id_prueba      AS VARCHAR(10))
            ELSE 'Obs. SSOMA ' + CAST(ev.id_observacion AS VARCHAR(10)) END AS origen,
       ev.descripcion
FROM dbo.evidencia ev
ORDER BY ev.id_evidencia;
GO

-- ----------------------------------------------------------------------------
-- C11. Pagos contra lo aprobado y cierre
-- Esperado: OS-2026-0018 aprobado 5770.20 (5121.20 + 649.00), pagado y
-- verificado 5770.20, orden Cerrada. OS-2026-0021 en ejecución con el
-- adelanto (1333.40 de 2666.80) y sin cierre.
-- ----------------------------------------------------------------------------
PRINT '== C11. Pago y cierre';
SELECT os.numero, os.estado,
       (SELECT SUM(c.total) FROM dbo.cotizacion c
         WHERE c.estado = 'Aprobada' AND (c.id_cotizacion = os.id_cotizacion OR c.id_orden = os.id_orden)) AS total_aprobado,
       (SELECT SUM(p.monto) FROM dbo.pago p WHERE p.id_orden = os.id_orden AND p.verificado = 1) AS pagado_verificado,
       (SELECT COUNT(*) FROM dbo.pago p WHERE p.id_orden = os.id_orden) AS pagos,
       it.estado_conformidad AS conformidad_informe, os.fecha_cierre
FROM dbo.orden_servicio os
LEFT JOIN dbo.informe_tecnico it ON it.id_orden = os.id_orden;
GO

-- ----------------------------------------------------------------------------
-- C12. Aislamiento entre inquilinos (RLS)
-- Esperado: el inquilino 1 ve 2 clientes y 2 órdenes; el inquilino 2 ve 1
-- cliente y 1 orden, aunque ambos
-- registran a "Pesquera Diamante S.A." con el mismo RUC.
-- ----------------------------------------------------------------------------
PRINT '== C12. RLS';
DECLARE @r TABLE (inquilino INT, clientes INT, ordenes INT, articulos INT);
EXEC sys.sp_set_session_context @key = N'id_tenant', @value = 1;
INSERT @r SELECT 1, (SELECT COUNT(*) FROM dbo.cliente), (SELECT COUNT(*) FROM dbo.orden_servicio), (SELECT COUNT(*) FROM dbo.articulo);
EXEC sys.sp_set_session_context @key = N'id_tenant', @value = 2;
INSERT @r SELECT 2, (SELECT COUNT(*) FROM dbo.cliente), (SELECT COUNT(*) FROM dbo.orden_servicio), (SELECT COUNT(*) FROM dbo.articulo);
SELECT * FROM @r;
GO

-- ============================================================================
-- PRUEBAS NEGATIVAS: el motor debe RECHAZAR cada operación.
-- (P1 a P3 son controles positivos: deben ser ACEPTADAS.)
-- ============================================================================
PRINT '== N. Pruebas de integridad';
EXEC sys.sp_set_session_context @key = N'id_tenant', @value = 1;
IF OBJECT_ID('tempdb..#prueba') IS NOT NULL DROP TABLE #prueba;
CREATE TABLE #prueba (codigo VARCHAR(4), caso VARCHAR(90), esperado VARCHAR(10), obtenido VARCHAR(10), error INT, mensaje NVARCHAR(400));
GO

-- Procedimiento temporal que ejecuta un caso dentro de una transacción que
-- siempre se revierte y registra si el motor lo aceptó o lo rechazó
IF OBJECT_ID('tempdb..#registrar') IS NOT NULL DROP PROCEDURE #registrar;
GO
CREATE PROCEDURE #registrar @codigo VARCHAR(4), @caso VARCHAR(90), @esperado VARCHAR(10), @sql NVARCHAR(MAX)
AS
BEGIN
    SET NOCOUNT ON;
    BEGIN TRY
        BEGIN TRANSACTION;
        EXEC sys.sp_executesql @sql;
        IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;   -- nunca se conserva lo insertado
        INSERT #prueba VALUES (@codigo, @caso, @esperado, 'ACEPTADA', NULL, NULL);
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
        INSERT #prueba VALUES (@codigo, @caso, @esperado, 'RECHAZADA', ERROR_NUMBER(), LEFT(ERROR_MESSAGE(), 400));
    END CATCH
END;
GO

-- Ids reales tomados por código o RUC, no fijados a mano
DECLARE @cli_diamante INT = (SELECT id_cliente FROM dbo.cliente WHERE ruc = '20159473148');
DECLARE @cli_bahia    INT = (SELECT id_cliente FROM dbo.cliente WHERE ruc = '20548812307');
DECLARE @rep_bahia    INT = (SELECT id_representante FROM dbo.representante WHERE id_cliente = @cli_bahia);
DECLARE @rep_diamante INT = (SELECT id_representante FROM dbo.representante WHERE id_cliente = @cli_diamante);
DECLARE @emb_polar    INT = (SELECT id_embarcacion FROM dbo.embarcacion WHERE matricula = 'CO-21458-PM');
DECLARE @emb_lucho    INT = (SELECT id_embarcacion FROM dbo.embarcacion WHERE matricula = 'CE-18820-PM');
DECLARE @alm INT = (SELECT id_empleado FROM dbo.empleado WHERE dni = '43698521');
DECLARE @tec INT = (SELECT id_empleado FROM dbo.empleado WHERE dni = '47852369');
DECLARE @valv INT = (SELECT id_articulo FROM dbo.articulo WHERE codigo = 'REP-VET-01');
DECLARE @filt INT = (SELECT id_articulo FROM dbo.articulo WHERE codigo = 'REP-FSD-02');
DECLARE @mano INT = (SELECT id_articulo FROM dbo.articulo WHERE codigo = 'HER-MAN-01');
DECLARE @dc_valv INT = (SELECT MIN(id_detalle_compra) FROM dbo.detalle_compra WHERE id_articulo = @valv);
DECLARE @dc_filt INT = (SELECT id_detalle_compra FROM dbo.detalle_compra WHERE id_articulo = @filt);
DECLARE @trab INT = (SELECT MIN(id_trabajo) FROM dbo.trabajo);
DECLARE @prueba INT = (SELECT MIN(id_prueba) FROM dbo.prueba);
DECLARE @s NVARCHAR(MAX);

-- N1. Caso de la EP: solicitud con el representante de OTRO cliente
SET @s = N'INSERT dbo.solicitud (id_tenant,id_cliente,id_representante,id_embarcacion,canal,problema_reportado,urgencia)
           VALUES (1,' + CAST(@cli_diamante AS NVARCHAR) + N',' + CAST(@rep_bahia AS NVARCHAR) + N',' + CAST(@emb_polar AS NVARCHAR) + N',''Correo'',''Prueba'',''Media'')';
EXEC #registrar 'N1', 'Solicitud con representante de otro cliente (caso de la EP)', 'RECHAZADA', @s;

-- N2. Solicitud con la embarcación de OTRO cliente
SET @s = N'INSERT dbo.solicitud (id_tenant,id_cliente,id_representante,id_embarcacion,canal,problema_reportado,urgencia)
           VALUES (1,' + CAST(@cli_diamante AS NVARCHAR) + N',' + CAST(@rep_diamante AS NVARCHAR) + N',' + CAST(@emb_lucho AS NVARCHAR) + N',''Correo'',''Prueba'',''Media'')';
EXEC #registrar 'N2', 'Solicitud con embarcación de otro cliente', 'RECHAZADA', @s;

-- P1. Control positivo: solicitud coherente del segundo cliente
SET @s = N'INSERT dbo.solicitud (id_tenant,id_cliente,id_representante,id_embarcacion,canal,problema_reportado,urgencia)
           VALUES (1,' + CAST(@cli_bahia AS NVARCHAR) + N',' + CAST(@rep_bahia AS NVARCHAR) + N',' + CAST(@emb_lucho AS NVARCHAR) + N',''Correo'',''Prueba'',''Media'')';
EXEC #registrar 'P1', 'Solicitud coherente (cliente, representante y embarcación del mismo cliente)', 'ACEPTADA', @s;

-- N3. Caso de la EP: evidencia con los cuatro vínculos en NULL
SET @s = N'INSERT dbo.evidencia (id_tenant,id_inspeccion,id_avance,id_prueba,id_observacion,tipo,archivo_url,descripcion)
           VALUES (1,NULL,NULL,NULL,NULL,''Fotografia'',''https://files.keel.pe/huerfana.jpg'',''Sin origen'')';
EXEC #registrar 'N3', 'Evidencia sin inspección, avance, prueba ni observación (caso de la EP)', 'RECHAZADA', @s;

-- P2. Control positivo: evidencia ligada a una prueba
SET @s = N'INSERT dbo.evidencia (id_tenant,id_prueba,tipo,archivo_url,descripcion)
           VALUES (1,' + CAST(@prueba AS NVARCHAR) + N',''Medicion'',''https://files.keel.pe/ok.csv'',''Con origen'')';
EXEC #registrar 'P2', 'Evidencia ligada a una prueba', 'ACEPTADA', @s;

-- P3. Historial de las cotizaciones y actualización de varias filas
SET @s = N'
    IF (SELECT COUNT(*) FROM dbo.cotizacion_historial) <> 8 OR EXISTS (
        SELECT numero, version, estado_anterior, estado_nuevo
        FROM (VALUES
            (''COT-2026-0041'', 1, NULL,        ''Enviada''),
            (''COT-2026-0041'', 1, ''Enviada'', ''Rechazada''),
            (''COT-2026-0041'', 2, NULL,        ''Enviada''),
            (''COT-2026-0041'', 2, ''Enviada'', ''Aprobada''),
            (''ADI-2026-0007'', 1, NULL,        ''Enviada''),
            (''ADI-2026-0007'', 1, ''Enviada'', ''Aprobada''),
            (''COT-2026-0052'', 1, NULL,        ''Enviada''),
            (''COT-2026-0052'', 1, ''Enviada'', ''Aprobada'')
        ) esperado(numero, version, estado_anterior, estado_nuevo)
        EXCEPT
        SELECT c.numero, c.version, h.estado_anterior, h.estado_nuevo
        FROM dbo.cotizacion_historial h
        JOIN dbo.cotizacion c
          ON c.id_tenant = h.id_tenant AND c.id_cotizacion = h.id_cotizacion
    )
        THROW 50401, N''El historial no coincide con las transiciones de la carga.'', 1;

    UPDATE dbo.cotizacion
    SET estado = ''Archivada''
    WHERE numero = ''COT-2026-0041'';

    IF (SELECT COUNT(*) FROM dbo.cotizacion_historial WHERE estado_nuevo = ''Archivada'') <> 2
        THROW 50402, N''No se registró un evento por cada cotización actualizada.'', 1;

    UPDATE dbo.cotizacion
    SET condiciones = condiciones + '' Prueba de historial.''
    WHERE numero = ''COT-2026-0041'';

    IF (SELECT COUNT(*) FROM dbo.cotizacion_historial) <> 10
        THROW 50403, N''Se registraron eventos sin un cambio de estado.'', 1;';
EXEC #registrar 'P3', 'Historial inicial, cambios en varias filas y edición sin cambio de estado', 'ACEPTADA', @s;

-- N4. Salida donde entrega y recibe la misma persona
SET @s = N'INSERT dbo.movimiento_almacen (id_tenant,id_articulo,id_trabajo,id_empleado_entrega,id_empleado_recibe,tipo,cantidad)
           VALUES (1,' + CAST(@filt AS NVARCHAR) + N',' + CAST(@trab AS NVARCHAR) + N',' + CAST(@alm AS NVARCHAR) + N',' + CAST(@alm AS NVARCHAR) + N',''Salida'',1)';
EXEC #registrar 'N4', 'Salida con la misma persona entregando y recibiendo', 'RECHAZADA', @s;

-- N5. Salida sin indicar quién recibe
SET @s = N'INSERT dbo.movimiento_almacen (id_tenant,id_articulo,id_trabajo,id_empleado_entrega,tipo,cantidad)
           VALUES (1,' + CAST(@filt AS NVARCHAR) + N',' + CAST(@trab AS NVARCHAR) + N',' + CAST(@alm AS NVARCHAR) + N',''Salida'',1)';
EXEC #registrar 'N5', 'Salida sin persona que recibe', 'RECHAZADA', @s;

-- N6. Tercera recepción que supera lo pedido (2 de 2 válvulas ya recibidas)
SET @s = N'INSERT dbo.movimiento_almacen (id_tenant,id_articulo,id_empleado_recibe,id_detalle_compra,tipo,cantidad)
           VALUES (1,' + CAST(@valv AS NVARCHAR) + N',' + CAST(@alm AS NVARCHAR) + N',' + CAST(@dc_valv AS NVARCHAR) + N',''Ingreso'',1)';
EXEC #registrar 'N6', 'Ingreso que haría la cantidad recibida mayor que la pedida', 'RECHAZADA', @s;

-- N7. Edición manual de cantidad_recibida sin movimientos que la respalden
SET @s = N'UPDATE dbo.detalle_compra SET cantidad_recibida = 3 WHERE id_detalle_compra = ' + CAST(@dc_filt AS NVARCHAR);
EXEC #registrar 'N7', 'Cambiar a mano la cantidad recibida (4 en kardex, se intenta 3)', 'RECHAZADA', @s;

-- N8. Ingreso de un artículo distinto al de la línea de compra
SET @s = N'INSERT dbo.movimiento_almacen (id_tenant,id_articulo,id_empleado_recibe,id_detalle_compra,tipo,cantidad)
           VALUES (1,' + CAST(@mano AS NVARCHAR) + N',' + CAST(@alm AS NVARCHAR) + N',' + CAST(@dc_filt AS NVARCHAR) + N',''Ingreso'',1)';
EXEC #registrar 'N8', 'Ingreso de un artículo que no es el de la línea de compra', 'RECHAZADA', @s;

-- N9. Salida mayor que el stock disponible (stock de válvulas = 1)
SET @s = N'INSERT dbo.movimiento_almacen (id_tenant,id_articulo,id_trabajo,id_empleado_entrega,id_empleado_recibe,tipo,cantidad)
           VALUES (1,' + CAST(@valv AS NVARCHAR) + N',' + CAST(@trab AS NVARCHAR) + N',' + CAST(@alm AS NVARCHAR) + N',' + CAST(@tec AS NVARCHAR) + N',''Salida'',5)';
EXEC #registrar 'N9', 'Salida de 5 válvulas con stock de 1', 'RECHAZADA', @s;

-- N10. Préstamo de herramienta sin fecha prevista de devolución
SET @s = N'INSERT dbo.movimiento_almacen (id_tenant,id_articulo,id_trabajo,id_empleado_entrega,id_empleado_recibe,tipo,cantidad)
           VALUES (1,' + CAST(@mano AS NVARCHAR) + N',' + CAST(@trab AS NVARCHAR) + N',' + CAST(@alm AS NVARCHAR) + N',' + CAST(@tec AS NVARCHAR) + N',''Prestamo'',1)';
EXEC #registrar 'N10', 'Préstamo sin fecha prevista de devolución', 'RECHAZADA', @s;

-- N14 (RN31). Prueba con valor fuera de rango marcada como Conforme
SET @s = N'INSERT dbo.prueba (id_tenant,id_trabajo,id_empleado,tipo_prueba,parametro,valor_medido,unidad,valor_minimo,valor_maximo,resultado,numero_intento,fecha)
           VALUES (1,' + CAST(@trab AS NVARCHAR) + N',' + CAST(@tec AS NVARCHAR) + N',''Prueba de temperatura'',''Temperatura de bodega'',1.5,''°C'',-2.0,-0.5,''Conforme'',1,''2026-11-12'')';
EXEC #registrar 'N14', 'Prueba con valor fuera de rango marcada como Conforme', 'RECHAZADA', @s;

-- N15–N16 (RN14): una orden de servicio solo se abre desde una cotización aprobada.
DECLARE @cot_rechazada INT = (SELECT id_cotizacion FROM dbo.cotizacion
                              WHERE numero = 'COT-2026-0041' AND version = 1 AND estado = 'Rechazada');
DECLARE @jefe INT = (SELECT TOP (1) id_empleado FROM dbo.empleado WHERE rol = 'Jefe Tecnico' ORDER BY id_empleado);
SET @s = N'INSERT dbo.orden_servicio (id_tenant,id_cotizacion,id_embarcacion,id_jefe_tecnico,numero,fecha_apertura)
           VALUES (1,' + CAST(@cot_rechazada AS NVARCHAR) + N',' + CAST(@emb_polar AS NVARCHAR) + N',' + CAST(@jefe AS NVARCHAR) + N',''OS-2026-9999'',''2026-11-07'')';
EXEC #registrar 'N15', 'Abrir una orden desde una cotización rechazada', 'RECHAZADA', @s;

SET @s = N'UPDATE dbo.orden_servicio SET id_cotizacion = ' + CAST(@cot_rechazada AS NVARCHAR) + N'
           WHERE numero = ''OS-2026-0018'';
           IF @@ROWCOUNT <> 1 THROW 50610, N''Falta la orden de prueba.'', 1;';
EXEC #registrar 'N16', 'Cambiar la cotización de una orden por una rechazada', 'RECHAZADA', @s;

-- N17–N19 (RN13): rechazar una aprobación incompleta y que se borre un dato obligatorio.
SET @s = N'UPDATE dbo.cotizacion
           SET estado = ''Aprobada'', fecha_aprobacion = NULL, id_representante_aprueba = NULL
           WHERE numero = ''COT-2026-0041'' AND version = 1;
           IF @@ROWCOUNT <> 1 THROW 50610, N''Falta la cotización de prueba.'', 1;';
EXEC #registrar 'N17', 'Aprobar cotización sin fecha ni representante', 'RECHAZADA', @s;

SET @s = N'UPDATE dbo.cotizacion SET fecha_aprobacion = NULL
           WHERE numero = ''COT-2026-0041'' AND version = 2 AND estado = ''Aprobada'';
           IF @@ROWCOUNT <> 1 THROW 50610, N''Falta la cotización de prueba.'', 1;';
EXEC #registrar 'N18', 'Eliminar la fecha de una cotización aprobada', 'RECHAZADA', @s;

SET @s = N'UPDATE dbo.cotizacion SET id_representante_aprueba = NULL
           WHERE numero = ''COT-2026-0041'' AND version = 2 AND estado = ''Aprobada'';
           IF @@ROWCOUNT <> 1 THROW 50610, N''Falta la cotización de prueba.'', 1;';
EXEC #registrar 'N19', 'Eliminar el representante de una cotización aprobada', 'RECHAZADA', @s;


GO

-- Pruebas como inquilino 2
EXEC sys.sp_set_session_context @key = N'id_tenant', @value = 2;
DECLARE @s NVARCHAR(MAX);

-- N11. Cerrar una orden sin pagos verificados
SET @s = N'UPDATE dbo.orden_servicio SET estado = ''Cerrada'', fecha_cierre = ''2026-11-22'' WHERE numero = ''OS-2026-0018''';
EXEC #registrar 'N11', 'Cerrar una orden sin pagos verificados', 'RECHAZADA', @s;

-- N12. Registrar en el inquilino 2 una solicitud con el cliente 1 (de otro inquilino)
SET @s = N'INSERT dbo.solicitud (id_tenant,id_cliente,id_representante,id_embarcacion,canal,problema_reportado,urgencia)
           VALUES (2,1,1,1,''Correo'',''Prueba'',''Media'')';
EXEC #registrar 'N12', 'Solicitud del inquilino 2 con cliente, representante y nave del inquilino 1', 'RECHAZADA', @s;

-- N13. Insertar una fila a nombre de otro inquilino (predicado BLOCK de RLS)
SET @s = N'INSERT dbo.empleado (id_tenant,nombres,apellidos,dni,rol,telefono) VALUES (1,''Intruso'',''Prueba'',''12345678'',''Tecnico'',''900000000'')';
EXEC #registrar 'N13', 'Sesión del inquilino 2 insertando un empleado del inquilino 1', 'RECHAZADA', @s;
GO

EXEC sys.sp_set_session_context @key = N'id_tenant', @value = NULL;
-- Mensajes completos devueltos por el motor
SELECT codigo, mensaje FROM #prueba WHERE mensaje IS NOT NULL
ORDER BY LEN(codigo), codigo;

-- Resumen: la regla que actuó es la restricción citada en el error, o el
-- trigger / predicado RLS cuando el error no es 547.
SELECT codigo, LEFT(caso, 80) AS caso, esperado, obtenido,
       CASE WHEN esperado <> obtenido THEN 'FALLA'
            WHEN codigo = 'N14'
                 AND (error <> 547 OR mensaje NOT LIKE '%chk_prueba_resultado_rango%') THEN 'FALLA'
            WHEN codigo IN ('N15', 'N16')
                 AND (error <> 50000 OR mensaje NOT LIKE '%cotizacion no esta aprobada%') THEN 'FALLA'
            WHEN codigo IN ('N17', 'N18', 'N19')
                 AND (error <> 547 OR mensaje NOT LIKE '%chk_cotizacion_aprobacion%') THEN 'FALLA'
            ELSE 'OK' END AS verificacion,
       error,
       CASE WHEN error = 547 THEN SUBSTRING(mensaje, CHARINDEX('"', mensaje) + 1,
                                            CHARINDEX('"', mensaje, CHARINDEX('"', mensaje) + 1) - CHARINDEX('"', mensaje) - 1)
            WHEN error = 50000 THEN 'trigger (RAISERROR)'
            WHEN error = 33504 THEN 'RLS: predicado BLOCK'
            ELSE '-' END AS regla_que_actuo
FROM #prueba ORDER BY CASE LEFT(codigo, 1) WHEN 'N' THEN 1 ELSE 0 END, LEN(codigo), codigo;
GO
