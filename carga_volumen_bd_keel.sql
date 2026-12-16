-- ============================================================================
-- PRUEBA DE VOLUMEN (V1, carga masiva): BD_Keel
-- Startup: DALERST | Producto: Keel
-- Requisito previo: create_bd_keel.sql y carga_datos_bd_keel.sql.
-- Cada nivel parte de una carga base limpia. Seleccionar el nivel en la misma
-- conexión antes de ejecutar el archivo:
-- EXEC sys.sp_set_session_context @key = N'keel_nivel_volumen', @value = '100';
-- Valores: '100', '1000' o 'estres' (predeterminado, 333.000 filas).
--
-- Contrato con carga_volumen_bd_keel_nosql.js:
-- * Escalas sobre 333.000: 13.700 / 333.000, 137.000 / 333.000 y 1.
--   Se redondea cada entidad y se conservan 10 jefes y al menos un técnico.
-- * Los ids de la fila n son 100000 + n. El inquilino es 3 y el historial
--   usa su propio IDENTITY. Hay una inspección por solicitud, dos líneas por
--   cotización, una orden por cotización y un informe por orden.
-- * V2: las primeras 30 solicitudes pertenecen a la nave 100001. Las demás
--   se distribuyen entre las otras naves. V3: los primeros tres trabajos
--   pertenecen a la orden 100001. Los demás se reparten entre las otras
--   órdenes. Cada trabajo tiene dos avances, de 50 % y 100 %.
-- * Las fechas de las primeras 30 solicitudes se separan 20 días para que
--   V2 conserve exactamente los mismos registros y orden en los tres niveles.
-- * Se mantienen todas las FK, CHECK, triggers y RLS en una sola transacción.
--   El volumen agrega solo datos del inquilino 3.
-- ============================================================================
USE BD_Keel;
GO
SET NOCOUNT ON;
SET XACT_ABORT ON;
GO

IF NOT EXISTS (SELECT 1 FROM dbo.tenant WHERE id_tenant IN (1, 2) HAVING COUNT(*) = 2)
    THROW 50601, 'Ejecute primero create_bd_keel.sql y carga_datos_bd_keel.sql.', 1;

IF EXISTS (SELECT 1 FROM dbo.tenant WHERE id_tenant = 3)
    THROW 50602, 'El inquilino 3 ya existe. Use una base de prueba con solo la carga base.', 1;

DECLARE @nivel NVARCHAR(20) = COALESCE(CONVERT(NVARCHAR(20), SESSION_CONTEXT(N'keel_nivel_volumen')), N'estres');
DECLARE @escala DECIMAL(12,9) = CASE @nivel
    WHEN N'100' THEN 13700.0 / 333000
    WHEN N'1000' THEN 137000.0 / 333000
    WHEN N'estres' THEN 1
END;
IF @escala IS NULL
    THROW 50603, 'Nivel de volumen invalido: use 100, 1000 o estres.', 1;

DECLARE @clientes INT = ROUND(300 * @escala, 0),
        @representantes INT = ROUND(600 * @escala, 0),
        @embarcaciones INT = ROUND(1000 * @escala, 0),
        @empleados INT = GREATEST(11, ROUND(100 * @escala, 0)),
        @solicitudes INT = ROUND(30000 * @escala, 0),
        @ordenes INT = ROUND(20000 * @escala, 0),
        @trabajos INT = ROUND(50000 * @escala, 0);
DECLARE @B INT = 100000;
PRINT CONCAT('== Nivel de volumen: ', @nivel);

DECLARE @inicio DATETIME2(7) = SYSDATETIME(), @t DATETIME2(7);
DECLARE @tiempos TABLE (orden INT IDENTITY(1,1), bloque VARCHAR(40), filas INT, ms INT);

BEGIN TRANSACTION;

