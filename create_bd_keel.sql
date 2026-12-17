-- ============================================================================
-- SCRIPT DE CREACIÓN DE BASE DE DATOS FÍSICA: BD_Keel (MULTI-TENANT)
-- Startup: DALERST | Producto: Keel
-- Sistema de Gestión de Reparaciones y Mantenimiento de Embarcaciones
-- Estrategia: Shared Database, Shared Schema (id_tenant) + Row-Level Security
-- SGBD: Microsoft SQL Server 2025
-- ============================================================================

IF DB_ID('BD_Keel') IS NOT NULL
BEGIN
    ALTER DATABASE BD_Keel SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE BD_Keel;
END
GO

CREATE DATABASE BD_Keel
COLLATE Modern_Spanish_CI_AS;
GO

USE BD_Keel;
GO

-- Habilitar soporte de diagramas de base de datos en SSMS asignando dbo a sa
ALTER AUTHORIZATION ON DATABASE::BD_Keel TO sa;
GO

-- ============================================================================
-- 0. NÚCLEO MULTI-TENANT (ADMINISTRACIÓN SAAS): tenant
-- ============================================================================
CREATE TABLE dbo.tenant (
    id_tenant INT IDENTITY(1,1) NOT NULL,
    razon_social VARCHAR(150) NOT NULL,
    nombre_comercial VARCHAR(100) NOT NULL,
    ruc CHAR(11) NOT NULL,
    codigo_subdominio VARCHAR(50) NOT NULL,
    plan_suscripcion VARCHAR(30) NOT NULL DEFAULT 'Basico',
    correo_contacto VARCHAR(100) NOT NULL,
    telefono VARCHAR(20) NOT NULL,
    fecha_registro DATE NOT NULL DEFAULT CAST(SYSDATETIME() AS DATE),
    activo BIT NOT NULL DEFAULT 1,
    CONSTRAINT pk_tenant PRIMARY KEY CLUSTERED (id_tenant),
    CONSTRAINT uq_tenant_ruc UNIQUE (ruc),
    CONSTRAINT uq_tenant_subdominio UNIQUE (codigo_subdominio),
    CONSTRAINT chk_tenant_ruc CHECK (LEN(ruc) = 11 AND ruc NOT LIKE '%[^0-9]%'),
    CONSTRAINT chk_tenant_plan CHECK (plan_suscripcion IN ('Basico', 'Profesional', 'Empresarial'))
);
GO

-- ============================================================================
-- MÓDULO 1: CLIENTES, EMBARCACIONES Y SOLICITUDES DE SERVICIO
-- ============================================================================

-- 1. TABLA: cliente
CREATE TABLE dbo.cliente (
    id_cliente INT IDENTITY(1,1) NOT NULL,
    id_tenant INT NOT NULL,
    razon_social VARCHAR(150) NOT NULL,
    ruc CHAR(11) NOT NULL,
    direccion VARCHAR(200) NOT NULL,
    telefono VARCHAR(20) NOT NULL,
    correo VARCHAR(100) NOT NULL,
    CONSTRAINT pk_cliente PRIMARY KEY CLUSTERED (id_cliente),
    CONSTRAINT uq_cliente_tenant_ruc UNIQUE (id_tenant, ruc),
    -- Clave candidata (id_tenant, id_cliente): permite que las tablas hijas
    -- exijan que el cliente pertenezca al mismo inquilino que ellas.
    CONSTRAINT uq_cliente_tenant_id UNIQUE (id_tenant, id_cliente),
    CONSTRAINT fk_cliente_tenant FOREIGN KEY (id_tenant)
        REFERENCES dbo.tenant(id_tenant) ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT chk_cliente_ruc CHECK (LEN(ruc) = 11 AND ruc NOT LIKE '%[^0-9]%')
);
GO

-- 2. TABLA: representante
CREATE TABLE dbo.representante (
    id_representante INT IDENTITY(1,1) NOT NULL,
    id_tenant INT NOT NULL,
    id_cliente INT NOT NULL,
    nombres VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    cargo VARCHAR(100) NOT NULL,
    telefono VARCHAR(20) NOT NULL,
    correo VARCHAR(100) NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NULL,
    CONSTRAINT pk_representante PRIMARY KEY CLUSTERED (id_representante),
    -- Clave candidata (id_cliente, id_representante): la usa solicitud para exigir
    -- que el representante pertenezca al cliente de la solicitud.
    CONSTRAINT uq_representante_cliente UNIQUE (id_cliente, id_representante),
    CONSTRAINT fk_representante_tenant FOREIGN KEY (id_tenant)
        REFERENCES dbo.tenant(id_tenant) ON DELETE NO ACTION ON UPDATE NO ACTION,
    -- FK compuesta: el cliente representado debe ser del mismo inquilino.
    CONSTRAINT fk_representante_cliente FOREIGN KEY (id_tenant, id_cliente)
        REFERENCES dbo.cliente(id_tenant, id_cliente) ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT chk_representante_fechas CHECK (fecha_fin IS NULL OR fecha_fin >= fecha_inicio)
);
GO

-- 3. TABLA: embarcacion
CREATE TABLE dbo.embarcacion (
    id_embarcacion INT IDENTITY(1,1) NOT NULL,
    id_tenant INT NOT NULL,
    id_cliente INT NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    matricula VARCHAR(30) NOT NULL,
    tipo VARCHAR(50) NOT NULL,
    puerto_base VARCHAR(100) NOT NULL,
    CONSTRAINT pk_embarcacion PRIMARY KEY CLUSTERED (id_embarcacion),
    CONSTRAINT uq_embarcacion_tenant_matricula UNIQUE (id_tenant, matricula),
    -- Clave candidata (id_cliente, id_embarcacion): la usa solicitud para exigir
    -- que la embarcación pertenezca al cliente de la solicitud.
    CONSTRAINT uq_embarcacion_cliente UNIQUE (id_cliente, id_embarcacion),
    CONSTRAINT fk_embarcacion_tenant FOREIGN KEY (id_tenant)
        REFERENCES dbo.tenant(id_tenant) ON DELETE NO ACTION ON UPDATE NO ACTION,
    -- FK compuesta: el cliente propietario debe ser del mismo inquilino.
    CONSTRAINT fk_embarcacion_cliente FOREIGN KEY (id_tenant, id_cliente)
        REFERENCES dbo.cliente(id_tenant, id_cliente) ON DELETE NO ACTION ON UPDATE NO ACTION
);
GO

-- 4. TABLA: equipo
CREATE TABLE dbo.equipo (
    id_equipo INT IDENTITY(1,1) NOT NULL,
    id_tenant INT NOT NULL,
    id_embarcacion INT NOT NULL,
    tipo_equipo VARCHAR(100) NOT NULL,
    marca VARCHAR(100) NOT NULL,
    modelo VARCHAR(100) NOT NULL,
    numero_serie VARCHAR(100) NULL,
    ubicacion_a_bordo VARCHAR(150) NOT NULL,
    refrigerante VARCHAR(50) NOT NULL,
    CONSTRAINT pk_equipo PRIMARY KEY CLUSTERED (id_equipo),
    CONSTRAINT fk_equipo_tenant FOREIGN KEY (id_tenant)
        REFERENCES dbo.tenant(id_tenant) ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT fk_equipo_embarcacion FOREIGN KEY (id_embarcacion)
        REFERENCES dbo.embarcacion(id_embarcacion) ON DELETE NO ACTION ON UPDATE CASCADE
);
GO

-- 5. TABLA: empleado (pertenece al Módulo 3, creada aquí por dependencia de inspección)
CREATE TABLE dbo.empleado (
    id_empleado INT IDENTITY(1,1) NOT NULL,
    id_tenant INT NOT NULL,
    nombres VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    dni CHAR(8) NOT NULL,
    rol VARCHAR(50) NOT NULL,
    especialidad VARCHAR(100) NULL,
    telefono VARCHAR(20) NOT NULL,
    activo BIT NOT NULL DEFAULT 1,
    CONSTRAINT pk_empleado PRIMARY KEY CLUSTERED (id_empleado),
    CONSTRAINT uq_empleado_tenant_dni UNIQUE (id_tenant, dni),
    CONSTRAINT fk_empleado_tenant FOREIGN KEY (id_tenant)
        REFERENCES dbo.tenant(id_tenant) ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT chk_empleado_dni CHECK (LEN(dni) = 8 AND dni NOT LIKE '%[^0-9]%'),
    CONSTRAINT chk_empleado_rol CHECK (rol IN ('Operaciones', 'Jefe Tecnico', 'Tecnico', 'Almacen', 'Compras', 'SSOMA', 'Administracion'))
);
GO

