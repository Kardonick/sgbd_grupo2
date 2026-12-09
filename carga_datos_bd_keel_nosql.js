// ============================================================================
// SCRIPT DE CARGA DE DATOS: BD_Keel_NoSQL
// Startup: DALERST | Producto: Keel (Multi-Tenant)
// Requisito previo: create_bd_keel_nosql.js (colecciones vacías).
//   mongosh --quiet carga_datos_bd_keel_nosql.js
//
// Los documentos describen el MISMO escenario que carga_datos_bd_keel.sql:
// cada *_sql apunta a la fila maestra de BD_Keel (SQL Server), con los ids
// que genera esa carga sobre una base recién creada.
//   Inquilino 1 (Frio Marino): OS-2026-0018 cerrada (E/P Polar IV) y
//                              OS-2026-0021 en curso (E/P Don Lucho II).
//   Inquilino 2 (Costa Norte): OS-2026-0018 en ejecución (E/P Diamante VII).
// Las fechas se registran con la zona horaria de Lima (-05:00).
// ============================================================================

const keelDb = db.getSiblingDB("BD_Keel_NoSQL");

const colecciones = ["inspecciones_tecnicas", "bitacoras_campo", "informes_tecnicos"];
colecciones.forEach((c) => {
  if (!keelDb.getCollectionNames().includes(c)) {
    throw new Error("Falta la colección " + c + ". Ejecute primero create_bd_keel_nosql.js.");
  }
  if (keelDb.getCollection(c).countDocuments({}) > 0) {
    throw new Error("La colección " + c + " ya tiene datos. Ejecute create_bd_keel_nosql.js para recrearla vacía.");
  }
});

const F = (s) => ISODate(s + ":00-05:00");   // fecha y hora de Lima
const i = (n) => NumberInt(n);

// Referencias extendidas que se repiten en varios documentos
const diamante = { id_cliente_sql: i(1), razon_social: "Pesquera Diamante S.A.", ruc: "20159473148" };
const bahia    = { id_cliente_sql: i(2), razon_social: "Pesquera Bahía Azul S.A.C.", ruc: "20548812307" };
const polar    = { id_embarcacion_sql: i(1), nombre: "E/P Polar IV", matricula: "CO-21458-PM", puerto_base: "Callao" };
const lucho    = { id_embarcacion_sql: i(2), nombre: "E/P Don Lucho II", matricula: "CE-18820-PM", puerto_base: "Chimbote" };
const carlos   = { id_empleado_sql: i(2), nombre_completo: "Carlos Mendoza Quispe" };
const luis     = { id_empleado_sql: i(3), nombre_completo: "Luis Huamán Torres" };
const miguel   = { id_empleado_sql: i(4), nombre_completo: "Miguel Paredes León" };
const elena    = "Elena Vargas Chávez";