-- 0. Inquilino 3 (tabla raíz, sin RLS)
SET IDENTITY_INSERT dbo.tenant ON;
INSERT dbo.tenant (id_tenant, razon_social, nombre_comercial, ruc, codigo_subdominio, plan_suscripcion, correo_contacto, telefono, fecha_registro)
VALUES (3, 'Astillero Volumen S.A.C.', 'Astillero Volumen', '20600000033', 'volumen', 'Empresarial', 'operaciones@volumen.pe', '01-4000000', '2025-01-01');
SET IDENTITY_INSERT dbo.tenant OFF;

EXEC sys.sp_set_session_context @key = N'id_tenant', @value = 3;

-- 1. Clientes, representantes, embarcaciones, empleados y equipos
SET @t = SYSDATETIME();
SET IDENTITY_INSERT dbo.cliente ON;
INSERT dbo.cliente (id_cliente, id_tenant, razon_social, ruc, direccion, telefono, correo)
SELECT @B + g.value, 3,
       CONCAT('Pesquera Volumen ', RIGHT(CONCAT('000', g.value), 3), ' S.A.C.'),
       CONCAT('207', RIGHT(CONCAT('00000000', g.value), 8)),
       CONCAT('Muelle ', g.value, ', Callao'),
       CONCAT('01-', 4000000 + g.value),
       CONCAT('cliente', g.value, '@volumen.pe')
FROM GENERATE_SERIES(1, @clientes) AS g;
INSERT @tiempos VALUES ('cliente', @@ROWCOUNT, DATEDIFF(MILLISECOND, @t, SYSDATETIME()));
SET IDENTITY_INSERT dbo.cliente OFF;

SET @t = SYSDATETIME();
SET IDENTITY_INSERT dbo.representante ON;
INSERT dbo.representante (id_representante, id_tenant, id_cliente, nombres, apellidos, cargo, telefono, correo, fecha_inicio)
SELECT @B + g.value, 3, @B + ((g.value - 1) % @clientes) + 1,
       'Representante', CONCAT('Volumen ', RIGHT(CONCAT('000', g.value), 3)),
       'Jefe de Flota', CONCAT('9', 10000000 + g.value), CONCAT('rep', g.value, '@volumen.pe'), '2025-01-01'
FROM GENERATE_SERIES(1, @representantes) AS g;
INSERT @tiempos VALUES ('representante', @@ROWCOUNT, DATEDIFF(MILLISECOND, @t, SYSDATETIME()));
SET IDENTITY_INSERT dbo.representante OFF;

SET @t = SYSDATETIME();
SET IDENTITY_INSERT dbo.embarcacion ON;
INSERT dbo.embarcacion (id_embarcacion, id_tenant, id_cliente, nombre, matricula, tipo, puerto_base)
SELECT @B + g.value, 3, @B + ((g.value - 1) % @clientes) + 1,
       CONCAT('E/P Volumen ', RIGHT(CONCAT('0000', g.value), 4)),
       CONCAT('VO-', RIGHT(CONCAT('00000', g.value), 5), '-PM'),
       'Pesquera de cerco',
       CHOOSE(((g.value - 1) % 3) + 1, 'Callao', 'Chimbote', 'Paita')
FROM GENERATE_SERIES(1, @embarcaciones) AS g;
INSERT @tiempos VALUES ('embarcacion', @@ROWCOUNT, DATEDIFF(MILLISECOND, @t, SYSDATETIME()));
SET IDENTITY_INSERT dbo.embarcacion OFF;

SET @t = SYSDATETIME();
SET IDENTITY_INSERT dbo.empleado ON;
INSERT dbo.empleado (id_empleado, id_tenant, nombres, apellidos, dni, rol, especialidad, telefono)
SELECT @B + g.value, 3,
       IIF(g.value <= 10, 'Jefe', 'Tecnico'), CONCAT('Volumen ', RIGHT(CONCAT('000', g.value), 3)),
       CONCAT('7', RIGHT(CONCAT('0000000', g.value), 7)),
       IIF(g.value <= 10, 'Jefe Tecnico', 'Tecnico'), 'Refrigeracion', CONCAT('9', 20000000 + g.value)
