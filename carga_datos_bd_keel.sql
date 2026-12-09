-- ============================================================================
-- SCRIPT DE CARGA DE DATOS (DML): BD_Keel
-- Startup: DALERST | Producto: Keel
-- Requisito previo: ejecutar create_bd_keel.sql (base vacía).
--
-- Escenario: una reparación completa de principio a fin en el inquilino 1
--   solicitud -> inspección -> cotización v1 (rechazada) y v2 (aprobada)
--   -> orden de servicio -> trabajos con cuadrilla y avances
--   -> orden de compra con DOS recepciones de repuestos (parcial y final)
--   -> salidas, devolución de sobrante y préstamo/devolución de herramienta
--   -> adicional aprobado durante la ejecución
--   -> pruebas (intento 1 no conforme, intento 2 conforme) y controles SSOMA
--   -> evidencias -> informe técnico y observación del cliente
--   -> dos pagos verificados -> cierre de la orden.
-- Una segunda reparación del inquilino 1 (OS-2026-0021) queda en curso: un
-- trabajo en espera de un repuesto, una compra sin recibir y saldo por cobrar.
-- El inquilino 2 tiene datos mínimos y una orden abierta, para demostrar el
-- aislamiento RLS y las pruebas negativas de consultas_bd_keel.sql.
--
-- Las cantidades recibidas, los estados de las órdenes de compra y el stock NO
-- se escriben a mano: los calcula tr_movimiento_almacen_aplicar a partir de
-- los movimientos de almacén.
-- ============================================================================
USE BD_Keel;
GO
SET NOCOUNT ON;
SET XACT_ABORT ON;
GO

IF EXISTS (SELECT 1 FROM dbo.tenant)
BEGIN
    RAISERROR('BD_Keel ya tiene datos. Ejecute primero create_bd_keel.sql para recrear la base vacia.', 16, 1);
    SET NOEXEC ON;
END
GO

BEGIN TRANSACTION;

-- ----------------------------------------------------------------------------
-- 0. INQUILINOS (tabla raíz, sin RLS)
-- ----------------------------------------------------------------------------
DECLARE @t1 INT, @t2 INT;
INSERT INTO dbo.tenant (razon_social, nombre_comercial, ruc, codigo_subdominio, plan_suscripcion, correo_contacto, telefono, fecha_registro)
VALUES ('Frio Marino del Callao S.A.C.', 'Frio Marino', '20601234561', 'friomarino', 'Profesional', 'operaciones@friomarino.pe', '01-4290011', '2026-09-01');
SET @t1 = SCOPE_IDENTITY();
INSERT INTO dbo.tenant (razon_social, nombre_comercial, ruc, codigo_subdominio, plan_suscripcion, correo_contacto, telefono, fecha_registro)
VALUES ('Astillero Costa Norte S.A.C.', 'Costa Norte', '20609876542', 'costanorte', 'Basico', 'gerencia@costanorte.pe', '043-321450', '2026-10-15');
SET @t2 = SCOPE_IDENTITY();

-- ============================================================================
-- INQUILINO 1: toda la operación se registra con su contexto de sesión (RLS)
-- ============================================================================
EXEC sys.sp_set_session_context @key = N'id_tenant', @value = @t1;

-- 1. Clientes, representantes y embarcaciones -------------------------------
DECLARE @cli1 INT, @cli2 INT, @rep1 INT, @rep2 INT, @emb1 INT, @emb2 INT, @eq1 INT, @eq2 INT;
INSERT INTO dbo.cliente (id_tenant, razon_social, ruc, direccion, telefono, correo)
VALUES (@t1, 'Pesquera Diamante S.A.', '20159473148', 'Av. Néstor Gambetta 1250, Callao', '01-6140000', 'flota@diamante.pe');
SET @cli1 = SCOPE_IDENTITY();
INSERT INTO dbo.cliente (id_tenant, razon_social, ruc, direccion, telefono, correo)
VALUES (@t1, 'Pesquera Bahía Azul S.A.C.', '20548812307', 'Jr. Los Pescadores 410, Chimbote', '043-354120', 'operaciones@bahiaazul.pe');
SET @cli2 = SCOPE_IDENTITY();

INSERT INTO dbo.representante (id_tenant, id_cliente, nombres, apellidos, cargo, telefono, correo, fecha_inicio)
VALUES (@t1, @cli1, 'Ricardo', 'Salazar Vega', 'Superintendente de Flota', '987654321', 'rsalazar@diamante.pe', '2025-03-01');
SET @rep1 = SCOPE_IDENTITY();
INSERT INTO dbo.representante (id_tenant, id_cliente, nombres, apellidos, cargo, telefono, correo, fecha_inicio)
VALUES (@t1, @cli2, 'Mónica', 'Torres Ríos', 'Jefa de Mantenimiento', '956112233', 'mtorres@bahiaazul.pe', '2026-01-10');
SET @rep2 = SCOPE_IDENTITY();

INSERT INTO dbo.embarcacion (id_tenant, id_cliente, nombre, matricula, tipo, puerto_base)
VALUES (@t1, @cli1, 'E/P Polar IV', 'CO-21458-PM', 'Pesquera de cerco', 'Callao');
SET @emb1 = SCOPE_IDENTITY();
INSERT INTO dbo.embarcacion (id_tenant, id_cliente, nombre, matricula, tipo, puerto_base)
VALUES (@t1, @cli2, 'E/P Don Lucho II', 'CE-18820-PM', 'Pesquera de cerco', 'Chimbote');
SET @emb2 = SCOPE_IDENTITY();

INSERT INTO dbo.equipo (id_tenant, id_embarcacion, tipo_equipo, marca, modelo, numero_serie, ubicacion_a_bordo, refrigerante)
VALUES (@t1, @emb1, 'Compresor de refrigeración', 'Mycom', 'N6WB', 'MY-6WB-77810', 'Sala de máquinas', 'R-507');
SET @eq1 = SCOPE_IDENTITY();
INSERT INTO dbo.equipo (id_tenant, id_embarcacion, tipo_equipo, marca, modelo, numero_serie, ubicacion_a_bordo, refrigerante)
VALUES (@t1, @emb1, 'Evaporador de bodega', 'Güntner', 'GACC RX 050', NULL, 'Bodega frigorífica de proa', 'R-507');
SET @eq2 = SCOPE_IDENTITY();