// ============================================================================
// 1. inspecciones_tecnicas (una por fila de dbo.inspeccion)
// ============================================================================
const rInsp = keelDb.inspecciones_tecnicas.insertMany([
  {
    id_tenant: i(1),
    id_inspeccion_sql: i(1),
    id_solicitud_sql: i(1),
    fecha_inspeccion: F("2026-11-04T10:00"),
    cliente_resumen: diamante,
    embarcacion_resumen: polar,
    inspector: { ...carlos, especialidad: "Refrigeración industrial" },
    equipos_inspeccionados: [
      {
        id_equipo_sql: i(1),
        tipo_equipo: "Compresor de refrigeración",
        marca: "Mycom",
        modelo: "N6WB",
        ubicacion_a_bordo: "Sala de máquinas",
        estado_hallazgo: "Con observaciones",
        mediciones_tecnicas: [
          { parametro: "Presión de succión", valor: 1.8, unidad: "bar", rango_normal: "2.0 a 3.0 bar", dentro_de_rango: false },
          { parametro: "Presión de descarga", valor: 17.5, unidad: "bar", rango_normal: "14 a 18 bar", dentro_de_rango: true },
          { parametro: "Sobrecalentamiento", valor: 14, unidad: "K", rango_normal: "5 a 8 K", dentro_de_rango: false }
        ]
      },
      {
        id_equipo_sql: i(2),
        tipo_equipo: "Evaporador de bodega",
        marca: "Güntner",
        modelo: "GACC RX 050",
        ubicacion_a_bordo: "Bodega frigorífica de proa",
        estado_hallazgo: "Critico",
        mediciones_tecnicas: [
          { parametro: "Temperatura de bodega", valor: 2.3, unidad: "°C", rango_normal: "-2.0 a -0.5 °C", dentro_de_rango: false },
          { parametro: "Diferencia de temperatura del aire", valor: 9.5, unidad: "K", rango_normal: "6 a 8 K", dentro_de_rango: false }
        ]
      }
    ],
    observaciones_generales: "Válvula de expansión con sobrecalentamiento inestable; filtro secador saturado; carga de refrigerante baja.",
    alcance_recomendado: [
      "Cambio de válvula de expansión y filtro secador",
      "Vacío y recarga de R-507",
      "Pruebas de presión y temperatura"
    ],
    costo_inspeccion: { monto: 350.0, moneda: "PEN" },
    evidencias: [
      {
        tipo: "Fotografia",
        archivo_url: "https://files.keel.pe/friomarino/os18/insp-valvula.jpg",
        descripcion: "Válvula de expansión con escarcha irregular",
        fecha_captura: F("2026-11-04T10:30")
      }
    ]
  },
  {
    id_tenant: i(1),
    id_inspeccion_sql: i(2),
    id_solicitud_sql: i(2),
    fecha_inspeccion: F("2026-11-21T09:30"),
    cliente_resumen: bahia,
    embarcacion_resumen: lucho,
    inspector: { ...carlos, especialidad: "Refrigeración industrial" },
    equipos_inspeccionados: [
      {
        id_equipo_sql: i(3),
        tipo_equipo: "Intercambiador de calor RSW",
        marca: "Alfa Laval",
        modelo: "M10-BFM",
        ubicacion_a_bordo: "Sala de máquinas",
        estado_hallazgo: "Con observaciones",
        mediciones_tecnicas: [
          { parametro: "Caudal de RSW", valor: 38, unidad: "m3/h", rango_normal: "48 a 60 m3/h", dentro_de_rango: false },
          { parametro: "Salto térmico del agua", valor: 2.1, unidad: "K", rango_normal: "3 a 5 K", dentro_de_rango: false }
        ]
      },
      {
        id_equipo_sql: i(4),
        tipo_equipo: "Compresor de tornillo",
        marca: "Bitzer",
        modelo: "HSN7471-75",
        ubicacion_a_bordo: "Sala de máquinas",
        estado_hallazgo: "Operativo",
        mediciones_tecnicas: [
          { parametro: "Presión de succión", valor: 2.4, unidad: "bar", rango_normal: "2.0 a 3.0 bar", dentro_de_rango: true },
          { parametro: "Temperatura de aceite", valor: 58, unidad: "°C", rango_normal: "40 a 70 °C", dentro_de_rango: true }
        ]
      }
    ],
    observaciones_generales: "Intercambiador de RSW con incrustaciones; válvula de expansión con desgaste; empaquetaduras resecas.",
    alcance_recomendado: [
      "Limpieza química del intercambiador",
      "Cambio de empaquetaduras",
      "Cambio de válvula de expansión"
    ],
    costo_inspeccion: { monto: 250.0, moneda: "PEN" },
    evidencias: [
      {
        tipo: "Fotografia",
        archivo_url: "https://files.keel.pe/friomarino/os21/insp-intercambiador.jpg",
        descripcion: "Incrustaciones en el intercambiador de RSW",
        fecha_captura: F("2026-11-21T09:45")
      }
    ]
  }
]);