-- 6. TABLA: solicitud
CREATE TABLE dbo.solicitud (
    id_solicitud INT IDENTITY(1,1) NOT NULL,
    id_tenant INT NOT NULL,
    id_cliente INT NOT NULL,
    id_representante INT NOT NULL,
    id_embarcacion INT NOT NULL,
    fecha_recepcion DATETIME2(0) NOT NULL DEFAULT SYSDATETIME(),
    canal VARCHAR(50) NOT NULL,
    problema_reportado VARCHAR(MAX) NOT NULL,
    urgencia VARCHAR(20) NOT NULL,
    estado VARCHAR(30) NOT NULL DEFAULT 'Recibida',
    CONSTRAINT pk_solicitud PRIMARY KEY CLUSTERED (id_solicitud),
    CONSTRAINT fk_solicitud_tenant FOREIGN KEY (id_tenant)
        REFERENCES dbo.tenant(id_tenant) ON DELETE NO ACTION ON UPDATE NO ACTION,
    -- Coherencia de la solicitud (observación de la EP): las tres FK son compuestas
    -- y comparten id_cliente, de modo que el motor rechaza un representante o una
    -- embarcación que pertenezcan a otro cliente, y un cliente de otro inquilino.
    CONSTRAINT fk_solicitud_cliente FOREIGN KEY (id_tenant, id_cliente)
        REFERENCES dbo.cliente(id_tenant, id_cliente) ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT fk_solicitud_representante FOREIGN KEY (id_cliente, id_representante)
        REFERENCES dbo.representante(id_cliente, id_representante) ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT fk_solicitud_embarcacion FOREIGN KEY (id_cliente, id_embarcacion)
        REFERENCES dbo.embarcacion(id_cliente, id_embarcacion) ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT chk_solicitud_canal CHECK (canal IN ('Correo', 'Telefono', 'Presencial', 'WhatsApp', 'Plataforma Web')),
    CONSTRAINT chk_solicitud_urgencia CHECK (urgencia IN ('Baja', 'Media', 'Alta', 'Critica')),
    CONSTRAINT chk_solicitud_estado CHECK (estado IN ('Recibida', 'Inspeccionada', 'Cotizada', 'Aprobada', 'Archivada'))
);
GO

-- 7. TABLA: inspeccion
CREATE TABLE dbo.inspeccion (
    id_inspeccion INT IDENTITY(1,1) NOT NULL,
    id_tenant INT NOT NULL,
    id_solicitud INT NOT NULL,
    id_empleado INT NOT NULL,
    fecha DATE NOT NULL,
    observaciones VARCHAR(MAX) NOT NULL,
    mediciones VARCHAR(MAX) NULL,
    alcance_inicial VARCHAR(MAX) NOT NULL,
    costo DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    CONSTRAINT pk_inspeccion PRIMARY KEY CLUSTERED (id_inspeccion),
    CONSTRAINT fk_inspeccion_tenant FOREIGN KEY (id_tenant)
        REFERENCES dbo.tenant(id_tenant) ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT fk_inspeccion_solicitud FOREIGN KEY (id_solicitud)
        REFERENCES dbo.solicitud(id_solicitud) ON DELETE NO ACTION ON UPDATE CASCADE,
    CONSTRAINT fk_inspeccion_empleado FOREIGN KEY (id_empleado)
        REFERENCES dbo.empleado(id_empleado) ON DELETE NO ACTION ON UPDATE CASCADE,
    CONSTRAINT chk_inspeccion_costo CHECK (costo >= 0)
);
GO

-- ============================================================================
-- MÓDULO 2: COMERCIALIZACIÓN Y PRESUPUESTOS
-- ============================================================================

-- 8. TABLA: articulo (pertenece al Módulo 4, creada aquí por referencia desde detalle_cotizacion)
CREATE TABLE dbo.articulo (
    id_articulo INT IDENTITY(1,1) NOT NULL,
    id_tenant INT NOT NULL,
    codigo VARCHAR(30) NOT NULL,
    descripcion VARCHAR(200) NOT NULL,
    tipo VARCHAR(50) NOT NULL,
    unidad VARCHAR(30) NOT NULL,
    ubicacion VARCHAR(100) NOT NULL,
    stock_actual DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    stock_minimo DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    precio_unitario DECIMAL(10,2) NOT NULL,
    CONSTRAINT pk_articulo PRIMARY KEY CLUSTERED (id_articulo),
    CONSTRAINT uq_articulo_tenant_codigo UNIQUE (id_tenant, codigo),
    CONSTRAINT fk_articulo_tenant FOREIGN KEY (id_tenant)
        REFERENCES dbo.tenant(id_tenant) ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT chk_articulo_tipo CHECK (tipo IN ('Repuesto', 'Material', 'Herramienta', 'Gas')),
    CONSTRAINT chk_articulo_stock_actual CHECK (stock_actual >= 0),
    CONSTRAINT chk_articulo_stock_minimo CHECK (stock_minimo >= 0),
    CONSTRAINT chk_articulo_precio CHECK (precio_unitario >= 0)
);
GO

-- 9. TABLA: cotizacion (pre-creación sin fk_cotizacion_orden para evitar ciclo)
CREATE TABLE dbo.cotizacion (
    id_cotizacion INT IDENTITY(1,1) NOT NULL,
    id_tenant INT NOT NULL,
    id_solicitud INT NOT NULL,
    id_orden INT NULL, -- Se referencia a orden_servicio más adelante
    id_representante_aprueba INT NULL,
    numero VARCHAR(30) NOT NULL,
    version INT NOT NULL DEFAULT 1,
    tipo VARCHAR(30) NOT NULL DEFAULT 'Principal',
    fecha_emision DATE NOT NULL,
    moneda CHAR(3) NOT NULL,
    subtotal DECIMAL(12,2) NOT NULL,
    igv DECIMAL(12,2) NOT NULL,
    total DECIMAL(12,2) NOT NULL,
    plazo_dias INT NOT NULL,
    fecha_vigencia DATE NOT NULL,
    condiciones VARCHAR(MAX) NOT NULL,
    archivo_pdf VARCHAR(255) NULL,
    estado VARCHAR(30) NOT NULL DEFAULT 'Borrador',
    fecha_aprobacion DATE NULL,
    evidencia_aprobacion VARCHAR(255) NULL,
    CONSTRAINT pk_cotizacion PRIMARY KEY CLUSTERED (id_cotizacion),
    CONSTRAINT uq_cotizacion_tenant_id UNIQUE (id_tenant, id_cotizacion),
    CONSTRAINT uq_cotizacion_tenant_num_ver UNIQUE (id_tenant, numero, version),
    CONSTRAINT fk_cotizacion_tenant FOREIGN KEY (id_tenant)
        REFERENCES dbo.tenant(id_tenant) ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT fk_cotizacion_solicitud FOREIGN KEY (id_solicitud)
        REFERENCES dbo.solicitud(id_solicitud) ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT fk_cotizacion_rep_aprueba FOREIGN KEY (id_representante_aprueba)
        REFERENCES dbo.representante(id_representante) ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT chk_cotizacion_version CHECK (version >= 1),
    CONSTRAINT chk_cotizacion_tipo CHECK (tipo IN ('Principal', 'Adicional')),
    CONSTRAINT chk_cotizacion_moneda CHECK (moneda IN ('PEN', 'USD')),
    CONSTRAINT chk_cotizacion_subtotal CHECK (subtotal >= 0),
    CONSTRAINT chk_cotizacion_igv CHECK (igv >= 0),
    CONSTRAINT chk_cotizacion_total CHECK (total >= 0),
    CONSTRAINT chk_cotizacion_plazo CHECK (plazo_dias > 0),
    CONSTRAINT chk_cotizacion_estado CHECK (estado IN ('Borrador', 'Enviada', 'Aprobada', 'Rechazada', 'Vencida', 'Archivada')),
    CONSTRAINT chk_cotizacion_aprobacion CHECK (
        estado <> 'Aprobada' OR (fecha_aprobacion IS NOT NULL AND id_representante_aprueba IS NOT NULL))
);
GO