FROM GENERATE_SERIES(1, @empleados) AS g;
INSERT @tiempos VALUES ('empleado', @@ROWCOUNT, DATEDIFF(MILLISECOND, @t, SYSDATETIME()));
SET IDENTITY_INSERT dbo.empleado OFF;

SET @t = SYSDATETIME();
SET IDENTITY_INSERT dbo.equipo ON;
INSERT dbo.equipo (id_equipo, id_tenant, id_embarcacion, tipo_equipo, marca, modelo, numero_serie, ubicacion_a_bordo, refrigerante)
SELECT @B + g.value, 3, @B + g.value, 'Sistema RSW', 'Bitzer',
       CONCAT('RSW-', RIGHT(CONCAT('0000', g.value), 4)), CONCAT('SN-V-', RIGHT(CONCAT('00000', g.value), 5)),
       'Sala de maquinas', 'R-404A'
FROM GENERATE_SERIES(1, @embarcaciones) AS g;
INSERT @tiempos VALUES ('equipo', @@ROWCOUNT, DATEDIFF(MILLISECOND, @t, SYSDATETIME()));
SET IDENTITY_INSERT dbo.equipo OFF;

-- 2. Solicitudes e inspecciones (una inspección por solicitud)
SET @t = SYSDATETIME();
SET IDENTITY_INSERT dbo.solicitud ON;
INSERT dbo.solicitud (id_solicitud, id_tenant, id_cliente, id_representante, id_embarcacion, fecha_recepcion, canal, problema_reportado, urgencia, estado)
SELECT @B + g.value, 3, @B + c.c, @B + c.c, @B + e.nave,
       DATEADD(MINUTE, ((g.value - 1) % 50) * 10, DATEADD(DAY, d.dias, CAST('2025-01-01T08:00:00' AS DATETIME2(0)))),
       CHOOSE(((g.value - 1) % 5) + 1, 'Correo', 'Telefono', 'Presencial', 'WhatsApp', 'Plataforma Web'),
       CONCAT('Falla de refrigeracion reportada en la solicitud ', @B + g.value),
       CHOOSE(((g.value - 1) % 4) + 1, 'Baja', 'Media', 'Alta', 'Critica'),
       IIF(g.value <= @ordenes, 'Aprobada', 'Inspeccionada')
FROM GENERATE_SERIES(1, @solicitudes) AS g
CROSS APPLY (VALUES (CASE WHEN g.value <= 30 THEN 1 ELSE (g.value - 31) % (@embarcaciones - 1) + 2 END)) AS e(nave)
CROSS APPLY (VALUES ((e.nave - 1) % @clientes + 1)) AS c(c)
CROSS APPLY (VALUES (CASE WHEN g.value <= 30 THEN (g.value - 1) * 20 ELSE (g.value - 1) / 50 END)) AS d(dias);
INSERT @tiempos VALUES ('solicitud', @@ROWCOUNT, DATEDIFF(MILLISECOND, @t, SYSDATETIME()));
SET IDENTITY_INSERT dbo.solicitud OFF;

SET @t = SYSDATETIME();
SET IDENTITY_INSERT dbo.inspeccion ON;
INSERT dbo.inspeccion (id_inspeccion, id_tenant, id_solicitud, id_empleado, fecha, observaciones, mediciones, alcance_inicial, costo)
SELECT @B + g.value, 3, @B + g.value, @B + 11 + (g.value - 1) % (@empleados - 10),
       DATEADD(DAY, d.dias + 1, CAST('2025-01-01' AS DATE)),
       CONCAT('Inspeccion del sistema RSW por la solicitud ', @B + g.value),
       'Temperatura de bodega: 2 C; presion de succion: 3.1 bar',
       'Revision y reparacion del sistema de refrigeracion', 150.00
FROM GENERATE_SERIES(1, @solicitudes) AS g
CROSS APPLY (VALUES (CASE WHEN g.value <= 30 THEN (g.value - 1) * 20 ELSE (g.value - 1) / 50 END)) AS d(dias);
INSERT @tiempos VALUES ('inspeccion', @@ROWCOUNT, DATEDIFF(MILLISECOND, @t, SYSDATETIME()));
SET IDENTITY_INSERT dbo.inspeccion OFF;