-- 2. Personal del taller ------------------------------------------------------
DECLARE @e_ope INT, @e_jefe INT, @e_tec1 INT, @e_tec2 INT, @e_alm INT, @e_comp INT, @e_ssoma INT, @e_adm INT;
INSERT INTO dbo.empleado (id_tenant, nombres, apellidos, dni, rol, especialidad, telefono) VALUES (@t1, 'Ana', 'Quispe Rojas', '45871236', 'Operaciones', NULL, '981000101'); SET @e_ope = SCOPE_IDENTITY();
INSERT INTO dbo.empleado (id_tenant, nombres, apellidos, dni, rol, especialidad, telefono) VALUES (@t1, 'Carlos', 'Mendoza Quispe', '41236587', 'Jefe Tecnico', 'Refrigeración industrial', '981000102'); SET @e_jefe = SCOPE_IDENTITY();
INSERT INTO dbo.empleado (id_tenant, nombres, apellidos, dni, rol, especialidad, telefono) VALUES (@t1, 'Luis', 'Huamán Torres', '47852369', 'Tecnico', 'Refrigeración', '981000103'); SET @e_tec1 = SCOPE_IDENTITY();
INSERT INTO dbo.empleado (id_tenant, nombres, apellidos, dni, rol, especialidad, telefono) VALUES (@t1, 'Miguel', 'Paredes León', '46325874', 'Tecnico', 'Electricidad y control', '981000104'); SET @e_tec2 = SCOPE_IDENTITY();
INSERT INTO dbo.empleado (id_tenant, nombres, apellidos, dni, rol, especialidad, telefono) VALUES (@t1, 'Rosa', 'Castillo Díaz', '43698521', 'Almacen', NULL, '981000105'); SET @e_alm = SCOPE_IDENTITY();
INSERT INTO dbo.empleado (id_tenant, nombres, apellidos, dni, rol, especialidad, telefono) VALUES (@t1, 'Pedro', 'Ramírez Soto', '44521789', 'Compras', NULL, '981000106'); SET @e_comp = SCOPE_IDENTITY();
INSERT INTO dbo.empleado (id_tenant, nombres, apellidos, dni, rol, especialidad, telefono) VALUES (@t1, 'Elena', 'Vargas Chávez', '42587413', 'SSOMA', 'Seguridad industrial', '981000107'); SET @e_ssoma = SCOPE_IDENTITY();
INSERT INTO dbo.empleado (id_tenant, nombres, apellidos, dni, rol, especialidad, telefono) VALUES (@t1, 'Julia', 'Flores Medina', '48963257', 'Administracion', NULL, '981000108'); SET @e_adm = SCOPE_IDENTITY();

-- 3. Catálogo de almacén e inventario inicial (por kardex, no a mano) ---------
DECLARE @a_valv INT, @a_filt INT, @a_aceite INT, @a_gas INT, @a_mano INT, @a_bomba INT;
INSERT INTO dbo.articulo (id_tenant, codigo, descripcion, tipo, unidad, ubicacion, stock_minimo, precio_unitario) VALUES (@t1, 'REP-VET-01', 'Válvula de expansión termostática Danfoss TES5', 'Repuesto', 'unidad', 'Anaquel A-1', 1, 420.00); SET @a_valv = SCOPE_IDENTITY();
INSERT INTO dbo.articulo (id_tenant, codigo, descripcion, tipo, unidad, ubicacion, stock_minimo, precio_unitario) VALUES (@t1, 'REP-FSD-02', 'Filtro secador DML 165 de 5/8"', 'Repuesto', 'unidad', 'Anaquel A-2', 2, 95.00); SET @a_filt = SCOPE_IDENTITY();
INSERT INTO dbo.articulo (id_tenant, codigo, descripcion, tipo, unidad, ubicacion, stock_minimo, precio_unitario) VALUES (@t1, 'MAT-ACE-01', 'Aceite POE para refrigeración (galón)', 'Material', 'galón', 'Estante B-1', 2, 160.00); SET @a_aceite = SCOPE_IDENTITY();
INSERT INTO dbo.articulo (id_tenant, codigo, descripcion, tipo, unidad, ubicacion, stock_minimo, precio_unitario) VALUES (@t1, 'GAS-507-01', 'Refrigerante R-507', 'Gas', 'kg', 'Jaula de gases', 20, 48.00); SET @a_gas = SCOPE_IDENTITY();
INSERT INTO dbo.articulo (id_tenant, codigo, descripcion, tipo, unidad, ubicacion, stock_minimo, precio_unitario) VALUES (@t1, 'HER-MAN-01', 'Analizador de manómetros digital', 'Herramienta', 'unidad', 'Armario H-1', 1, 1850.00); SET @a_mano = SCOPE_IDENTITY();
INSERT INTO dbo.articulo (id_tenant, codigo, descripcion, tipo, unidad, ubicacion, stock_minimo, precio_unitario) VALUES (@t1, 'HER-BVA-01', 'Bomba de vacío de 2 etapas', 'Herramienta', 'unidad', 'Armario H-1', 1, 2300.00); SET @a_bomba = SCOPE_IDENTITY();

INSERT INTO dbo.movimiento_almacen (id_tenant, id_articulo, id_empleado_entrega, tipo, cantidad, fecha, observacion) VALUES
(@t1, @a_filt,   @e_alm, 'Ajuste entrada', 1,  '2026-11-02 08:00', 'Inventario inicial'),
(@t1, @a_aceite, @e_alm, 'Ajuste entrada', 6,  '2026-11-02 08:00', 'Inventario inicial'),
(@t1, @a_gas,    @e_alm, 'Ajuste entrada', 60, '2026-11-02 08:00', 'Inventario inicial'),
(@t1, @a_mano,   @e_alm, 'Ajuste entrada', 2,  '2026-11-02 08:00', 'Inventario inicial'),
(@t1, @a_bomba,  @e_alm, 'Ajuste entrada', 1,  '2026-11-02 08:00', 'Inventario inicial');

-- 4. Solicitud e inspección ---------------------------------------------------
DECLARE @sol1 INT, @insp1 INT;
INSERT INTO dbo.solicitud (id_tenant, id_cliente, id_representante, id_embarcacion, fecha_recepcion, canal, problema_reportado, urgencia)
VALUES (@t1, @cli1, @rep1, @emb1, '2026-11-03 09:15', 'WhatsApp',
        'La bodega de proa no baja de 2 °C; se necesita -1 °C para conservar la pesca.', 'Alta');
SET @sol1 = SCOPE_IDENTITY();

INSERT INTO dbo.inspeccion (id_tenant, id_solicitud, id_empleado, fecha, observaciones, mediciones, alcance_inicial, costo)
VALUES (@t1, @sol1, @e_jefe, '2026-11-04',
        'Válvula de expansión con sobrecalentamiento inestable; filtro secador saturado; carga de refrigerante baja.',
        'Succión 1.8 bar; descarga 17.5 bar; sobrecalentamiento 14 K; bodega 2.3 °C',
        'Cambio de válvula de expansión y filtro secador; vacío y recarga de R-507; pruebas de presión y temperatura.',
        350.00);