// ============================================================================
// 2. bitacoras_campo (una por fila de dbo.trabajo)
// ============================================================================
const rBit = keelDb.bitacoras_campo.insertMany([
  {
    id_tenant: i(1),
    id_orden_sql: i(1),
    numero_orden: "OS-2026-0018",
    id_trabajo_sql: i(1),
    especialidad: "Refrigeración",
    responsable: luis,
    estado_actual: "Terminado",
    porcentaje_avance_actual: 100,
    registros_avance: [
      {
        fecha_hora: F("2026-11-07T17:30"), id_empleado_sql: i(3), tecnico: "Luis Huamán Torres",
        descripcion: "Recuperación del refrigerante y desmontaje de la válvula dañada.",
        estado_reportado: "En ejecucion", porcentaje_avance: 40,
        ubicacion_muelle: "Muelle del Callao, amarradero 4", fotos_urls: []
      },
      {
        fecha_hora: F("2026-11-09T17:00"), id_empleado_sql: i(3), tecnico: "Luis Huamán Torres",
        descripcion: "Válvula y filtros instalados; uniones soldadas y aisladas.",
        estado_reportado: "Terminado", porcentaje_avance: 100,
        ubicacion_muelle: "Muelle del Callao, amarradero 4",
        fotos_urls: ["https://files.keel.pe/friomarino/os18/avance-100.jpg"]
      }
    ],
    controles_ssoma: [
      {
        fecha: F("2026-11-07T07:45"), momento: "Antes", tipo: "Control",
        riesgo: "Fuga de refrigerante en espacio confinado",
        checklist_dinamico: { ventilacion_forzada_activa: true, detector_gases_calibrado: true, oxigeno_pct: 20.8, vigia_asignado: true },
        accion_requerida: "Mantener ventilación y detector durante toda la tarea.",
        estado: "Cerrada", responsable_ssoma: elena
      }
    ],
    pruebas_tecnicas: [],
    ultima_actualizacion: F("2026-11-09T17:00")
  },
  {
    id_tenant: i(1),
    id_orden_sql: i(1),
    numero_orden: "OS-2026-0018",
    id_trabajo_sql: i(2),
    especialidad: "Refrigeración",
    responsable: miguel,
    estado_actual: "Terminado",
    porcentaje_avance_actual: 100,
    registros_avance: [
      {
        fecha_hora: F("2026-11-12T18:00"), id_empleado_sql: i(4), tecnico: "Miguel Paredes León",
        descripcion: "Vacío, recarga de 22 kg de R-507 y cambio de aceite; pruebas conformes en el segundo intento.",
        estado_reportado: "Terminado", porcentaje_avance: 100,
        ubicacion_muelle: "Muelle del Callao, amarradero 4", fotos_urls: []
      }
    ],
    controles_ssoma: [
      {
        fecha: F("2026-11-10T10:15"), momento: "Durante", tipo: "Observacion",
        riesgo: "Quemaduras por contacto con gas a baja temperatura",
        checklist_dinamico: { guantes_criogenicos: false, careta_facial: true, cilindro_asegurado: true },
        accion_requerida: "Uso obligatorio de guantes criogénicos y careta.",
        estado: "Cerrada", responsable_ssoma: elena
      }
    ],
    pruebas_tecnicas: [
      {
        numero_intento: i(1), fecha: F("2026-11-11T18:00"), tipo_prueba: "Prueba de temperatura",
        parametro: "Temperatura de bodega a las 6 h", valor_medido: 0.8, unidad: "°C",
        valor_minimo: -2.0, valor_maximo: -0.5, resultado: "No conforme", tecnico_prueba: "Miguel Paredes León"
      },
      {
        numero_intento: i(2), fecha: F("2026-11-12T18:00"), tipo_prueba: "Prueba de temperatura",
        parametro: "Temperatura de bodega a las 6 h", valor_medido: -1.2, unidad: "°C",
        valor_minimo: -2.0, valor_maximo: -0.5, resultado: "Conforme", tecnico_prueba: "Miguel Paredes León"
      },
      {
        numero_intento: i(1), fecha: F("2026-11-12T12:00"), tipo_prueba: "Prueba de presión",
        parametro: "Presión de descarga", valor_medido: 16.2, unidad: "bar",
        valor_minimo: 14.0, valor_maximo: 18.0, resultado: "Conforme", tecnico_prueba: "Miguel Paredes León"
      }
    ],
    ultima_actualizacion: F("2026-11-12T18:00")
  },
  {
    id_tenant: i(1),
    id_orden_sql: i(2),
    numero_orden: "OS-2026-0021",
    id_trabajo_sql: i(3),
    especialidad: "Refrigeración",
    responsable: luis,
    estado_actual: "Terminado",
    porcentaje_avance_actual: 100,
    registros_avance: [
      {
        fecha_hora: F("2026-11-25T16:30"), id_empleado_sql: i(3), tecnico: "Luis Huamán Torres",
        descripcion: "Intercambiador limpio y empaquetaduras nuevas; sin fugas.",
        estado_reportado: "Terminado", porcentaje_avance: 100,
        ubicacion_muelle: "Muelle de Chimbote, zona de reparaciones", fotos_urls: []
      }
    ],
    controles_ssoma: [],
    pruebas_tecnicas: [
      {
        numero_intento: i(1), fecha: F("2026-11-25T17:00"), tipo_prueba: "Prueba de caudal",
        parametro: "Caudal de RSW tras la limpieza", valor_medido: 52.0, unidad: "m3/h",
        valor_minimo: 48.0, valor_maximo: 60.0, resultado: "Conforme", tecnico_prueba: "Luis Huamán Torres"
      }
    ],
    ultima_actualizacion: F("2026-11-25T17:00")
  },
  {
    id_tenant: i(1),
    id_orden_sql: i(2),
    numero_orden: "OS-2026-0021",
    id_trabajo_sql: i(4),
    especialidad: "Refrigeración",
    responsable: miguel,
    estado_actual: "En espera",
    porcentaje_avance_actual: 30,
    registros_avance: [
      {
        fecha_hora: F("2026-11-26T11:00"), id_empleado_sql: i(4), tecnico: "Miguel Paredes León",
        descripcion: "Línea aislada y válvula antigua retirada; se espera el repuesto.",
        estado_reportado: "En espera", porcentaje_avance: 30,
        ubicacion_muelle: "Muelle de Chimbote, zona de reparaciones",
        fotos_urls: ["https://files.keel.pe/friomarino/os21/avance-30.jpg"]
      }
    ],
    controles_ssoma: [
      {
        fecha: F("2026-11-26T09:20"), momento: "Durante", tipo: "Observacion",
        riesgo: "Caída a distinto nivel en la escotilla de la bodega",
        checklist_dinamico: { baranda_instalada: false, senalizacion_colocada: false, arnes_disponible: true },
        accion_requerida: "Instalar baranda provisional y señalizar antes de reanudar.",
        estado: "Abierta", responsable_ssoma: elena
      }
    ],
    pruebas_tecnicas: [],
    ultima_actualizacion: F("2026-11-26T11:00")
  },
  {
    id_tenant: i(2),
    id_orden_sql: i(3),
    numero_orden: "OS-2026-0018",
    id_trabajo_sql: i(5),
    especialidad: "Refrigeración",
    responsable: { id_empleado_sql: i(11), nombre_completo: "Jorge Paredes Huamán" },
    estado_actual: "En ejecucion",
    porcentaje_avance_actual: 60,
    registros_avance: [
      {
        fecha_hora: F("2026-11-20T17:00"), id_empleado_sql: i(11), tecnico: "Jorge Paredes Huamán",
        descripcion: "Tubo del condensador soldado; falta la prueba de hermeticidad.",
        estado_reportado: "En ejecucion", porcentaje_avance: 60,
        ubicacion_muelle: "Muelle de Chimbote, astillero Costa Norte", fotos_urls: []
      }
    ],
    controles_ssoma: [
      {
        fecha: F("2026-11-19T08:00"), momento: "Antes", tipo: "Control",
        riesgo: "Fuga de amoniaco R-717",
        checklist_dinamico: { detector_amoniaco_calibrado: true, equipo_respiracion_autonoma: true, nh3_ppm_inicial: 0, plan_evacuacion_difundido: true },
        accion_requerida: "Medir NH3 cada 30 minutos mientras dure la soldadura.",
        estado: "Abierta", responsable_ssoma: "Raúl Gómez Arce"
      }
    ],
    pruebas_tecnicas: [],
    ultima_actualizacion: F("2026-11-20T17:00")
  }
]);