-- 3. Cotizaciones aprobadas (el trigger escribe el historial) y su detalle
SET @t = SYSDATETIME();
SET IDENTITY_INSERT dbo.cotizacion ON;
INSERT dbo.cotizacion (id_cotizacion, id_tenant, id_solicitud, numero, version, tipo, fecha_emision, moneda, subtotal, igv, total, plazo_dias, fecha_vigencia, condiciones, estado, id_representante_aprueba, fecha_aprobacion)
SELECT @B + g.value, 3, @B + g.value,
       CONCAT('COT-V-', RIGHT(CONCAT('00000', g.value), 5)), 1, 'Principal',
       DATEADD(DAY, d.dias + 2, CAST('2025-01-01' AS DATE)), 'PEN',
       m.sub, ROUND(m.sub * 0.18, 2), m.sub + ROUND(m.sub * 0.18, 2), 5,
       DATEADD(DAY, d.dias + 17, CAST('2025-01-01' AS DATE)),
       'Pago a 15 dias.', 'Aprobada', s.id_representante,
       DATEADD(DAY, d.dias + 3, CAST('2025-01-01' AS DATE))
FROM GENERATE_SERIES(1, @ordenes) AS g
JOIN dbo.solicitud s ON s.id_tenant = 3 AND s.id_solicitud = @B + g.value
CROSS APPLY (VALUES (CASE WHEN g.value <= 30 THEN (g.value - 1) * 20 ELSE (g.value - 1) / 50 END)) AS d(dias)
CROSS APPLY (SELECT CAST(1000 + ((g.value - 1) % 50) * 10 + 170 AS DECIMAL(12,2)) AS sub) AS m;
INSERT @tiempos VALUES ('cotizacion + historial (trigger)', @@ROWCOUNT, DATEDIFF(MILLISECOND, @t, SYSDATETIME()));
SET IDENTITY_INSERT dbo.cotizacion OFF;

SET @t = SYSDATETIME();
SET IDENTITY_INSERT dbo.detalle_cotizacion ON;
INSERT dbo.detalle_cotizacion (id_detalle, id_tenant, id_cotizacion, id_articulo, concepto, descripcion, cantidad, unidad, precio_unitario, subtotal)
SELECT @B + g.value, 3, @B + (g.value + 1) / 2, NULL,
       IIF(g.value % 2 = 1, 'Mano de obra', 'Material'),
       IIF(g.value % 2 = 1, 'Reparacion del sistema de refrigeracion', 'Filtro secador'),
       IIF(g.value % 2 = 1, 1, 2),
       IIF(g.value % 2 = 1, 'servicio', 'unidad'),
       IIF(g.value % 2 = 1, CAST(1000 + (((g.value + 1) / 2 - 1) % 50) * 10 AS DECIMAL(10,2)), 85.00),
       IIF(g.value % 2 = 1, CAST(1000 + (((g.value + 1) / 2 - 1) % 50) * 10 AS DECIMAL(12,2)), 170.00)
FROM GENERATE_SERIES(1, 2 * @ordenes) AS g;
INSERT @tiempos VALUES ('detalle_cotizacion', @@ROWCOUNT, DATEDIFF(MILLISECOND, @t, SYSDATETIME()));
SET IDENTITY_INSERT dbo.detalle_cotizacion OFF;

-- 4. Órdenes de servicio, trabajos y avances (2 por trabajo)
SET @t = SYSDATETIME();
SET IDENTITY_INSERT dbo.orden_servicio ON;
INSERT dbo.orden_servicio (id_orden, id_tenant, id_cotizacion, id_embarcacion, id_jefe_tecnico, numero, fecha_apertura, estado, condiciones_garantia)
SELECT @B + g.value, 3, @B + g.value, s.id_embarcacion, @B + ((g.value - 1) % 10) + 1,
       CONCAT('OS-2025-', RIGHT(CONCAT('00000', g.value), 5)),
       DATEADD(DAY, d.dias + 4, CAST('2025-01-01' AS DATE)), 'Entregada', 'Garantia de 90 dias.'