SET @insp1 = SCOPE_IDENTITY();
UPDATE dbo.solicitud SET estado = 'Inspeccionada' WHERE id_solicitud = @sol1;

-- 5. Cotización v1 (rechazada) y v2 (aprobada) --------------------------------
DECLARE @cot1 INT, @cot2 INT;
INSERT INTO dbo.cotizacion (id_tenant, id_solicitud, numero, version, tipo, fecha_emision, moneda, subtotal, igv, total, plazo_dias, fecha_vigencia, condiciones, archivo_pdf, estado)
VALUES (@t1, @sol1, 'COT-2026-0041', 1, 'Principal', '2026-11-05', 'PEN', 0, 0, 0, 7, '2026-11-20',
        '50 % de adelanto, saldo contra entrega. Garantía de 90 días.', 'https://docs.keel.pe/friomarino/COT-2026-0041-v1.pdf', 'Enviada');
SET @cot1 = SCOPE_IDENTITY();
INSERT INTO dbo.detalle_cotizacion (id_tenant, id_cotizacion, id_articulo, concepto, descripcion, cantidad, unidad, precio_unitario, subtotal) VALUES
(@t1, @cot1, NULL,      'Mano de obra', 'Diagnóstico, cambio de componentes y pruebas', 24, 'hora', 85.00, 2040.00),
(@t1, @cot1, @a_valv,   'Repuesto',     'Válvula de expansión termostática Danfoss TES5', 1, 'unidad', 520.00, 520.00),
(@t1, @cot1, @a_filt,   'Repuesto',     'Filtro secador DML 165', 2, 'unidad', 120.00, 240.00),
(@t1, @cot1, @a_gas,    'Gas',          'Refrigerante R-507', 25, 'kg', 60.00, 1500.00);

-- El cliente pide reducir la mano de obra: se emite la versión 2
INSERT INTO dbo.cotizacion (id_tenant, id_solicitud, numero, version, tipo, fecha_emision, moneda, subtotal, igv, total, plazo_dias, fecha_vigencia, condiciones, archivo_pdf, estado)
VALUES (@t1, @sol1, 'COT-2026-0041', 2, 'Principal', '2026-11-06', 'PEN', 0, 0, 0, 6, '2026-11-21',
        '50 % de adelanto, saldo contra entrega. Garantía de 90 días.', 'https://docs.keel.pe/friomarino/COT-2026-0041-v2.pdf', 'Enviada');
SET @cot2 = SCOPE_IDENTITY();
INSERT INTO dbo.detalle_cotizacion (id_tenant, id_cotizacion, id_articulo, concepto, descripcion, cantidad, unidad, precio_unitario, subtotal) VALUES
(@t1, @cot2, NULL,      'Mano de obra', 'Diagnóstico, cambio de componentes y pruebas', 20, 'hora', 85.00, 1700.00),
(@t1, @cot2, @a_valv,   'Repuesto',     'Válvula de expansión termostática Danfoss TES5', 1, 'unidad', 520.00, 520.00),
(@t1, @cot2, @a_filt,   'Repuesto',     'Filtro secador DML 165', 2, 'unidad', 120.00, 240.00),
(@t1, @cot2, @a_aceite, 'Material',     'Aceite POE para compresor', 2, 'galón', 190.00, 380.00),
(@t1, @cot2, @a_gas,    'Gas',          'Refrigerante R-507', 25, 'kg', 60.00, 1500.00);

-- Totales de cabecera calculados desde el detalle (IGV 18 %)
UPDATE c SET subtotal = d.s, igv = ROUND(d.s * 0.18, 2), total = d.s + ROUND(d.s * 0.18, 2)
FROM dbo.cotizacion c CROSS APPLY (SELECT SUM(subtotal) AS s FROM dbo.detalle_cotizacion WHERE id_cotizacion = c.id_cotizacion) d
WHERE c.id_cotizacion IN (@cot1, @cot2);

UPDATE dbo.cotizacion SET estado = 'Rechazada' WHERE id_cotizacion = @cot1;
UPDATE dbo.cotizacion SET estado = 'Aprobada', id_representante_aprueba = @rep1, fecha_aprobacion = '2026-11-06',
       evidencia_aprobacion = 'https://docs.keel.pe/friomarino/aprobacion-COT-2026-0041-v2.png'
WHERE id_cotizacion = @cot2;
UPDATE dbo.solicitud SET estado = 'Aprobada' WHERE id_solicitud = @sol1;

-- 6. Orden de servicio, trabajos, cuadrilla y avances -------------------------
DECLARE @os1 INT, @tr1 INT, @tr2 INT;
INSERT INTO dbo.orden_servicio (id_tenant, id_cotizacion, id_embarcacion, id_jefe_tecnico, numero, fecha_apertura, estado)
VALUES (@t1, @cot2, @emb1, @e_jefe, 'OS-2026-0018', '2026-11-07', 'En ejecucion');
SET @os1 = SCOPE_IDENTITY();

INSERT INTO dbo.trabajo (id_tenant, id_orden, id_responsable, id_trabajo_previo, descripcion, especialidad, fecha_inicio_prevista, fecha_fin_prevista, fecha_inicio_real, estado)
VALUES (@t1, @os1, @e_tec1, NULL, 'Cambio de válvula de expansión y filtro secador del circuito de bodega de proa', 'Refrigeración', '2026-11-07', '2026-11-09', '2026-11-07', 'En ejecucion');
SET @tr1 = SCOPE_IDENTITY();
INSERT INTO dbo.trabajo (id_tenant, id_orden, id_responsable, id_trabajo_previo, descripcion, especialidad, fecha_inicio_prevista, fecha_fin_prevista, estado)
VALUES (@t1, @os1, @e_tec2, @tr1, 'Vacío, recarga de R-507, cambio de aceite y pruebas de presión y temperatura', 'Refrigeración', '2026-11-10', '2026-11-11', 'Pendiente');
SET @tr2 = SCOPE_IDENTITY();

INSERT INTO dbo.participacion_trabajo (id_trabajo, id_empleado, id_tenant, funcion, horas_trabajadas) VALUES
(@tr1, @e_tec1, @t1, 'Responsable', 12.0),
(@tr1, @e_tec2, @t1, 'Apoyo', 4.0),
(@tr2, @e_tec2, @t1, 'Responsable', 9.5),
(@tr2, @e_tec1, @t1, 'Apoyo', 3.0);

DECLARE @av1 INT, @av2 INT;
INSERT INTO dbo.avance_trabajo (id_tenant, id_trabajo, id_empleado, fecha_hora, descripcion, estado_reportado, porcentaje_avance)
VALUES (@t1, @tr1, @e_tec1, '2026-11-07 17:30', 'Recuperación del refrigerante y desmontaje de la válvula dañada.', 'En ejecucion', 40);
SET @av1 = SCOPE_IDENTITY();