-- TABLA: cotizacion_historial
CREATE TABLE dbo.cotizacion_historial (
    id_historial INT IDENTITY(1,1) NOT NULL,
    id_tenant INT NOT NULL,
    id_cotizacion INT NOT NULL,
    estado_anterior VARCHAR(30) NULL,
    estado_nuevo VARCHAR(30) NOT NULL,
    fecha_cambio DATETIME2(0) NOT NULL DEFAULT SYSDATETIME(),
    usuario VARCHAR(128) NOT NULL DEFAULT SUSER_SNAME(),
    CONSTRAINT pk_cotizacion_historial PRIMARY KEY CLUSTERED (id_historial),
    CONSTRAINT fk_cot_hist_tenant FOREIGN KEY (id_tenant) REFERENCES dbo.tenant(id_tenant),
    CONSTRAINT fk_cot_hist_cotizacion FOREIGN KEY (id_tenant, id_cotizacion)
        REFERENCES dbo.cotizacion(id_tenant, id_cotizacion),
    CONSTRAINT chk_cot_hist_estado_anterior
        CHECK (estado_anterior IN ('Borrador', 'Enviada', 'Aprobada', 'Rechazada', 'Vencida', 'Archivada')),
    CONSTRAINT chk_cot_hist_estado_nuevo
        CHECK (estado_nuevo IN ('Borrador', 'Enviada', 'Aprobada', 'Rechazada', 'Vencida', 'Archivada'))
);
GO

CREATE TRIGGER dbo.tr_cotizacion_historial
ON dbo.cotizacion
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    INSERT dbo.cotizacion_historial (id_tenant, id_cotizacion, estado_anterior, estado_nuevo)
    SELECT i.id_tenant, i.id_cotizacion, d.estado, i.estado
    FROM inserted i
    LEFT JOIN deleted d ON d.id_cotizacion = i.id_cotizacion
    WHERE d.id_cotizacion IS NULL OR d.estado <> i.estado;
END;
GO

-- 10. TABLA: detalle_cotizacion
CREATE TABLE dbo.detalle_cotizacion (
    id_detalle INT IDENTITY(1,1) NOT NULL,
    id_tenant INT NOT NULL,
    id_cotizacion INT NOT NULL,
    id_articulo INT NULL,
    concepto VARCHAR(50) NOT NULL,
    descripcion VARCHAR(255) NOT NULL,
    cantidad DECIMAL(10,2) NOT NULL,
    unidad VARCHAR(30) NOT NULL,
    precio_unitario DECIMAL(10,2) NOT NULL,
    subtotal DECIMAL(12,2) NOT NULL,
    CONSTRAINT pk_detalle_cotizacion PRIMARY KEY CLUSTERED (id_detalle),
    CONSTRAINT fk_det_cot_tenant FOREIGN KEY (id_tenant)
        REFERENCES dbo.tenant(id_tenant) ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT fk_det_cot_cotizacion FOREIGN KEY (id_cotizacion)
        REFERENCES dbo.cotizacion(id_cotizacion) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_det_cot_articulo FOREIGN KEY (id_articulo)
        REFERENCES dbo.articulo(id_articulo) ON DELETE NO ACTION ON UPDATE CASCADE,
    CONSTRAINT chk_det_cot_concepto CHECK (concepto IN ('Mano de obra', 'Repuesto', 'Material', 'Gas', 'Traslado', 'Otros')),
    CONSTRAINT chk_det_cot_cantidad CHECK (cantidad > 0),
    CONSTRAINT chk_det_cot_precio CHECK (precio_unitario >= 0),
    CONSTRAINT chk_det_cot_subtotal CHECK (subtotal >= 0)
);
GO

-- ============================================================================
-- MÓDULO 3: OPERACIONES TÉCNICAS Y EJECUCIÓN DE TRABAJOS
-- ============================================================================

-- 11. TABLA: orden_servicio
CREATE TABLE dbo.orden_servicio (
    id_orden INT IDENTITY(1,1) NOT NULL,
    id_tenant INT NOT NULL,
    id_cotizacion INT NOT NULL,
    id_embarcacion INT NOT NULL,
    id_jefe_tecnico INT NOT NULL,
    numero VARCHAR(30) NOT NULL,
    fecha_apertura DATE NOT NULL,
    fecha_cierre DATE NULL,
    estado VARCHAR(30) NOT NULL DEFAULT 'Abierta',
    condiciones_garantia VARCHAR(MAX) NULL,
    fecha_fin_garantia DATE NULL,
    CONSTRAINT pk_orden_servicio PRIMARY KEY CLUSTERED (id_orden),
    CONSTRAINT uq_orden_tenant_numero UNIQUE (id_tenant, numero),
    CONSTRAINT fk_orden_tenant FOREIGN KEY (id_tenant)
        REFERENCES dbo.tenant(id_tenant) ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT fk_orden_cotizacion FOREIGN KEY (id_cotizacion)
        REFERENCES dbo.cotizacion(id_cotizacion) ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT fk_orden_embarcacion FOREIGN KEY (id_embarcacion)
        REFERENCES dbo.embarcacion(id_embarcacion) ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT fk_orden_jefe_tecnico FOREIGN KEY (id_jefe_tecnico)
        REFERENCES dbo.empleado(id_empleado) ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT chk_orden_estado CHECK (estado IN ('Abierta', 'En ejecucion', 'En pruebas', 'Entregada', 'Pagada', 'Cerrada')),
    CONSTRAINT chk_orden_fechas CHECK (fecha_cierre IS NULL OR fecha_cierre >= fecha_apertura),
    -- Una orden cerrada siempre tiene fecha de cierre (el pago verificado lo exige tr_orden_servicio_cierre)
    CONSTRAINT chk_orden_cierre CHECK (estado <> 'Cerrada' OR fecha_cierre IS NOT NULL)
);
GO

-- Conectar id_orden en cotización (para cotizaciones de adicionales)
ALTER TABLE dbo.cotizacion
ADD CONSTRAINT fk_cotizacion_orden FOREIGN KEY (id_orden)
    REFERENCES dbo.orden_servicio(id_orden) ON DELETE NO ACTION ON UPDATE NO ACTION;
GO

-- 12. TABLA: trabajo
CREATE TABLE dbo.trabajo (
    id_trabajo INT IDENTITY(1,1) NOT NULL,
    id_tenant INT NOT NULL,
    id_orden INT NOT NULL,
    id_responsable INT NOT NULL,
    id_trabajo_previo INT NULL,
    descripcion VARCHAR(MAX) NOT NULL,
    especialidad VARCHAR(100) NOT NULL,
    fecha_inicio_prevista DATE NOT NULL,
    fecha_fin_prevista DATE NOT NULL,
    fecha_inicio_real DATE NULL,
    fecha_fin_real DATE NULL,
    estado VARCHAR(30) NOT NULL DEFAULT 'Pendiente',
    motivo_espera VARCHAR(255) NULL,
    CONSTRAINT pk_trabajo PRIMARY KEY CLUSTERED (id_trabajo),
    CONSTRAINT fk_trabajo_tenant FOREIGN KEY (id_tenant)
        REFERENCES dbo.tenant(id_tenant) ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT fk_trabajo_orden FOREIGN KEY (id_orden)
        REFERENCES dbo.orden_servicio(id_orden) ON DELETE NO ACTION ON UPDATE CASCADE,
    CONSTRAINT fk_trabajo_responsable FOREIGN KEY (id_responsable)
        REFERENCES dbo.empleado(id_empleado) ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT fk_trabajo_previo FOREIGN KEY (id_trabajo_previo)
        REFERENCES dbo.trabajo(id_trabajo) ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT chk_trabajo_estado CHECK (estado IN ('Pendiente', 'En ejecucion', 'En espera', 'En pruebas', 'Terminado')),
    CONSTRAINT chk_trabajo_fechas_previstas CHECK (fecha_fin_prevista >= fecha_inicio_prevista),
    CONSTRAINT chk_trabajo_fechas_reales CHECK (fecha_fin_real IS NULL OR fecha_inicio_real IS NULL OR fecha_fin_real >= fecha_inicio_real)
);
GO