// ============================================================================
// 3. informes_tecnicos (uno por fila de dbo.informe_tecnico)
// ============================================================================
const rInf = keelDb.informes_tecnicos.insertMany([
  {
    id_tenant: i(1),
    id_informe_sql: i(1),
    id_orden_sql: i(1),
    numero_orden: "OS-2026-0018",
    fecha_emision: F("2026-11-13T09:00"),
    cliente_nave: { id_cliente_sql: i(1), razon_social: "Pesquera Diamante S.A.", embarcacion: "E/P Polar IV", matricula: "CO-21458-PM" },
    jefe_tecnico: carlos,
    resumen_ejecutivo: {
      problema_inicial: "La bodega de proa no bajaba de 2 °C.",
      diagnostico: "Válvula de expansión defectuosa, filtro secador saturado y carga de refrigerante insuficiente.",
      recomendaciones_preventivas: [
        "Cambiar el filtro secador cada temporada de pesca",
        "Revisar el sobrecalentamiento antes de zarpar"
      ]
    },
    subset_trabajos_resumen: [
      { id_trabajo_sql: i(1), descripcion: "Cambio de válvula de expansión y filtro secador del circuito de bodega de proa", especialidad: "Refrigeración", estado: "Terminado" },
      { id_trabajo_sql: i(2), descripcion: "Vacío, recarga de R-507, cambio de aceite y pruebas de presión y temperatura", especialidad: "Refrigeración", estado: "Terminado" }
    ],
    subset_materiales_principales: [
      { codigo_articulo: "REP-VET-01", descripcion: "Válvula de expansión termostática Danfoss TES5", cantidad: 1, unidad: "unidad" },
      { codigo_articulo: "REP-FSD-02", descripcion: "Filtro secador DML 165", cantidad: 2, unidad: "unidad" },
      { codigo_articulo: "MAT-ACE-01", descripcion: "Aceite POE para refrigeración", cantidad: 2, unidad: "galón" },
      { codigo_articulo: "GAS-507-01", descripcion: "Refrigerante R-507", cantidad: 22, unidad: "kg" }
    ],
    subset_pruebas_validadas: [
      { tipo_prueba: "Prueba de temperatura", parametro: "Temperatura de bodega a las 6 h", valor_medido: -1.2, unidad: "°C", resultado: "Conforme" },
      { tipo_prueba: "Prueba de presión", parametro: "Presión de descarga", valor_medido: 16.2, unidad: "bar", resultado: "Conforme" }
    ],
    observaciones_cliente: [
      {
        fecha: F("2026-11-13T15:00"),
        descripcion: "Solicita adjuntar la curva de temperatura de las 6 horas de prueba.",
        dentro_del_alcance: true,
        estado: "Atendida",
        fecha_atencion: F("2026-11-14T10:00")
      }
    ],
    conformidad: {
      estado: "Conforme",
      fecha_conformidad: F("2026-11-14T16:00"),
      medio: "Correo",
      representante_aprueba: "Ricardo Salazar Vega"
    }
  }
]);

print("Carga de BD_Keel_NoSQL completada:");
print("  inspecciones_tecnicas: " + Object.keys(rInsp.insertedIds).length + " documentos");
print("  bitacoras_campo:       " + Object.keys(rBit.insertedIds).length + " documentos");
print("  informes_tecnicos:     " + Object.keys(rInf.insertedIds).length + " documentos");