-- 7. Compra de repuestos y DOS recepciones ------------------------------------
DECLARE @prov1 INT, @oc1 INT, @dc_valv INT, @dc_filt INT;
INSERT INTO dbo.proveedor (id_tenant, razon_social, ruc, contacto, telefono, correo)
VALUES (@t1, 'Refrigeración Industrial Andina S.A.C.', '20512345678', 'Jorge Ríos', '01-4412233', 'ventas@ria.pe');
SET @prov1 = SCOPE_IDENTITY();

INSERT INTO dbo.orden_compra (id_tenant, id_proveedor, id_trabajo, id_empleado, fecha_pedido, total)
VALUES (@t1, @prov1, @tr1, @e_comp, '2026-11-07', 0);
SET @oc1 = SCOPE_IDENTITY();
INSERT INTO dbo.detalle_compra (id_tenant, id_compra, id_articulo, cantidad_pedida, precio_unitario) VALUES (@t1, @oc1, @a_valv, 2, 410.00); SET @dc_valv = SCOPE_IDENTITY();
INSERT INTO dbo.detalle_compra (id_tenant, id_compra, id_articulo, cantidad_pedida, precio_unitario) VALUES (@t1, @oc1, @a_filt, 4, 92.00);  SET @dc_filt = SCOPE_IDENTITY();
UPDATE oc SET total = d.t FROM dbo.orden_compra oc
CROSS APPLY (SELECT SUM(cantidad_pedida * precio_unitario) AS t FROM dbo.detalle_compra WHERE id_compra = oc.id_compra) d
WHERE oc.id_compra = @oc1;

-- Recepción 1 (parcial): llegan 2 válvulas y 2 filtros -> OC 'Recibida parcialmente'
INSERT INTO dbo.movimiento_almacen (id_tenant, id_articulo, id_empleado_recibe, id_detalle_compra, tipo, cantidad, fecha, observacion) VALUES
(@t1, @a_valv, @e_alm, @dc_valv, 'Ingreso', 2, '2026-11-08 10:20', 'Recepción 1, guía 001-004512'),
(@t1, @a_filt, @e_alm, @dc_filt, 'Ingreso', 2, '2026-11-08 10:20', 'Recepción 1, guía 001-004512');
UPDATE dbo.detalle_compra SET condicion_recepcion = 'Conforme' WHERE id_detalle_compra = @dc_valv;
UPDATE dbo.detalle_compra SET condicion_recepcion = 'Conforme, faltan 2 unidades' WHERE id_detalle_compra = @dc_filt;

-- Salidas a obra: almacén entrega, técnico recibe
INSERT INTO dbo.movimiento_almacen (id_tenant, id_articulo, id_trabajo, id_empleado_entrega, id_empleado_recibe, tipo, cantidad, fecha, observacion) VALUES
(@t1, @a_valv, @tr1, @e_alm, @e_tec1, 'Salida', 1, '2026-11-08 11:00', 'Válvula para el circuito de proa'),
(@t1, @a_filt, @tr1, @e_alm, @e_tec1, 'Salida', 3, '2026-11-08 11:00', 'Filtros secadores');

-- Recepción 2 (final): llegan los 2 filtros pendientes -> OC 'Recibida'
INSERT INTO dbo.movimiento_almacen (id_tenant, id_articulo, id_empleado_recibe, id_detalle_compra, tipo, cantidad, fecha, observacion) VALUES
(@t1, @a_filt, @e_alm, @dc_filt, 'Ingreso', 2, '2026-11-09 09:40', 'Recepción 2, guía 001-004538');
UPDATE dbo.detalle_compra SET condicion_recepcion = 'Conforme, completo' WHERE id_detalle_compra = @dc_filt;

-- Devolución de sobrante: el técnico entrega, almacén recibe
INSERT INTO dbo.movimiento_almacen (id_tenant, id_articulo, id_trabajo, id_empleado_entrega, id_empleado_recibe, tipo, cantidad, fecha, observacion)
VALUES (@t1, @a_filt, @tr1, @e_tec1, @e_alm, 'Devolucion', 1, '2026-11-09 16:00', 'Sobrante sin usar, empaque cerrado');

INSERT INTO dbo.avance_trabajo (id_tenant, id_trabajo, id_empleado, fecha_hora, descripcion, estado_reportado, porcentaje_avance)
VALUES (@t1, @tr1, @e_tec1, '2026-11-09 17:00', 'Válvula y filtros instalados; uniones soldadas y aisladas.', 'Terminado', 100);
SET @av2 = SCOPE_IDENTITY();
UPDATE dbo.trabajo SET estado = 'Terminado', fecha_fin_real = '2026-11-09' WHERE id_trabajo = @tr1;

-- 8. Trabajo 2: gas, aceite y préstamo de herramienta ------------------------
UPDATE dbo.trabajo SET estado = 'En ejecucion', fecha_inicio_real = '2026-11-10' WHERE id_trabajo = @tr2;
INSERT INTO dbo.movimiento_almacen (id_tenant, id_articulo, id_trabajo, id_empleado_entrega, id_empleado_recibe, tipo, cantidad, fecha, fecha_devolucion_prevista, observacion) VALUES
(@t1, @a_mano,   @tr2, @e_alm, @e_tec2, 'Prestamo', 1,  '2026-11-10 08:00', '2026-11-11', 'Analizador para vacío y carga'),
(@t1, @a_bomba,  @tr2, @e_alm, @e_tec2, 'Prestamo', 1,  '2026-11-10 08:00', '2026-11-11', 'Bomba de vacío');
INSERT INTO dbo.movimiento_almacen (id_tenant, id_articulo, id_trabajo, id_empleado_entrega, id_empleado_recibe, tipo, cantidad, fecha, observacion) VALUES
(@t1, @a_gas,    @tr2, @e_alm, @e_tec2, 'Salida',   25, '2026-11-10 08:05', 'Carga de R-507'),
(@t1, @a_aceite, @tr2, @e_alm, @e_tec2, 'Salida',   2,  '2026-11-10 08:05', 'Cambio de aceite del compresor'),
(@t1, @a_gas,    @tr2, @e_tec2, @e_alm, 'Devolucion', 3, '2026-11-11 15:00', 'Saldo de R-507 en el cilindro'),
(@t1, @a_mano,   @tr2, @e_tec2, @e_alm, 'Devolucion', 1, '2026-11-11 15:05', 'Herramienta devuelta operativa'),
(@t1, @a_bomba,  @tr2, @e_tec2, @e_alm, 'Devolucion', 1, '2026-11-11 15:05', 'Herramienta devuelta operativa');