-- 13. TABLA: participacion_trabajo
CREATE TABLE dbo.participacion_trabajo (
    id_trabajo INT NOT NULL,
    id_empleado INT NOT NULL,
    id_tenant INT NOT NULL,
    funcion VARCHAR(50) NOT NULL,
    horas_trabajadas DECIMAL(6,2) NOT NULL DEFAULT 0.00,
    CONSTRAINT pk_participacion_trabajo PRIMARY KEY CLUSTERED (id_trabajo, id_empleado),
    CONSTRAINT fk_part_trab_tenant FOREIGN KEY (id_tenant)
        REFERENCES dbo.tenant(id_tenant) ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT fk_part_trab_trabajo FOREIGN KEY (id_trabajo)
        REFERENCES dbo.trabajo(id_trabajo) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_part_trab_empleado FOREIGN KEY (id_empleado)
        REFERENCES dbo.empleado(id_empleado) ON DELETE NO ACTION ON UPDATE CASCADE,
    CONSTRAINT chk_part_trab_funcion CHECK (funcion IN ('Responsable', 'Apoyo')),
    CONSTRAINT chk_part_trab_horas CHECK (horas_trabajadas >= 0)
);
GO

-- 14. TABLA: avance_trabajo
CREATE TABLE dbo.avance_trabajo (
    id_avance INT IDENTITY(1,1) NOT NULL,
    id_tenant INT NOT NULL,
    id_trabajo INT NOT NULL,
    id_empleado INT NOT NULL,
    fecha_hora DATETIME2(0) NOT NULL DEFAULT SYSDATETIME(),
    descripcion VARCHAR(MAX) NOT NULL,
    estado_reportado VARCHAR(30) NOT NULL,
    porcentaje_avance DECIMAL(5,2) NOT NULL,
    CONSTRAINT pk_avance_trabajo PRIMARY KEY CLUSTERED (id_avance),
    CONSTRAINT fk_avance_tenant FOREIGN KEY (id_tenant)
        REFERENCES dbo.tenant(id_tenant) ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT fk_avance_trabajo FOREIGN KEY (id_trabajo)
        REFERENCES dbo.trabajo(id_trabajo) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_avance_empleado FOREIGN KEY (id_empleado)
        REFERENCES dbo.empleado(id_empleado) ON DELETE NO ACTION ON UPDATE CASCADE,
    CONSTRAINT chk_avance_porcentaje CHECK (porcentaje_avance BETWEEN 0 AND 100)
);
GO

-- ============================================================================
-- MÓDULO 4: LOGÍSTICA, ALMACÉN Y COMPRAS
-- ============================================================================

-- 15. TABLA: proveedor
CREATE TABLE dbo.proveedor (
    id_proveedor INT IDENTITY(1,1) NOT NULL,
    id_tenant INT NOT NULL,
    razon_social VARCHAR(150) NOT NULL,
    ruc CHAR(11) NOT NULL,
    contacto VARCHAR(100) NOT NULL,
    telefono VARCHAR(20) NOT NULL,
    correo VARCHAR(100) NOT NULL,
    CONSTRAINT pk_proveedor PRIMARY KEY CLUSTERED (id_proveedor),
    CONSTRAINT uq_proveedor_tenant_ruc UNIQUE (id_tenant, ruc),
    CONSTRAINT fk_proveedor_tenant FOREIGN KEY (id_tenant)
        REFERENCES dbo.tenant(id_tenant) ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT chk_proveedor_ruc CHECK (LEN(ruc) = 11 AND ruc NOT LIKE '%[^0-9]%')
);
GO

-- 16. TABLA: orden_compra
CREATE TABLE dbo.orden_compra (
    id_compra INT IDENTITY(1,1) NOT NULL,
    id_tenant INT NOT NULL,
    id_proveedor INT NOT NULL,
    id_trabajo INT NULL,
    id_empleado INT NOT NULL,
    fecha_pedido DATE NOT NULL,
    estado VARCHAR(30) NOT NULL DEFAULT 'Solicitada',
    total DECIMAL(12,2) NOT NULL DEFAULT 0.00,
    CONSTRAINT pk_orden_compra PRIMARY KEY CLUSTERED (id_compra),
    CONSTRAINT fk_compra_tenant FOREIGN KEY (id_tenant)
        REFERENCES dbo.tenant(id_tenant) ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT fk_compra_proveedor FOREIGN KEY (id_proveedor)
        REFERENCES dbo.proveedor(id_proveedor) ON DELETE NO ACTION ON UPDATE CASCADE,
    CONSTRAINT fk_compra_trabajo FOREIGN KEY (id_trabajo)
        REFERENCES dbo.trabajo(id_trabajo) ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT fk_compra_empleado FOREIGN KEY (id_empleado)
        REFERENCES dbo.empleado(id_empleado) ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT chk_compra_estado CHECK (estado IN ('Solicitada', 'Recibida parcialmente', 'Recibida', 'Anulada')),
    CONSTRAINT chk_compra_total CHECK (total >= 0)
);
GO

-- 17. TABLA: detalle_compra
CREATE TABLE dbo.detalle_compra (
    id_detalle_compra INT IDENTITY(1,1) NOT NULL,
    id_tenant INT NOT NULL,
    id_compra INT NOT NULL,
    id_articulo INT NOT NULL,
    cantidad_pedida DECIMAL(10,2) NOT NULL,
    cantidad_recibida DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    precio_unitario DECIMAL(10,2) NOT NULL,
    fecha_recepcion DATE NULL,
    condicion_recepcion VARCHAR(255) NULL,
    CONSTRAINT pk_detalle_compra PRIMARY KEY CLUSTERED (id_detalle_compra),
    CONSTRAINT fk_det_comp_tenant FOREIGN KEY (id_tenant)
        REFERENCES dbo.tenant(id_tenant) ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT fk_det_comp_compra FOREIGN KEY (id_compra)
        REFERENCES dbo.orden_compra(id_compra) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_det_comp_articulo FOREIGN KEY (id_articulo)
        REFERENCES dbo.articulo(id_articulo) ON DELETE NO ACTION ON UPDATE CASCADE,
    -- Clave candidata (id_detalle_compra, id_articulo): la usa movimiento_almacen para
    -- exigir que un ingreso sea del mismo artículo que la línea de compra.
    CONSTRAINT uq_det_comp_articulo UNIQUE (id_detalle_compra, id_articulo),
    CONSTRAINT chk_det_comp_cant_pedida CHECK (cantidad_pedida > 0),
    -- cantidad_recibida es derivada: la mantiene tr_movimiento_almacen_aplicar como la
    -- suma de los movimientos 'Ingreso' de la línea, y nunca puede superar lo pedido.
    CONSTRAINT chk_det_comp_cant_recibida CHECK (cantidad_recibida >= 0 AND cantidad_recibida <= cantidad_pedida),
    CONSTRAINT chk_det_comp_precio CHECK (precio_unitario >= 0)
);
GO