FROM GENERATE_SERIES(1, @ordenes) AS g
JOIN dbo.solicitud s ON s.id_tenant = 3 AND s.id_solicitud = @B + g.value
CROSS APPLY (VALUES (CASE WHEN g.value <= 30 THEN (g.value - 1) * 20 ELSE (g.value - 1) / 50 END)) AS d(dias);
INSERT @tiempos VALUES ('orden_servicio (trigger de cierre)', @@ROWCOUNT, DATEDIFF(MILLISECOND, @t, SYSDATETIME()));
SET IDENTITY_INSERT dbo.orden_servicio OFF;

SET @t = SYSDATETIME();
SET IDENTITY_INSERT dbo.trabajo ON;
INSERT dbo.trabajo (id_trabajo, id_tenant, id_orden, id_responsable, descripcion, especialidad, fecha_inicio_prevista, fecha_fin_prevista, fecha_inicio_real, fecha_fin_real, estado)
SELECT @B + g.value, 3, @B + o.o, @B + 11 + (g.value - 1) % (@empleados - 10),
       CONCAT('Trabajo ', CASE WHEN g.value <= 3 THEN g.value ELSE (g.value - 4) / (@ordenes - 1) + 1 END,
              ' de la orden OS-2025-', RIGHT(CONCAT('00000', o.o), 5)),
       'Refrigeracion',
       DATEADD(DAY, d.dias + 4, CAST('2025-01-01' AS DATE)), DATEADD(DAY, d.dias + 6, CAST('2025-01-01' AS DATE)),
       DATEADD(DAY, d.dias + 4, CAST('2025-01-01' AS DATE)), DATEADD(DAY, d.dias + 6, CAST('2025-01-01' AS DATE)),
       'Terminado'
FROM GENERATE_SERIES(1, @trabajos) AS g
CROSS APPLY (VALUES (CASE WHEN g.value <= 3 THEN 1 ELSE (g.value - 4) % (@ordenes - 1) + 2 END)) AS o(o)
CROSS APPLY (VALUES (CASE WHEN o.o <= 30 THEN (o.o - 1) * 20 ELSE (o.o - 1) / 50 END)) AS d(dias);
INSERT @tiempos VALUES ('trabajo', @@ROWCOUNT, DATEDIFF(MILLISECOND, @t, SYSDATETIME()));
SET IDENTITY_INSERT dbo.trabajo OFF;

SET @t = SYSDATETIME();
SET IDENTITY_INSERT dbo.avance_trabajo ON;
INSERT dbo.avance_trabajo (id_avance, id_tenant, id_trabajo, id_empleado, fecha_hora, descripcion, estado_reportado, porcentaje_avance)
SELECT @B + g.value, 3, t.id_trabajo, t.id_responsable,
       DATEADD(HOUR, 17, CAST(DATEADD(DAY, x.k, t.fecha_inicio_real) AS DATETIME2(0))),
       IIF(x.k = 1, CONCAT('Avance parcial del trabajo ', @B + x.tr), CONCAT('Trabajo ', @B + x.tr, ' terminado y probado')),
       IIF(x.k = 1, 'En ejecucion', 'Terminado'),
       IIF(x.k = 1, 50, 100)
FROM GENERATE_SERIES(1, 2 * @trabajos) AS g
CROSS APPLY (VALUES ((g.value + 1) / 2, 2 - g.value % 2)) AS x(tr, k)
JOIN dbo.trabajo t ON t.id_tenant = 3 AND t.id_trabajo = @B + x.tr;
INSERT @tiempos VALUES ('avance_trabajo', @@ROWCOUNT, DATEDIFF(MILLISECOND, @t, SYSDATETIME()));
SET IDENTITY_INSERT dbo.avance_trabajo OFF;