-- 9. Adicional aprobado durante la ejecución (cotización ligada a la orden) ---
DECLARE @cot3 INT;
INSERT INTO dbo.cotizacion (id_tenant, id_solicitud, id_orden, numero, version, tipo, fecha_emision, moneda, subtotal, igv, total, plazo_dias, fecha_vigencia, condiciones, estado)
VALUES (@t1, @sol1, @os1, 'ADI-2026-0007', 1, 'Adicional', '2026-11-10', 'PEN', 0, 0, 0, 1, '2026-11-15',
        'Adicional por aislamiento térmico deteriorado detectado al abrir la línea.', 'Enviada');
SET @cot3 = SCOPE_IDENTITY();
INSERT INTO dbo.detalle_cotizacion (id_tenant, id_cotizacion, id_articulo, concepto, descripcion, cantidad, unidad, precio_unitario, subtotal) VALUES
(@t1, @cot3, NULL, 'Mano de obra', 'Reemplazo de 6 m de aislamiento en línea de succión', 4, 'hora', 85.00, 340.00),
(@t1, @cot3, NULL, 'Material',     'Aislamiento elastomérico de 1 1/8"', 6, 'm', 35.00, 210.00);
UPDATE c SET subtotal = d.s, igv = ROUND(d.s * 0.18, 2), total = d.s + ROUND(d.s * 0.18, 2)
FROM dbo.cotizacion c CROSS APPLY (SELECT SUM(subtotal) AS s FROM dbo.detalle_cotizacion WHERE id_cotizacion = c.id_cotizacion) d
WHERE c.id_cotizacion = @cot3;
UPDATE dbo.cotizacion SET estado = 'Aprobada', id_representante_aprueba = @rep1, fecha_aprobacion = '2026-11-10',
       evidencia_aprobacion = 'https://docs.keel.pe/friomarino/aprobacion-ADI-2026-0007.png'
WHERE id_cotizacion = @cot3;

-- 10. Pruebas técnicas y controles SSOMA --------------------------------------
UPDATE dbo.trabajo SET estado = 'En pruebas' WHERE id_trabajo = @tr2;
UPDATE dbo.orden_servicio SET estado = 'En pruebas' WHERE id_orden = @os1;
DECLARE @pr1 INT, @pr2 INT, @pr3 INT;
INSERT INTO dbo.prueba (id_tenant, id_trabajo, id_empleado, tipo_prueba, parametro, valor_medido, unidad, valor_minimo, valor_maximo, resultado, numero_intento, fecha)
VALUES (@t1, @tr2, @e_tec2, 'Prueba de temperatura', 'Temperatura de bodega a las 6 h', 0.8, '°C', -2.0, -0.5, 'No conforme', 1, '2026-11-11');
SET @pr1 = SCOPE_IDENTITY();
INSERT INTO dbo.prueba (id_tenant, id_trabajo, id_empleado, tipo_prueba, parametro, valor_medido, unidad, valor_minimo, valor_maximo, resultado, numero_intento, fecha)
VALUES (@t1, @tr2, @e_tec2, 'Prueba de temperatura', 'Temperatura de bodega a las 6 h', -1.2, '°C', -2.0, -0.5, 'Conforme', 2, '2026-11-12');
SET @pr2 = SCOPE_IDENTITY();
INSERT INTO dbo.prueba (id_tenant, id_trabajo, id_empleado, tipo_prueba, parametro, valor_medido, unidad, valor_minimo, valor_maximo, resultado, numero_intento, fecha)
VALUES (@t1, @tr2, @e_tec2, 'Prueba de presión', 'Presión de descarga', 16.2, 'bar', 14.0, 18.0, 'Conforme', 1, '2026-11-12');
SET @pr3 = SCOPE_IDENTITY();

DECLARE @ss1 INT, @ss2 INT;
INSERT INTO dbo.observacion_ssoma (id_tenant, id_orden, id_trabajo, id_responsable, fecha, momento, tipo, riesgo, descripcion, accion_requerida, estado)
VALUES (@t1, @os1, @tr1, @e_ssoma, '2026-11-07', 'Antes', 'Control', 'Fuga de refrigerante en espacio confinado',
        'Verificación de ventilación forzada y detector de gases en sala de máquinas.', 'Mantener ventilación y detector durante toda la tarea.', 'Cerrada');
SET @ss1 = SCOPE_IDENTITY();
INSERT INTO dbo.observacion_ssoma (id_tenant, id_orden, id_trabajo, id_responsable, fecha, momento, tipo, riesgo, descripcion, accion_requerida, estado)
VALUES (@t1, @os1, @tr2, @e_ssoma, '2026-11-10', 'Durante', 'Observacion', 'Quemaduras por contacto con gas a baja temperatura',
        'Técnico manipulaba el cilindro sin guantes criogénicos.', 'Uso obligatorio de guantes criogénicos y careta.', 'Cerrada');
SET @ss2 = SCOPE_IDENTITY();

INSERT INTO dbo.avance_trabajo (id_tenant, id_trabajo, id_empleado, fecha_hora, descripcion, estado_reportado, porcentaje_avance)
VALUES (@t1, @tr2, @e_tec2, '2026-11-12 18:00', 'Vacío, recarga de 22 kg de R-507 y cambio de aceite; pruebas conformes en el segundo intento.', 'Terminado', 100);
UPDATE dbo.trabajo SET estado = 'Terminado', fecha_fin_real = '2026-11-12' WHERE id_trabajo = @tr2;

-- 11. Evidencias: cada una ligada a su origen ---------------------------------
INSERT INTO dbo.evidencia (id_tenant, id_inspeccion, id_avance, id_prueba, id_observacion, tipo, archivo_url, descripcion, fecha) VALUES
(@t1, @insp1, NULL, NULL, NULL, 'Fotografia', 'https://files.keel.pe/friomarino/os18/insp-valvula.jpg',  'Válvula de expansión con escarcha irregular', '2026-11-04 10:30'),
(@t1, NULL, @av2,  NULL, NULL, 'Fotografia', 'https://files.keel.pe/friomarino/os18/avance-100.jpg',    'Válvula y filtros instalados', '2026-11-09 17:05'),
(@t1, NULL, NULL, @pr1, NULL, 'Medicion',   'https://files.keel.pe/friomarino/os18/prueba-int1.csv',   'Registro de temperatura, intento 1', '2026-11-11 18:00'),
(@t1, NULL, NULL, @pr2, NULL, 'Medicion',   'https://files.keel.pe/friomarino/os18/prueba-int2.csv',   'Registro de temperatura, intento 2', '2026-11-12 18:00'),
(@t1, NULL, NULL, NULL, @ss2, 'Documento',  'https://files.keel.pe/friomarino/os18/ssoma-acta-02.pdf', 'Acta de observación SSOMA firmada', '2026-11-10 11:00');