-- 18. TABLA: movimiento_almacen
CREATE TABLE dbo.movimiento_almacen (
    id_movimiento INT IDENTITY(1,1) NOT NULL,
    id_tenant INT NOT NULL,
    id_articulo INT NOT NULL,
    id_trabajo INT NULL,
    -- Observación de la EP: quien entrega y quien recibe se registran por separado.
    --   Salida / Prestamo : entrega = almacén,  recibe = técnico
    --   Devolucion        : entrega = técnico,  recibe = almacén
    --   Ingreso           : entrega = proveedor (identificado por id_detalle_compra), recibe = almacén
    --   Ajuste entrada/salida : solo el responsable del ajuste (en id_empleado_entrega)
    id_empleado_entrega INT NULL,
    id_empleado_recibe INT NULL,
    id_detalle_compra INT NULL,
    tipo VARCHAR(30) NOT NULL,
    cantidad DECIMAL(10,2) NOT NULL,
    fecha DATETIME2(0) NOT NULL DEFAULT SYSDATETIME(),
    fecha_devolucion_prevista DATE NULL,
    observacion VARCHAR(MAX) NULL,
    CONSTRAINT pk_movimiento_almacen PRIMARY KEY CLUSTERED (id_movimiento),
    CONSTRAINT fk_mov_tenant FOREIGN KEY (id_tenant)
        REFERENCES dbo.tenant(id_tenant) ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT fk_mov_articulo FOREIGN KEY (id_articulo)
        REFERENCES dbo.articulo(id_articulo) ON DELETE NO ACTION ON UPDATE CASCADE,
    CONSTRAINT fk_mov_trabajo FOREIGN KEY (id_trabajo)
        REFERENCES dbo.trabajo(id_trabajo) ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT fk_mov_empleado_entrega FOREIGN KEY (id_empleado_entrega)
        REFERENCES dbo.empleado(id_empleado) ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT fk_mov_empleado_recibe FOREIGN KEY (id_empleado_recibe)
        REFERENCES dbo.empleado(id_empleado) ON DELETE NO ACTION ON UPDATE NO ACTION,
    -- FK compuesta: un ingreso debe ser del mismo artículo que su línea de compra.
    CONSTRAINT fk_mov_det_compra FOREIGN KEY (id_detalle_compra, id_articulo)
        REFERENCES dbo.detalle_compra(id_detalle_compra, id_articulo) ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT chk_mov_tipo CHECK (tipo IN ('Salida', 'Devolucion', 'Prestamo', 'Ingreso', 'Ajuste entrada', 'Ajuste salida')),
    CONSTRAINT chk_mov_cantidad CHECK (cantidad > 0),
    -- Reglas de entrega/recepción por tipo de movimiento
    CONSTRAINT chk_mov_entrega_recibe CHECK (
        (tipo IN ('Salida', 'Prestamo', 'Devolucion')
            AND id_empleado_entrega IS NOT NULL AND id_empleado_recibe IS NOT NULL
            AND id_empleado_entrega <> id_empleado_recibe)
     OR (tipo = 'Ingreso'
            AND id_empleado_entrega IS NULL AND id_empleado_recibe IS NOT NULL)
     OR (tipo IN ('Ajuste entrada', 'Ajuste salida')
            AND id_empleado_entrega IS NOT NULL AND id_empleado_recibe IS NULL
            AND observacion IS NOT NULL)),
    -- Solo los ingresos se vinculan a una línea de compra, y todo ingreso la exige
    CONSTRAINT chk_mov_ingreso_compra CHECK (
        (tipo = 'Ingreso' AND id_detalle_compra IS NOT NULL)
     OR (tipo <> 'Ingreso' AND id_detalle_compra IS NULL)),
    -- Una salida a obra siempre indica el trabajo que consume el material
    CONSTRAINT chk_mov_salida_trabajo CHECK (tipo <> 'Salida' OR id_trabajo IS NOT NULL),
    -- Un préstamo de herramienta siempre fija la fecha prevista de devolución
    CONSTRAINT chk_mov_prestamo_fecha CHECK (tipo <> 'Prestamo' OR fecha_devolucion_prevista IS NOT NULL)
);
GO

-- ----------------------------------------------------------------------------
-- TRIGGER: tr_movimiento_almacen_aplicar
-- Mantiene en el motor la consistencia que pidió la EP entre el kardex y las
-- compras: (1) detalle_compra.cantidad_recibida = SUM(cantidad) de los ingresos
-- de esa línea (y la fecha de la última recepción); (2) orden_compra.estado pasa a
-- 'Recibida parcialmente' o 'Recibida' según lo recibido; (3) articulo.stock_actual
-- se actualiza con el signo de cada movimiento. Si un ingreso supera lo pedido o
-- una salida deja stock negativo, los CHECK de las tablas destino abortan la
-- transacción completa (el movimiento no queda registrado).
-- ----------------------------------------------------------------------------
CREATE TRIGGER dbo.tr_movimiento_almacen_aplicar
ON dbo.movimiento_almacen
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    SET NOCOUNT ON;

    -- (3) Stock: Ingreso, Devolucion y Ajuste entrada suman; Salida, Prestamo y Ajuste salida restan
    ;WITH delta AS (
        SELECT id_articulo,
               SUM(CASE WHEN tipo IN ('Ingreso', 'Devolucion', 'Ajuste entrada') THEN cantidad ELSE -cantidad END) AS d
        FROM inserted GROUP BY id_articulo
        UNION ALL
        SELECT id_articulo,
               -SUM(CASE WHEN tipo IN ('Ingreso', 'Devolucion', 'Ajuste entrada') THEN cantidad ELSE -cantidad END)
        FROM deleted GROUP BY id_articulo
    ), neto AS (
        SELECT id_articulo, SUM(d) AS d FROM delta GROUP BY id_articulo
    )
    UPDATE a SET stock_actual = a.stock_actual + n.d
    FROM dbo.articulo a JOIN neto n ON n.id_articulo = a.id_articulo
    WHERE n.d <> 0;

    -- (1) Cantidad recibida derivada de los ingresos de cada línea afectada
    ;WITH lineas AS (
        SELECT id_detalle_compra FROM inserted WHERE id_detalle_compra IS NOT NULL
        UNION
        SELECT id_detalle_compra FROM deleted WHERE id_detalle_compra IS NOT NULL
    )
    UPDATE dc
       SET cantidad_recibida = ISNULL(r.total, 0),
           fecha_recepcion   = r.ultima
    FROM dbo.detalle_compra dc
    JOIN lineas l ON l.id_detalle_compra = dc.id_detalle_compra
    OUTER APPLY (SELECT SUM(m.cantidad) AS total, CAST(MAX(m.fecha) AS DATE) AS ultima
                 FROM dbo.movimiento_almacen m
                 WHERE m.id_detalle_compra = dc.id_detalle_compra AND m.tipo = 'Ingreso') r;

    -- (2) Estado de las órdenes de compra afectadas (salvo las anuladas)
    ;WITH ordenes AS (
        SELECT DISTINCT dc.id_compra
        FROM dbo.detalle_compra dc
        WHERE dc.id_detalle_compra IN (SELECT id_detalle_compra FROM inserted
                                       UNION SELECT id_detalle_compra FROM deleted)
    )
    UPDATE oc
       SET estado = CASE
                      WHEN t.recibido = 0 THEN 'Solicitada'
                      WHEN t.recibido < t.pedido THEN 'Recibida parcialmente'
                      ELSE 'Recibida' END
    FROM dbo.orden_compra oc
    JOIN ordenes o ON o.id_compra = oc.id_compra
    CROSS APPLY (SELECT SUM(cantidad_pedida) AS pedido, SUM(cantidad_recibida) AS recibido
                 FROM dbo.detalle_compra WHERE id_compra = oc.id_compra) t
    WHERE oc.estado <> 'Anulada';
END;
GO