-- 5. Informes técnicos (uno por orden)
SET @t = SYSDATETIME();
SET IDENTITY_INSERT dbo.informe_tecnico ON;
INSERT dbo.informe_tecnico (id_informe, id_tenant, id_orden, id_jefe_tecnico, fecha_emision, problema_inicial, diagnostico, trabajos_realizados, resultado_pruebas, estado_conformidad, fecha_conformidad, medio_conformidad)
SELECT @B + g.value, 3, @B + g.value, @B + ((g.value - 1) % 10) + 1,
       DATEADD(DAY, d.dias + 8, CAST('2025-01-01' AS DATE)),
       CONCAT('Falla de refrigeracion reportada en la solicitud ', @B + g.value),
       'Valvula de expansion y filtro secador defectuosos.',
       'Cambio de valvula de expansion y filtro secador; recarga de refrigerante.',
       'Temperatura de bodega estable en -1 C.',
       'Conforme', DATEADD(DAY, d.dias + 9, CAST('2025-01-01' AS DATE)), 'Correo'
FROM GENERATE_SERIES(1, @ordenes) AS g
CROSS APPLY (VALUES (CASE WHEN g.value <= 30 THEN (g.value - 1) * 20 ELSE (g.value - 1) / 50 END)) AS d(dias);
INSERT @tiempos VALUES ('informe_tecnico', @@ROWCOUNT, DATEDIFF(MILLISECOND, @t, SYSDATETIME()));
SET IDENTITY_INSERT dbo.informe_tecnico OFF;

COMMIT TRANSACTION;
DECLARE @total_ms INT = DATEDIFF(MILLISECOND, @inicio, SYSDATETIME());

-- Resultados: tiempo por bloque (V1) y conteo por tabla del inquilino 3
PRINT '== V1. Tiempo de carga por bloque';
SELECT bloque, filas, ms, CAST(filas * 1000.0 / NULLIF(ms, 0) AS DECIMAL(12,0)) AS filas_por_segundo
FROM @tiempos ORDER BY orden;

PRINT '== Filas del inquilino 3 por tabla';
WITH conteo AS (
    SELECT 'cliente' AS tabla, COUNT(*) AS filas FROM dbo.cliente
    UNION ALL SELECT 'representante', COUNT(*) FROM dbo.representante
    UNION ALL SELECT 'embarcacion', COUNT(*) FROM dbo.embarcacion
    UNION ALL SELECT 'empleado', COUNT(*) FROM dbo.empleado
    UNION ALL SELECT 'equipo', COUNT(*) FROM dbo.equipo
    UNION ALL SELECT 'solicitud', COUNT(*) FROM dbo.solicitud
    UNION ALL SELECT 'inspeccion', COUNT(*) FROM dbo.inspeccion
    UNION ALL SELECT 'cotizacion', COUNT(*) FROM dbo.cotizacion
    UNION ALL SELECT 'cotizacion_historial', COUNT(*) FROM dbo.cotizacion_historial
    UNION ALL SELECT 'detalle_cotizacion', COUNT(*) FROM dbo.detalle_cotizacion
    UNION ALL SELECT 'orden_servicio', COUNT(*) FROM dbo.orden_servicio
    UNION ALL SELECT 'trabajo', COUNT(*) FROM dbo.trabajo
    UNION ALL SELECT 'avance_trabajo', COUNT(*) FROM dbo.avance_trabajo
    UNION ALL SELECT 'informe_tecnico', COUNT(*) FROM dbo.informe_tecnico
)
SELECT tabla, filas FROM conteo
UNION ALL
SELECT 'TOTAL', SUM(filas) FROM conteo;

SELECT @total_ms AS ms_total, CAST((SELECT SUM(filas) FROM @tiempos) * 1000.0 / NULLIF(@total_ms, 0) AS DECIMAL(12,0)) AS filas_por_segundo_total;

EXEC sys.sp_set_session_context @key = N'id_tenant', @value = NULL;
GO
PRINT 'Carga de volumen completada.';
GO