-- 12. Entrega: informe técnico y observación del cliente ----------------------
UPDATE dbo.orden_servicio SET estado = 'Entregada' WHERE id_orden = @os1;
DECLARE @inf1 INT;
INSERT INTO dbo.informe_tecnico (id_tenant, id_orden, id_jefe_tecnico, fecha_emision, problema_inicial, diagnostico, trabajos_realizados, resultado_pruebas, estado_conformidad)
VALUES (@t1, @os1, @e_jefe, '2026-11-13',
        'La bodega de proa no bajaba de 2 °C.',
        'Válvula de expansión defectuosa, filtro secador saturado y carga de refrigerante insuficiente.',
        'Cambio de válvula y filtro, reemplazo de aislamiento, vacío, cambio de aceite y recarga de 22 kg de R-507.',
        'Temperatura de bodega -1.2 °C en el segundo intento; presión de descarga 16.2 bar.',
        'Pendiente');
SET @inf1 = SCOPE_IDENTITY();
INSERT INTO dbo.observacion_cliente (id_tenant, id_informe, descripcion, fecha, dentro_del_alcance, estado, fecha_atencion)
VALUES (@t1, @inf1, 'Solicita adjuntar la curva de temperatura de las 6 horas de prueba.', '2026-11-13', 1, 'Atendida', '2026-11-14');
UPDATE dbo.informe_tecnico SET estado_conformidad = 'Conforme', fecha_conformidad = '2026-11-14', medio_conformidad = 'Correo' WHERE id_informe = @inf1;

-- 13. Pagos verificados y cierre ----------------------------------------------
DECLARE @total_aprobado DECIMAL(12,2) = (SELECT SUM(total) FROM dbo.cotizacion WHERE id_cotizacion IN (@cot2, @cot3));
DECLARE @adelanto DECIMAL(12,2) = ROUND((SELECT total FROM dbo.cotizacion WHERE id_cotizacion = @cot2) * 0.5, 2);
INSERT INTO dbo.pago (id_tenant, id_orden, fecha, monto, moneda, medio_pago, numero_operacion, verificado, fecha_verificacion, tipo_comprobante, numero_comprobante)
VALUES (@t1, @os1, '2026-11-07', @adelanto, 'PEN', 'Transferencia', 'OP-88112045', 1, '2026-11-07', 'Factura', 'F001-000231');
INSERT INTO dbo.pago (id_tenant, id_orden, fecha, monto, moneda, medio_pago, numero_operacion, verificado, fecha_verificacion, tipo_comprobante, numero_comprobante)
VALUES (@t1, @os1, '2026-11-15', @total_aprobado - @adelanto, 'PEN', 'Transferencia', 'OP-88119377', 1, '2026-11-16', 'Factura', 'F001-000245');
UPDATE dbo.orden_servicio SET estado = 'Pagada' WHERE id_orden = @os1;
UPDATE dbo.orden_servicio
   SET estado = 'Cerrada', fecha_cierre = '2026-11-16',
       condiciones_garantia = 'Garantía de 90 días sobre repuestos y mano de obra.', fecha_fin_garantia = '2027-02-14'
 WHERE id_orden = @os1;

-- 14. Segunda reparación, todavía en curso (E/P Don Lucho II) -----------------
-- Sirve para las consultas de seguimiento: un trabajo en espera por un
-- repuesto, una compra sin recibir, un control SSOMA abierto y un saldo por
-- cobrar. No mueve stock, así que el inventario del escenario 1 no cambia.
DECLARE @sol2 INT, @insp2 INT, @cot4 INT, @os2 INT, @tr3 INT, @tr4 INT, @oc2 INT, @pr4 INT, @av3 INT;
INSERT INTO dbo.equipo (id_tenant, id_embarcacion, tipo_equipo, marca, modelo, numero_serie, ubicacion_a_bordo, refrigerante) VALUES
(@t1, @emb2, 'Intercambiador de calor RSW', 'Alfa Laval', 'M10-BFM', 'AL-M10-30455', 'Sala de máquinas', 'R-507'),
(@t1, @emb2, 'Compresor de tornillo', 'Bitzer', 'HSN7471-75', 'BZ-7471-11820', 'Sala de máquinas', 'R-507');
INSERT INTO dbo.solicitud (id_tenant, id_cliente, id_representante, id_embarcacion, fecha_recepcion, canal, problema_reportado, urgencia)
VALUES (@t1, @cli2, @rep2, @emb2, '2026-11-20 08:40', 'Correo', 'Mantenimiento preventivo del sistema de RSW antes de la temporada.', 'Media');
SET @sol2 = SCOPE_IDENTITY();
INSERT INTO dbo.inspeccion (id_tenant, id_solicitud, id_empleado, fecha, observaciones, mediciones, alcance_inicial, costo)
VALUES (@t1, @sol2, @e_jefe, '2026-11-21',
        'Intercambiador de RSW con incrustaciones; válvula de expansión con desgaste; empaquetaduras resecas.',
        'Caudal RSW 38 m3/h; salto térmico 2.1 K; succión 2.4 bar',
        'Limpieza química del intercambiador, cambio de empaquetaduras y de válvula de expansión.',
        250.00);
SET @insp2 = SCOPE_IDENTITY();
INSERT INTO dbo.cotizacion (id_tenant, id_solicitud, numero, version, tipo, fecha_emision, moneda, subtotal, igv, total, plazo_dias, fecha_vigencia, condiciones, archivo_pdf, estado)
VALUES (@t1, @sol2, 'COT-2026-0052', 1, 'Principal', '2026-11-22', 'PEN', 0, 0, 0, 5, '2026-12-06',
        '50 % de adelanto, saldo contra entrega. Garantía de 60 días.', 'https://docs.keel.pe/friomarino/COT-2026-0052-v1.pdf', 'Enviada');
SET @cot4 = SCOPE_IDENTITY();
INSERT INTO dbo.detalle_cotizacion (id_tenant, id_cotizacion, id_articulo, concepto, descripcion, cantidad, unidad, precio_unitario, subtotal) VALUES
(@t1, @cot4, NULL,    'Mano de obra', 'Limpieza química del intercambiador y cambio de componentes', 16, 'hora', 85.00, 1360.00),
(@t1, @cot4, NULL,    'Material',     'Kit de empaquetaduras del intercambiador', 1, 'kit', 380.00, 380.00),
(@t1, @cot4, @a_valv, 'Repuesto',     'Válvula de expansión termostática Danfoss TES5', 1, 'unidad', 520.00, 520.00);
UPDATE c SET subtotal = d.s, igv = ROUND(d.s * 0.18, 2), total = d.s + ROUND(d.s * 0.18, 2)
FROM dbo.cotizacion c CROSS APPLY (SELECT SUM(subtotal) AS s FROM dbo.detalle_cotizacion WHERE id_cotizacion = c.id_cotizacion) d
WHERE c.id_cotizacion = @cot4;
UPDATE dbo.cotizacion SET estado = 'Aprobada', id_representante_aprueba = @rep2, fecha_aprobacion = '2026-11-23',
       evidencia_aprobacion = 'https://docs.keel.pe/friomarino/aprobacion-COT-2026-0052.png'