-- ----------------------------------------------------------------------------
-- TRIGGER: tr_detalle_compra_recibida
-- Impide editar a mano cantidad_recibida: debe coincidir siempre con la suma de
-- los movimientos 'Ingreso' de la línea (contraste exigido por la EP).
-- ----------------------------------------------------------------------------
CREATE TRIGGER dbo.tr_detalle_compra_recibida
ON dbo.detalle_compra
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (
        SELECT 1
        FROM inserted i
        OUTER APPLY (SELECT SUM(m.cantidad) AS total
                     FROM dbo.movimiento_almacen m
                     WHERE m.id_detalle_compra = i.id_detalle_compra AND m.tipo = 'Ingreso') r
        WHERE i.cantidad_recibida <> ISNULL(r.total, 0))
    BEGIN
        RAISERROR('detalle_compra.cantidad_recibida debe ser igual a la suma de los movimientos Ingreso de la linea; registre la recepcion en movimiento_almacen.', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END
END;
GO

-- ============================================================================
-- MÓDULO 5: CALIDAD, SEGURIDAD SSOMA, CIERRE Y FINANZAS
-- ============================================================================

-- 19. TABLA: prueba
CREATE TABLE dbo.prueba (
    id_prueba INT IDENTITY(1,1) NOT NULL,
    id_tenant INT NOT NULL,
    id_trabajo INT NOT NULL,
    id_empleado INT NOT NULL,
    tipo_prueba VARCHAR(100) NOT NULL,
    parametro VARCHAR(100) NOT NULL,
    valor_medido DECIMAL(10,2) NOT NULL,
    unidad VARCHAR(30) NOT NULL,
    valor_minimo DECIMAL(10,2) NOT NULL,
    valor_maximo DECIMAL(10,2) NOT NULL,
    resultado VARCHAR(20) NOT NULL,
    numero_intento INT NOT NULL DEFAULT 1,
    fecha DATE NOT NULL,
    CONSTRAINT pk_prueba PRIMARY KEY CLUSTERED (id_prueba),
    CONSTRAINT fk_prueba_tenant FOREIGN KEY (id_tenant)
        REFERENCES dbo.tenant(id_tenant) ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT fk_prueba_trabajo FOREIGN KEY (id_trabajo)
        REFERENCES dbo.trabajo(id_trabajo) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_prueba_empleado FOREIGN KEY (id_empleado)
        REFERENCES dbo.empleado(id_empleado) ON DELETE NO ACTION ON UPDATE CASCADE,
    CONSTRAINT chk_prueba_resultado CHECK (resultado IN ('Conforme', 'No conforme')),
    CONSTRAINT chk_prueba_intento CHECK (numero_intento >= 1),
    CONSTRAINT chk_prueba_rango CHECK (valor_minimo <= valor_maximo),
    CONSTRAINT chk_prueba_resultado_rango CHECK (
        (resultado = 'Conforme' AND valor_medido BETWEEN valor_minimo AND valor_maximo)
        OR (resultado = 'No conforme' AND (valor_medido < valor_minimo OR valor_medido > valor_maximo))
    )
);
GO

-- 20. TABLA: observacion_ssoma
CREATE TABLE dbo.observacion_ssoma (
    id_observacion INT IDENTITY(1,1) NOT NULL,
    id_tenant INT NOT NULL,
    id_orden INT NOT NULL,
    id_trabajo INT NULL,
    id_responsable INT NOT NULL,
    fecha DATE NOT NULL,
    momento VARCHAR(20) NOT NULL,
    tipo VARCHAR(30) NOT NULL,
    riesgo VARCHAR(150) NOT NULL,
    descripcion VARCHAR(MAX) NOT NULL,
    accion_requerida VARCHAR(MAX) NOT NULL,
    estado VARCHAR(20) NOT NULL DEFAULT 'Abierta',
    CONSTRAINT pk_observacion_ssoma PRIMARY KEY CLUSTERED (id_observacion),
    CONSTRAINT fk_ssoma_tenant FOREIGN KEY (id_tenant)
        REFERENCES dbo.tenant(id_tenant) ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT fk_ssoma_orden FOREIGN KEY (id_orden)
        REFERENCES dbo.orden_servicio(id_orden) ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT fk_ssoma_trabajo FOREIGN KEY (id_trabajo)
        REFERENCES dbo.trabajo(id_trabajo) ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT fk_ssoma_responsable FOREIGN KEY (id_responsable)
        REFERENCES dbo.empleado(id_empleado) ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT chk_ssoma_momento CHECK (momento IN ('Antes', 'Durante', 'Despues')),
    CONSTRAINT chk_ssoma_tipo CHECK (tipo IN ('Control', 'Observacion', 'Incidente')),
    CONSTRAINT chk_ssoma_estado CHECK (estado IN ('Abierta', 'Cerrada'))
);
GO

-- 21. TABLA: evidencia
CREATE TABLE dbo.evidencia (
    id_evidencia INT IDENTITY(1,1) NOT NULL,
    id_tenant INT NOT NULL,
    id_inspeccion INT NULL,
    id_avance INT NULL,
    id_prueba INT NULL,
    id_observacion INT NULL,
    tipo VARCHAR(30) NOT NULL,
    archivo_url VARCHAR(255) NOT NULL,
    descripcion VARCHAR(255) NOT NULL,
    fecha DATETIME2(0) NOT NULL DEFAULT SYSDATETIME(),
    CONSTRAINT pk_evidencia PRIMARY KEY CLUSTERED (id_evidencia),
    CONSTRAINT fk_evid_tenant FOREIGN KEY (id_tenant)
        REFERENCES dbo.tenant(id_tenant) ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT fk_evid_inspeccion FOREIGN KEY (id_inspeccion)
        REFERENCES dbo.inspeccion(id_inspeccion) ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT fk_evid_avance FOREIGN KEY (id_avance)
        REFERENCES dbo.avance_trabajo(id_avance) ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT fk_evid_prueba FOREIGN KEY (id_prueba)
        REFERENCES dbo.prueba(id_prueba) ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT fk_evid_observacion FOREIGN KEY (id_observacion)
        REFERENCES dbo.observacion_ssoma(id_observacion) ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT chk_evid_tipo CHECK (tipo IN ('Fotografia', 'Documento', 'Medicion')),
    -- Observación de la EP: una evidencia sin ningún vínculo queda huérfana.
    -- Se exige al menos un origen (inspección, avance, prueba u observación SSOMA).
    CONSTRAINT chk_evid_origen CHECK (
        id_inspeccion IS NOT NULL OR id_avance IS NOT NULL
        OR id_prueba IS NOT NULL OR id_observacion IS NOT NULL)
);
GO

-- 22. TABLA: informe_tecnico
CREATE TABLE dbo.informe_tecnico (
    id_informe INT IDENTITY(1,1) NOT NULL,
    id_tenant INT NOT NULL,
    id_orden INT NOT NULL,
    id_jefe_tecnico INT NOT NULL,
    fecha_emision DATE NOT NULL,
    problema_inicial VARCHAR(MAX) NOT NULL,
    diagnostico VARCHAR(MAX) NOT NULL,
    trabajos_realizados VARCHAR(MAX) NOT NULL,
    resultado_pruebas VARCHAR(MAX) NOT NULL,
    estado_conformidad VARCHAR(30) NOT NULL DEFAULT 'Pendiente',
    fecha_conformidad DATE NULL,
    medio_conformidad VARCHAR(50) NULL,
    CONSTRAINT pk_informe_tecnico PRIMARY KEY CLUSTERED (id_informe),
    CONSTRAINT fk_informe_tenant FOREIGN KEY (id_tenant)
        REFERENCES dbo.tenant(id_tenant) ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT fk_informe_orden FOREIGN KEY (id_orden)
        REFERENCES dbo.orden_servicio(id_orden) ON DELETE NO ACTION ON UPDATE CASCADE,
    CONSTRAINT fk_informe_jefe_tecnico FOREIGN KEY (id_jefe_tecnico)
        REFERENCES dbo.empleado(id_empleado) ON DELETE NO ACTION ON UPDATE CASCADE,
    CONSTRAINT chk_informe_conformidad CHECK (estado_conformidad IN ('Pendiente', 'Conforme', 'Con observaciones'))
);
GO

-- 23. TABLA: observacion_cliente
CREATE TABLE dbo.observacion_cliente (
    id_obs_cliente INT IDENTITY(1,1) NOT NULL,
    id_tenant INT NOT NULL,
    id_informe INT NOT NULL,
    descripcion VARCHAR(MAX) NOT NULL,
    fecha DATE NOT NULL,
    dentro_del_alcance BIT NOT NULL DEFAULT 1,
    estado VARCHAR(20) NOT NULL DEFAULT 'Pendiente',
    fecha_atencion DATE NULL,
    CONSTRAINT pk_observacion_cliente PRIMARY KEY CLUSTERED (id_obs_cliente),
    CONSTRAINT fk_obs_cliente_tenant FOREIGN KEY (id_tenant)
        REFERENCES dbo.tenant(id_tenant) ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT fk_obs_cliente_informe FOREIGN KEY (id_informe)
        REFERENCES dbo.informe_tecnico(id_informe) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT chk_obs_cliente_estado CHECK (estado IN ('Pendiente', 'Atendida'))
);
GO

-- 24. TABLA: pago
CREATE TABLE dbo.pago (
    id_pago INT IDENTITY(1,1) NOT NULL,
    id_tenant INT NOT NULL,
    id_orden INT NOT NULL,
    fecha DATE NOT NULL,
    monto DECIMAL(12,2) NOT NULL,
    moneda CHAR(3) NOT NULL,
    medio_pago VARCHAR(50) NOT NULL,
    numero_operacion VARCHAR(50) NOT NULL,
    verificado BIT NOT NULL DEFAULT 0,
    fecha_verificacion DATE NULL,
    tipo_comprobante VARCHAR(30) NOT NULL,
    numero_comprobante VARCHAR(30) NOT NULL,
    CONSTRAINT pk_pago PRIMARY KEY CLUSTERED (id_pago),
    CONSTRAINT fk_pago_tenant FOREIGN KEY (id_tenant)
        REFERENCES dbo.tenant(id_tenant) ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT fk_pago_orden FOREIGN KEY (id_orden)
        REFERENCES dbo.orden_servicio(id_orden) ON DELETE NO ACTION ON UPDATE CASCADE,
    CONSTRAINT chk_pago_monto CHECK (monto > 0),
    CONSTRAINT chk_pago_moneda CHECK (moneda IN ('PEN', 'USD')),
    CONSTRAINT chk_pago_medio CHECK (medio_pago IN ('Transferencia', 'Cheque', 'Efectivo', 'Tarjeta de Credito', 'Deposito Bancario')),
    CONSTRAINT chk_pago_comprobante CHECK (tipo_comprobante IN ('Factura', 'Boleta de Venta')),
    -- Un pago verificado registra cuándo lo confirmó administración
    CONSTRAINT chk_pago_verificacion CHECK (verificado = 0 OR fecha_verificacion IS NOT NULL)
);
GO

-- ----------------------------------------------------------------------------
-- TRIGGER: tr_orden_servicio_cierre
-- Regla de negocio (HU25): una orden solo pasa a 'Cerrada' cuando los pagos
-- verificados cubren el total de sus cotizaciones aprobadas (la principal y los
-- adicionales aprobados vinculados a la orden).
-- ----------------------------------------------------------------------------
CREATE TRIGGER dbo.tr_orden_servicio_cierre
ON dbo.orden_servicio
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (
        SELECT 1
        FROM inserted i
        CROSS APPLY (SELECT ISNULL(SUM(c.total), 0) AS aprobado
                     FROM dbo.cotizacion c
                     WHERE c.estado = 'Aprobada'
                       AND (c.id_cotizacion = i.id_cotizacion OR c.id_orden = i.id_orden)) t
        CROSS APPLY (SELECT ISNULL(SUM(p.monto), 0) AS pagado
                     FROM dbo.pago p
                     WHERE p.id_orden = i.id_orden AND p.verificado = 1) p
        WHERE i.estado = 'Cerrada' AND p.pagado < t.aprobado)
    BEGIN
        RAISERROR('No se puede cerrar la orden: los pagos verificados no cubren el total aprobado.', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END
END;
GO

-- ----------------------------------------------------------------------------
-- TRIGGER: tr_orden_servicio_cotizacion_aprobada
-- Regla de negocio RN14 (HU10): una orden de servicio se abre solo a partir de
-- una cotización aprobada. fk_orden_cotizacion exige que la cotización exista;
-- este trigger exige además que sea del mismo inquilino y esté en estado
-- 'Aprobada' al insertar la orden o al cambiar su cotización.
-- ----------------------------------------------------------------------------
CREATE TRIGGER dbo.tr_orden_servicio_cotizacion_aprobada
ON dbo.orden_servicio
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    IF NOT UPDATE(id_cotizacion) RETURN;

    IF EXISTS (
        SELECT 1
        FROM inserted i
        LEFT JOIN deleted d ON d.id_orden = i.id_orden
        WHERE (d.id_orden IS NULL OR d.id_cotizacion <> i.id_cotizacion)
          AND NOT EXISTS (SELECT 1 FROM dbo.cotizacion c
                          WHERE c.id_cotizacion = i.id_cotizacion
                            AND c.id_tenant = i.id_tenant
                            AND c.estado = 'Aprobada'))
    BEGIN
        RAISERROR('No se puede abrir la orden: su cotizacion no esta aprobada.', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END
END;
GO

-- ============================================================================
-- CREACIÓN DE ÍNDICES NO AGRUPADOS (NON-CLUSTERED) MULTI-TENANT
-- Todos los índices anteponen id_tenant para optimizar el filtrado RLS y JOINs
-- ============================================================================
CREATE NONCLUSTERED INDEX ix_representante_cliente ON dbo.representante(id_tenant, id_cliente);
CREATE NONCLUSTERED INDEX ix_embarcacion_cliente ON dbo.embarcacion(id_tenant, id_cliente);
CREATE NONCLUSTERED INDEX ix_equipo_embarcacion ON dbo.equipo(id_tenant, id_embarcacion);
CREATE NONCLUSTERED INDEX ix_solicitud_cliente ON dbo.solicitud(id_tenant, id_cliente);
CREATE NONCLUSTERED INDEX ix_solicitud_tenant_fecha ON dbo.solicitud(id_tenant, fecha_recepcion)
    INCLUDE (id_cliente);
CREATE NONCLUSTERED INDEX ix_solicitud_embarcacion ON dbo.solicitud(id_tenant, id_embarcacion);
CREATE NONCLUSTERED INDEX ix_inspeccion_solicitud ON dbo.inspeccion(id_tenant, id_solicitud);
CREATE NONCLUSTERED INDEX ix_cotizacion_solicitud ON dbo.cotizacion(id_tenant, id_solicitud);
CREATE NONCLUSTERED INDEX ix_cotizacion_orden ON dbo.cotizacion(id_tenant, id_orden);
CREATE NONCLUSTERED INDEX ix_cotizacion_historial_cot
    ON dbo.cotizacion_historial(id_tenant, id_cotizacion, fecha_cambio)
    INCLUDE (estado_anterior, estado_nuevo, usuario);
CREATE NONCLUSTERED INDEX ix_detalle_cot_cotizacion ON dbo.detalle_cotizacion(id_tenant, id_cotizacion);
CREATE NONCLUSTERED INDEX ix_orden_servicio_cotizacion ON dbo.orden_servicio(id_tenant, id_cotizacion);
CREATE NONCLUSTERED INDEX ix_orden_servicio_embarcacion ON dbo.orden_servicio(id_tenant, id_embarcacion);
CREATE NONCLUSTERED INDEX ix_trabajo_orden ON dbo.trabajo(id_tenant, id_orden);
CREATE NONCLUSTERED INDEX ix_trabajo_responsable ON dbo.trabajo(id_tenant, id_responsable);
-- INCLUDE: el reporte de carga (Q07) suma horas y cuenta funciones sin Key Lookup a la tabla.
CREATE NONCLUSTERED INDEX ix_participacion_empleado ON dbo.participacion_trabajo(id_tenant, id_empleado) INCLUDE (horas_trabajadas, funcion);
CREATE NONCLUSTERED INDEX ix_avance_trabajo ON dbo.avance_trabajo(id_tenant, id_trabajo);
CREATE NONCLUSTERED INDEX ix_orden_compra_proveedor ON dbo.orden_compra(id_tenant, id_proveedor);
CREATE NONCLUSTERED INDEX ix_detalle_compra_compra ON dbo.detalle_compra(id_tenant, id_compra);
CREATE NONCLUSTERED INDEX ix_movimiento_articulo ON dbo.movimiento_almacen(id_tenant, id_articulo);
CREATE NONCLUSTERED INDEX ix_movimiento_trabajo ON dbo.movimiento_almacen(id_tenant, id_trabajo);
CREATE NONCLUSTERED INDEX ix_movimiento_det_compra ON dbo.movimiento_almacen(id_tenant, id_detalle_compra);
CREATE NONCLUSTERED INDEX ix_prueba_trabajo ON dbo.prueba(id_tenant, id_trabajo);
CREATE NONCLUSTERED INDEX ix_ssoma_orden ON dbo.observacion_ssoma(id_tenant, id_orden);
CREATE NONCLUSTERED INDEX ix_evidencia_tenant ON dbo.evidencia(id_tenant);
CREATE NONCLUSTERED INDEX ix_informe_orden ON dbo.informe_tecnico(id_tenant, id_orden);
CREATE NONCLUSTERED INDEX ix_obs_cliente_informe ON dbo.observacion_cliente(id_tenant, id_informe);
CREATE NONCLUSTERED INDEX ix_pago_orden ON dbo.pago(id_tenant, id_orden);
GO

-- ============================================================================
-- SEGURIDAD A NIVEL DE FILAS (ROW-LEVEL SECURITY - RLS) PARA AISLAMIENTO
-- ============================================================================
CREATE SCHEMA seguridad;
GO

CREATE FUNCTION seguridad.fn_filtro_tenant(@id_tenant INT)
RETURNS TABLE
WITH SCHEMABINDING
AS
RETURN
    SELECT 1 AS fn_acceso_permitido
    WHERE @id_tenant = TRY_CAST(SESSION_CONTEXT(N'id_tenant') AS INT)
       OR (SESSION_CONTEXT(N'id_tenant') IS NULL AND IS_ROLEMEMBER('db_owner') = 1);
GO

CREATE SECURITY POLICY seguridad.politica_aislamiento_tenant
    ADD FILTER PREDICATE seguridad.fn_filtro_tenant(id_tenant) ON dbo.cliente,
    ADD BLOCK PREDICATE  seguridad.fn_filtro_tenant(id_tenant) ON dbo.cliente,
    ADD FILTER PREDICATE seguridad.fn_filtro_tenant(id_tenant) ON dbo.representante,
    ADD BLOCK PREDICATE  seguridad.fn_filtro_tenant(id_tenant) ON dbo.representante,
    ADD FILTER PREDICATE seguridad.fn_filtro_tenant(id_tenant) ON dbo.embarcacion,
    ADD BLOCK PREDICATE  seguridad.fn_filtro_tenant(id_tenant) ON dbo.embarcacion,
    ADD FILTER PREDICATE seguridad.fn_filtro_tenant(id_tenant) ON dbo.equipo,
    ADD BLOCK PREDICATE  seguridad.fn_filtro_tenant(id_tenant) ON dbo.equipo,
    ADD FILTER PREDICATE seguridad.fn_filtro_tenant(id_tenant) ON dbo.empleado,
    ADD BLOCK PREDICATE  seguridad.fn_filtro_tenant(id_tenant) ON dbo.empleado,
    ADD FILTER PREDICATE seguridad.fn_filtro_tenant(id_tenant) ON dbo.solicitud,
    ADD BLOCK PREDICATE  seguridad.fn_filtro_tenant(id_tenant) ON dbo.solicitud,
    ADD FILTER PREDICATE seguridad.fn_filtro_tenant(id_tenant) ON dbo.inspeccion,
    ADD BLOCK PREDICATE  seguridad.fn_filtro_tenant(id_tenant) ON dbo.inspeccion,
    ADD FILTER PREDICATE seguridad.fn_filtro_tenant(id_tenant) ON dbo.articulo,
    ADD BLOCK PREDICATE  seguridad.fn_filtro_tenant(id_tenant) ON dbo.articulo,
    ADD FILTER PREDICATE seguridad.fn_filtro_tenant(id_tenant) ON dbo.cotizacion,
    ADD BLOCK PREDICATE  seguridad.fn_filtro_tenant(id_tenant) ON dbo.cotizacion,
    ADD FILTER PREDICATE seguridad.fn_filtro_tenant(id_tenant) ON dbo.cotizacion_historial,
    ADD BLOCK PREDICATE  seguridad.fn_filtro_tenant(id_tenant) ON dbo.cotizacion_historial,
    ADD FILTER PREDICATE seguridad.fn_filtro_tenant(id_tenant) ON dbo.detalle_cotizacion,
    ADD BLOCK PREDICATE  seguridad.fn_filtro_tenant(id_tenant) ON dbo.detalle_cotizacion,
    ADD FILTER PREDICATE seguridad.fn_filtro_tenant(id_tenant) ON dbo.orden_servicio,
    ADD BLOCK PREDICATE  seguridad.fn_filtro_tenant(id_tenant) ON dbo.orden_servicio,
    ADD FILTER PREDICATE seguridad.fn_filtro_tenant(id_tenant) ON dbo.trabajo,
    ADD BLOCK PREDICATE  seguridad.fn_filtro_tenant(id_tenant) ON dbo.trabajo,
    ADD FILTER PREDICATE seguridad.fn_filtro_tenant(id_tenant) ON dbo.participacion_trabajo,
    ADD BLOCK PREDICATE  seguridad.fn_filtro_tenant(id_tenant) ON dbo.participacion_trabajo,
    ADD FILTER PREDICATE seguridad.fn_filtro_tenant(id_tenant) ON dbo.avance_trabajo,
    ADD BLOCK PREDICATE  seguridad.fn_filtro_tenant(id_tenant) ON dbo.avance_trabajo,
    ADD FILTER PREDICATE seguridad.fn_filtro_tenant(id_tenant) ON dbo.proveedor,
    ADD BLOCK PREDICATE  seguridad.fn_filtro_tenant(id_tenant) ON dbo.proveedor,
    ADD FILTER PREDICATE seguridad.fn_filtro_tenant(id_tenant) ON dbo.orden_compra,
    ADD BLOCK PREDICATE  seguridad.fn_filtro_tenant(id_tenant) ON dbo.orden_compra,
    ADD FILTER PREDICATE seguridad.fn_filtro_tenant(id_tenant) ON dbo.detalle_compra,
    ADD BLOCK PREDICATE  seguridad.fn_filtro_tenant(id_tenant) ON dbo.detalle_compra,
    ADD FILTER PREDICATE seguridad.fn_filtro_tenant(id_tenant) ON dbo.movimiento_almacen,
    ADD BLOCK PREDICATE  seguridad.fn_filtro_tenant(id_tenant) ON dbo.movimiento_almacen,
    ADD FILTER PREDICATE seguridad.fn_filtro_tenant(id_tenant) ON dbo.prueba,
    ADD BLOCK PREDICATE  seguridad.fn_filtro_tenant(id_tenant) ON dbo.prueba,
    ADD FILTER PREDICATE seguridad.fn_filtro_tenant(id_tenant) ON dbo.observacion_ssoma,
    ADD BLOCK PREDICATE  seguridad.fn_filtro_tenant(id_tenant) ON dbo.observacion_ssoma,
    ADD FILTER PREDICATE seguridad.fn_filtro_tenant(id_tenant) ON dbo.evidencia,
    ADD BLOCK PREDICATE  seguridad.fn_filtro_tenant(id_tenant) ON dbo.evidencia,
    ADD FILTER PREDICATE seguridad.fn_filtro_tenant(id_tenant) ON dbo.informe_tecnico,
    ADD BLOCK PREDICATE  seguridad.fn_filtro_tenant(id_tenant) ON dbo.informe_tecnico,
    ADD FILTER PREDICATE seguridad.fn_filtro_tenant(id_tenant) ON dbo.observacion_cliente,
    ADD BLOCK PREDICATE  seguridad.fn_filtro_tenant(id_tenant) ON dbo.observacion_cliente,
    ADD FILTER PREDICATE seguridad.fn_filtro_tenant(id_tenant) ON dbo.pago,
    ADD BLOCK PREDICATE  seguridad.fn_filtro_tenant(id_tenant) ON dbo.pago
WITH (STATE = ON);
GO