WHERE id_cotizacion = @cot4;
UPDATE dbo.solicitud SET estado = 'Aprobada' WHERE id_solicitud = @sol2;

INSERT INTO dbo.orden_servicio (id_tenant, id_cotizacion, id_embarcacion, id_jefe_tecnico, numero, fecha_apertura, estado)
VALUES (@t1, @cot4, @emb2, @e_jefe, 'OS-2026-0021', '2026-11-24', 'En ejecucion');
SET @os2 = SCOPE_IDENTITY();
INSERT INTO dbo.trabajo (id_tenant, id_orden, id_responsable, id_trabajo_previo, descripcion, especialidad, fecha_inicio_prevista, fecha_fin_prevista, fecha_inicio_real, fecha_fin_real, estado)
VALUES (@t1, @os2, @e_tec1, NULL, 'Limpieza química del intercambiador de RSW y cambio de empaquetaduras', 'Refrigeración', '2026-11-24', '2026-11-25', '2026-11-24', '2026-11-25', 'Terminado');
SET @tr3 = SCOPE_IDENTITY();
INSERT INTO dbo.trabajo (id_tenant, id_orden, id_responsable, id_trabajo_previo, descripcion, especialidad, fecha_inicio_prevista, fecha_fin_prevista, fecha_inicio_real, estado, motivo_espera)
VALUES (@t1, @os2, @e_tec2, @tr3, 'Cambio de válvula de expansión del circuito de RSW', 'Refrigeración', '2026-11-26', '2026-11-28', '2026-11-26', 'En espera',
        'Falta la válvula de expansión: el stock está comprometido y la compra al proveedor sigue pendiente.');
SET @tr4 = SCOPE_IDENTITY();
INSERT INTO dbo.participacion_trabajo (id_trabajo, id_empleado, id_tenant, funcion, horas_trabajadas) VALUES
(@tr3, @e_tec1, @t1, 'Responsable', 10.0),
(@tr3, @e_tec2, @t1, 'Apoyo', 6.0),
(@tr4, @e_tec2, @t1, 'Responsable', 2.5);
INSERT INTO dbo.avance_trabajo (id_tenant, id_trabajo, id_empleado, fecha_hora, descripcion, estado_reportado, porcentaje_avance) VALUES
(@t1, @tr3, @e_tec1, '2026-11-25 16:30', 'Intercambiador limpio y empaquetaduras nuevas; sin fugas.', 'Terminado', 100);
INSERT INTO dbo.avance_trabajo (id_tenant, id_trabajo, id_empleado, fecha_hora, descripcion, estado_reportado, porcentaje_avance)
VALUES (@t1, @tr4, @e_tec2, '2026-11-26 11:00', 'Línea aislada y válvula antigua retirada; se espera el repuesto.', 'En espera', 30);
SET @av3 = SCOPE_IDENTITY();
INSERT INTO dbo.prueba (id_tenant, id_trabajo, id_empleado, tipo_prueba, parametro, valor_medido, unidad, valor_minimo, valor_maximo, resultado, numero_intento, fecha)
VALUES (@t1, @tr3, @e_tec1, 'Prueba de caudal', 'Caudal de RSW tras la limpieza', 52.0, 'm3/h', 48.0, 60.0, 'Conforme', 1, '2026-11-25');
SET @pr4 = SCOPE_IDENTITY();

-- Compra de la válvula: queda Solicitada (sin ingreso todavía)
INSERT INTO dbo.orden_compra (id_tenant, id_proveedor, id_trabajo, id_empleado, fecha_pedido, total)
VALUES (@t1, @prov1, @tr4, @e_comp, '2026-11-26', 410.00);
SET @oc2 = SCOPE_IDENTITY();
INSERT INTO dbo.detalle_compra (id_tenant, id_compra, id_articulo, cantidad_pedida, precio_unitario) VALUES (@t1, @oc2, @a_valv, 1, 410.00);

INSERT INTO dbo.observacion_ssoma (id_tenant, id_orden, id_trabajo, id_responsable, fecha, momento, tipo, riesgo, descripcion, accion_requerida, estado)
VALUES (@t1, @os2, @tr4, @e_ssoma, '2026-11-26', 'Durante', 'Observacion', 'Caída a distinto nivel en la escotilla de la bodega',
        'Escotilla abierta sin baranda mientras se retiraba la válvula.', 'Instalar baranda provisional y señalizar antes de reanudar.', 'Abierta');
INSERT INTO dbo.evidencia (id_tenant, id_inspeccion, id_avance, id_prueba, id_observacion, tipo, archivo_url, descripcion, fecha) VALUES
(@t1, @insp2, NULL, NULL, NULL, 'Fotografia', 'https://files.keel.pe/friomarino/os21/insp-intercambiador.jpg', 'Incrustaciones en el intercambiador de RSW', '2026-11-21 09:45'),
(@t1, NULL, @av3, NULL, NULL, 'Fotografia', 'https://files.keel.pe/friomarino/os21/avance-30.jpg', 'Línea aislada a la espera de la válvula', '2026-11-26 11:05');

-- Adelanto verificado; el saldo sigue pendiente
INSERT INTO dbo.pago (id_tenant, id_orden, fecha, monto, moneda, medio_pago, numero_operacion, verificado, fecha_verificacion, tipo_comprobante, numero_comprobante)
SELECT @t1, @os2, '2026-11-24', ROUND(total * 0.5, 2), 'PEN', 'Deposito Bancario', 'DEP-55120987', 1, '2026-11-24', 'Factura', 'F001-000252'
FROM dbo.cotizacion WHERE id_cotizacion = @cot4;

-- ============================================================================
-- INQUILINO 2: datos mínimos y una orden abierta sin pagos
-- ============================================================================
EXEC sys.sp_set_session_context @key = N'id_tenant', @value = @t2;

DECLARE @b_cli INT, @b_rep INT, @b_emb INT, @b_jefe INT, @b_alm INT, @b_tec INT, @b_sol INT, @b_cot INT, @b_os INT, @b_tr INT, @b_a1 INT, @b_a2 INT;
INSERT INTO dbo.cliente (id_tenant, razon_social, ruc, direccion, telefono, correo)
VALUES (@t2, 'Pesquera Diamante S.A.', '20159473148', 'Av. Los Pescadores 310, Chimbote', '043-351000', 'chimbote@diamante.pe');
SET @b_cli = SCOPE_IDENTITY();
INSERT INTO dbo.representante (id_tenant, id_cliente, nombres, apellidos, cargo, telefono, correo, fecha_inicio)
VALUES (@t2, @b_cli, 'Hugo', 'Benites Paz', 'Jefe de Flota Norte', '943221100', 'hbenites@diamante.pe', '2026-02-01');
SET @b_rep = SCOPE_IDENTITY();
INSERT INTO dbo.embarcacion (id_tenant, id_cliente, nombre, matricula, tipo, puerto_base)
VALUES (@t2, @b_cli, 'E/P Diamante VII', 'CE-20311-PM', 'Pesquera de cerco', 'Chimbote');
SET @b_emb = SCOPE_IDENTITY();
INSERT INTO dbo.empleado (id_tenant, nombres, apellidos, dni, rol, especialidad, telefono) VALUES (@t2, 'Raúl', 'Gómez Arce', '40125896', 'Jefe Tecnico', 'Mecánica naval', '943000201'); SET @b_jefe = SCOPE_IDENTITY();
INSERT INTO dbo.empleado (id_tenant, nombres, apellidos, dni, rol, especialidad, telefono) VALUES (@t2, 'Silvia', 'Ochoa Ruiz', '41478523', 'Almacen', NULL, '943000202'); SET @b_alm = SCOPE_IDENTITY();
INSERT INTO dbo.empleado (id_tenant, nombres, apellidos, dni, rol, especialidad, telefono) VALUES (@t2, 'Jorge', 'Paredes Huamán', '45236987', 'Tecnico', 'Refrigeración', '943000203'); SET @b_tec = SCOPE_IDENTITY();

INSERT INTO dbo.articulo (id_tenant, codigo, descripcion, tipo, unidad, ubicacion, stock_minimo, precio_unitario) VALUES (@t2, 'REP-VET-01', 'Válvula de expansión termostática Danfoss TES5', 'Repuesto', 'unidad', 'Almacén 1', 1, 430.00); SET @b_a1 = SCOPE_IDENTITY();
INSERT INTO dbo.articulo (id_tenant, codigo, descripcion, tipo, unidad, ubicacion, stock_minimo, precio_unitario) VALUES (@t2, 'GAS-717-01', 'Refrigerante R-717 (amoniaco)', 'Gas', 'kg', 'Patio de gases', 50, 22.00); SET @b_a2 = SCOPE_IDENTITY();
INSERT INTO dbo.movimiento_almacen (id_tenant, id_articulo, id_empleado_entrega, tipo, cantidad, fecha, observacion) VALUES
(@t2, @b_a1, @b_alm, 'Ajuste entrada', 3,   '2026-11-02 08:00', 'Inventario inicial'),
(@t2, @b_a2, @b_alm, 'Ajuste entrada', 120, '2026-11-02 08:00', 'Inventario inicial');

INSERT INTO dbo.solicitud (id_tenant, id_cliente, id_representante, id_embarcacion, fecha_recepcion, canal, problema_reportado, urgencia, estado)
VALUES (@t2, @b_cli, @b_rep, @b_emb, '2026-11-18 07:30', 'Telefono', 'Fuga de amoniaco en el condensador.', 'Critica', 'Aprobada');
SET @b_sol = SCOPE_IDENTITY();
INSERT INTO dbo.cotizacion (id_tenant, id_solicitud, numero, version, tipo, fecha_emision, moneda, subtotal, igv, total, plazo_dias, fecha_vigencia, condiciones, estado, id_representante_aprueba, fecha_aprobacion)
VALUES (@t2, @b_sol, 'COT-2026-0041', 1, 'Principal', '2026-11-18', 'PEN', 2500.00, 450.00, 2950.00, 3, '2026-11-25', 'Pago a 15 días.', 'Aprobada', @b_rep, '2026-11-18');
SET @b_cot = SCOPE_IDENTITY();
INSERT INTO dbo.detalle_cotizacion (id_tenant, id_cotizacion, id_articulo, concepto, descripcion, cantidad, unidad, precio_unitario, subtotal)
VALUES (@t2, @b_cot, NULL, 'Mano de obra', 'Reparación de fuga en condensador', 1, 'servicio', 2500.00, 2500.00);
INSERT INTO dbo.orden_servicio (id_tenant, id_cotizacion, id_embarcacion, id_jefe_tecnico, numero, fecha_apertura, estado)
VALUES (@t2, @b_cot, @b_emb, @b_jefe, 'OS-2026-0018', '2026-11-19', 'En ejecucion');
SET @b_os = SCOPE_IDENTITY();
INSERT INTO dbo.trabajo (id_tenant, id_orden, id_responsable, descripcion, especialidad, fecha_inicio_prevista, fecha_fin_prevista, fecha_inicio_real, estado)
VALUES (@t2, @b_os, @b_tec, 'Soldadura del tubo del condensador y recarga de R-717', 'Refrigeración', '2026-11-19', '2026-11-21', '2026-11-19', 'En ejecucion');
SET @b_tr = SCOPE_IDENTITY();
INSERT INTO dbo.participacion_trabajo (id_trabajo, id_empleado, id_tenant, funcion, horas_trabajadas) VALUES (@b_tr, @b_tec, @t2, 'Responsable', 6.0);
INSERT INTO dbo.avance_trabajo (id_tenant, id_trabajo, id_empleado, fecha_hora, descripcion, estado_reportado, porcentaje_avance)
VALUES (@t2, @b_tr, @b_tec, '2026-11-20 17:00', 'Tubo del condensador soldado; falta la prueba de hermeticidad.', 'En ejecucion', 60);
INSERT INTO dbo.observacion_ssoma (id_tenant, id_orden, id_trabajo, id_responsable, fecha, momento, tipo, riesgo, descripcion, accion_requerida, estado)
VALUES (@t2, @b_os, @b_tr, @b_jefe, '2026-11-19', 'Antes', 'Control', 'Fuga de amoniaco R-717',
        'Detector de amoniaco calibrado y equipo de respiración autónoma junto al condensador.', 'Medir NH3 cada 30 minutos mientras dure la soldadura.', 'Abierta');
INSERT INTO dbo.movimiento_almacen (id_tenant, id_articulo, id_trabajo, id_empleado_entrega, id_empleado_recibe, tipo, cantidad, fecha, observacion)
VALUES (@t2, @b_a2, @b_tr, @b_alm, @b_tec, 'Salida', 40, '2026-11-20 09:00', 'Recarga de amoniaco');

EXEC sys.sp_set_session_context @key = N'id_tenant', @value = NULL;
COMMIT TRANSACTION;
GO
SET NOEXEC OFF;
GO
PRINT 'Carga de datos completada.';
GO
