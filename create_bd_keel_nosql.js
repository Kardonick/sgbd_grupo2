// ============================================================================
// SCRIPT DE CREACIÓN Y CARGA DE BASE DE DATOS NO RELACIONAL: BD_Keel_NoSQL
// Startup: DALERST | Producto: Keel (Multi-Tenant)
// SGBD: MongoDB Server (ejecutable desde mongosh o MongoDB Compass Shell)
// ============================================================================

const keelDb = db.getSiblingDB("BD_Keel_NoSQL");

// Limpiar colecciones previas si existen (idempotente para pruebas)
["inspecciones_tecnicas", "bitacoras_campo", "informes_tecnicos"].forEach((col) => {
  if (keelDb.getCollectionNames().includes(col)) {
    keelDb.getCollection(col).drop();
  }
});

// ============================================================================
// 1. COLECCIÓN: inspecciones_tecnicas
// ============================================================================
keelDb.createCollection("inspecciones_tecnicas", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: [
        "id_tenant",
        "id_inspeccion_sql",
        "id_solicitud_sql",
        "fecha_inspeccion",
        "cliente_resumen",
        "embarcacion_resumen",
        "inspector",
        "equipos_inspeccionados",
        "observaciones_generales",
        "costo_inspeccion"
      ],
      additionalProperties: false,
      properties: {
        _id: { bsonType: "objectId" },
        id_tenant: { bsonType: "int", minimum: 1 },
        id_inspeccion_sql: { bsonType: "int", minimum: 1 },
        id_solicitud_sql: { bsonType: "int", minimum: 1 },
        fecha_inspeccion: { bsonType: "date" },
        cliente_resumen: {
          bsonType: "object",
          required: ["id_cliente_sql", "razon_social", "ruc"],
          additionalProperties: false,
          properties: {
            id_cliente_sql: { bsonType: "int", minimum: 1 },
            razon_social: { bsonType: "string", minLength: 2, maxLength: 150 },
            ruc: { bsonType: "string", pattern: "^[0-9]{11}$" }
          }
        },
        embarcacion_resumen: {
          bsonType: "object",
          required: ["id_embarcacion_sql", "nombre", "matricula", "puerto_base"],
          additionalProperties: false,
          properties: {
            id_embarcacion_sql: { bsonType: "int", minimum: 1 },
            nombre: { bsonType: "string", minLength: 2, maxLength: 100 },
            matricula: { bsonType: "string", minLength: 3, maxLength: 30 },
            puerto_base: { bsonType: "string", minLength: 2, maxLength: 100 }
          }
        },
        inspector: {
          bsonType: "object",
          required: ["id_empleado_sql", "nombre_completo"],
          additionalProperties: false,
          properties: {
            id_empleado_sql: { bsonType: "int", minimum: 1 },
            nombre_completo: { bsonType: "string", minLength: 3, maxLength: 200 },
            especialidad: { bsonType: "string", maxLength: 100 }
          }
        },
        equipos_inspeccionados: {
          bsonType: "array",
          minItems: 1,
          items: {
            bsonType: "object",
            required: ["id_equipo_sql", "tipo_equipo", "estado_hallazgo", "mediciones_tecnicas"],
            properties: {
              id_equipo_sql: { bsonType: "int", minimum: 1 },
              tipo_equipo: { bsonType: "string", minLength: 2, maxLength: 100 },
              marca: { bsonType: "string", maxLength: 100 },
              modelo: { bsonType: "string", maxLength: 100 },
              ubicacion_a_bordo: { bsonType: "string", maxLength: 150 },
              estado_hallazgo: { enum: ["Operativo", "Con observaciones", "Critico"] },
              mediciones_tecnicas: {
                bsonType: "array",
                items: {
                  bsonType: "object",
                  required: ["parametro", "valor", "unidad", "dentro_de_rango"],
                  properties: {
                    parametro: { bsonType: "string", minLength: 1 },
                    valor: { bsonType: ["double", "int", "decimal"] },
                    unidad: { bsonType: "string", minLength: 1 },
                    rango_normal: { bsonType: "string" },
                    dentro_de_rango: { bsonType: "bool" }
                  }
                }
              }
            }
          }
        },
        observaciones_generales: { bsonType: "string", minLength: 1 },
        alcance_recomendado: {
          bsonType: "array",
          items: { bsonType: "string", minLength: 1 }
        },
        costo_inspeccion: {
          bsonType: "object",
          required: ["monto", "moneda"],
          additionalProperties: false,
          properties: {
            monto: { bsonType: ["double", "int", "decimal"], minimum: 0 },
            moneda: { enum: ["PEN", "USD"] }
          }
        },
        evidencias: {
          bsonType: "array",
          items: {
            bsonType: "object",
            required: ["tipo", "archivo_url", "descripcion", "fecha_captura"],
            additionalProperties: false,
            properties: {
              tipo: { enum: ["Fotografia", "Documento", "Medicion"] },
              archivo_url: { bsonType: "string", pattern: "^(https?://|/)\\S+$" },
              descripcion: { bsonType: "string", maxLength: 255 },
              fecha_captura: { bsonType: "date" }
            }
          }
        }
      }
    }
  },
  validationLevel: "strict",
  validationAction: "error"
});

keelDb.inspecciones_tecnicas.createIndex(
  { id_tenant: 1, id_inspeccion_sql: 1 },
  { unique: true, name: "uq_insp_tenant_sql" }
);
keelDb.inspecciones_tecnicas.createIndex(
  { id_tenant: 1, "embarcacion_resumen.id_embarcacion_sql": 1, fecha_inspeccion: -1 },
  { name: "ix_insp_tenant_embarcacion_fecha" }
);
keelDb.inspecciones_tecnicas.createIndex(
  { id_tenant: 1, "equipos_inspeccionados.estado_hallazgo": 1 },
  { name: "ix_insp_tenant_estado_hallazgo" }
);

// ============================================================================
// 2. COLECCIÓN: bitacoras_campo
// ============================================================================
keelDb.createCollection("bitacoras_campo", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: [
        "id_tenant",
        "id_orden_sql",
        "numero_orden",
        "id_trabajo_sql",
        "especialidad",
        "responsable",
        "estado_actual",
        "porcentaje_avance_actual",
        "ultima_actualizacion"
      ],
      additionalProperties: false,
      properties: {
        _id: { bsonType: "objectId" },
        id_tenant: { bsonType: "int", minimum: 1 },
        id_orden_sql: { bsonType: "int", minimum: 1 },
        numero_orden: { bsonType: "string", pattern: "^OS-[0-9]{4}-[0-9]{4,}$" },
        id_trabajo_sql: { bsonType: "int", minimum: 1 },
        especialidad: { bsonType: "string", minLength: 2, maxLength: 100 },
        responsable: {
          bsonType: "object",
          required: ["id_empleado_sql", "nombre_completo"],
          additionalProperties: false,
          properties: {
            id_empleado_sql: { bsonType: "int", minimum: 1 },
            nombre_completo: { bsonType: "string", minLength: 3, maxLength: 200 }
          }
        },
        estado_actual: {
          enum: ["Pendiente", "En ejecucion", "En espera", "En pruebas", "Terminado"]
        },
        porcentaje_avance_actual: {
          bsonType: ["double", "int", "decimal"],
          minimum: 0,
          maximum: 100
        },
        registros_avance: {
          bsonType: "array",
          items: {
            bsonType: "object",
            required: [
              "fecha_hora",
              "id_empleado_sql",
              "tecnico",
              "descripcion",
              "estado_reportado",
              "porcentaje_avance"
            ],
            additionalProperties: false,
            properties: {
              fecha_hora: { bsonType: "date" },
              id_empleado_sql: { bsonType: "int", minimum: 1 },
              tecnico: { bsonType: "string", minLength: 3 },
              descripcion: { bsonType: "string", minLength: 1 },
              estado_reportado: {
                enum: ["Pendiente", "En ejecucion", "En espera", "En pruebas", "Terminado"]
              },
              porcentaje_avance: {
                bsonType: ["double", "int", "decimal"],
                minimum: 0,
                maximum: 100
              },
              ubicacion_muelle: { bsonType: "string", maxLength: 120 },
              fotos_urls: {
                bsonType: "array",
                items: { bsonType: "string", pattern: "^(https?://|/)\\S+$" }
              }
            }
          }
        },
        controles_ssoma: {
          bsonType: "array",
          items: {
            bsonType: "object",
            required: [
              "fecha",
              "momento",
              "tipo",
              "riesgo",
              "checklist_dinamico",
              "accion_requerida",
              "estado",
              "responsable_ssoma"
            ],
            properties: {
              fecha: { bsonType: "date" },
              momento: { enum: ["Antes", "Durante", "Despues"] },
              tipo: { enum: ["Control", "Observacion", "Incidente"] },
              riesgo: { bsonType: "string", minLength: 2, maxLength: 150 },
              checklist_dinamico: { bsonType: "object" },
              accion_requerida: { bsonType: "string", minLength: 1 },
              estado: { enum: ["Abierta", "Cerrada"] },
              responsable_ssoma: { bsonType: "string", minLength: 3 }
            }
          }
        },
        pruebas_tecnicas: {
          bsonType: "array",
          items: {
            bsonType: "object",
            required: [
              "numero_intento",
              "fecha",
              "tipo_prueba",
              "parametro",
              "valor_medido",
              "unidad",
              "valor_minimo",
              "valor_maximo",
              "resultado",
              "tecnico_prueba"
            ],
            additionalProperties: false,
            properties: {
              numero_intento: { bsonType: "int", minimum: 1 },
              fecha: { bsonType: "date" },
              tipo_prueba: { bsonType: "string", minLength: 2 },
              parametro: { bsonType: "string", minLength: 2 },
              valor_medido: { bsonType: ["double", "int", "decimal"] },
              unidad: { bsonType: "string", minLength: 1 },
              valor_minimo: { bsonType: ["double", "int", "decimal"] },
              valor_maximo: { bsonType: ["double", "int", "decimal"] },
              resultado: { enum: ["Conforme", "No conforme"] },
              tecnico_prueba: { bsonType: "string", minLength: 3 }
            }
          }
        },
        ultima_actualizacion: { bsonType: "date" }
      }
    }
  },
  validationLevel: "strict",
  validationAction: "error"
});

keelDb.bitacoras_campo.createIndex(
  { id_tenant: 1, id_orden_sql: 1, id_trabajo_sql: 1 },
  { unique: true, name: "uq_bitacora_tenant_orden_trabajo" }
);
keelDb.bitacoras_campo.createIndex(
  { id_tenant: 1, numero_orden: 1, estado_actual: 1 },
  { name: "ix_bitacora_tenant_num_estado" }
);
keelDb.bitacoras_campo.createIndex(
  { id_tenant: 1, "controles_ssoma.estado": 1, "controles_ssoma.riesgo": 1 },
  { name: "ix_bitacora_tenant_ssoma" }
);

// ============================================================================
// 3. COLECCIÓN: informes_tecnicos
// ============================================================================
keelDb.createCollection("informes_tecnicos", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: [
        "id_tenant",
        "id_informe_sql",
        "id_orden_sql",
        "numero_orden",
        "fecha_emision",
        "cliente_nave",
        "jefe_tecnico",
        "resumen_ejecutivo",
        "conformidad"
      ],
      additionalProperties: false,
      properties: {
        _id: { bsonType: "objectId" },
        id_tenant: { bsonType: "int", minimum: 1 },
        id_informe_sql: { bsonType: "int", minimum: 1 },
        id_orden_sql: { bsonType: "int", minimum: 1 },
        numero_orden: { bsonType: "string", pattern: "^OS-[0-9]{4}-[0-9]{4,}$" },
        fecha_emision: { bsonType: "date" },
        cliente_nave: {
          bsonType: "object",
          required: ["id_cliente_sql", "razon_social", "embarcacion", "matricula"],
          additionalProperties: false,
          properties: {
            id_cliente_sql: { bsonType: "int", minimum: 1 },
            razon_social: { bsonType: "string", minLength: 2, maxLength: 150 },
            embarcacion: { bsonType: "string", minLength: 2, maxLength: 100 },
            matricula: { bsonType: "string", minLength: 3, maxLength: 30 }
          }
        },
        jefe_tecnico: {
          bsonType: "object",
          required: ["id_empleado_sql", "nombre_completo"],
          additionalProperties: false,
          properties: {
            id_empleado_sql: { bsonType: "int", minimum: 1 },
            nombre_completo: { bsonType: "string", minLength: 3, maxLength: 200 }
          }
        },
        resumen_ejecutivo: {
          bsonType: "object",
          required: ["problema_inicial", "diagnostico"],
          additionalProperties: false,
          properties: {
            problema_inicial: { bsonType: "string", minLength: 1 },
            diagnostico: { bsonType: "string", minLength: 1 },
            recomendaciones_preventivas: {
              bsonType: "array",
              items: { bsonType: "string", minLength: 1 }
            }
          }
        },
        subset_trabajos_resumen: {
          bsonType: "array",
          items: {
            bsonType: "object",
            required: ["id_trabajo_sql", "descripcion", "especialidad", "estado"],
            additionalProperties: false,
            properties: {
              id_trabajo_sql: { bsonType: "int", minimum: 1 },
              descripcion: { bsonType: "string", minLength: 1 },
              especialidad: { bsonType: "string", minLength: 1 },
              estado: { bsonType: "string", minLength: 1 }
            }
          }
        },
        subset_materiales_principales: {
          bsonType: "array",
          items: {
            bsonType: "object",
            required: ["codigo_articulo", "descripcion", "cantidad", "unidad"],
            additionalProperties: false,
            properties: {
              codigo_articulo: { bsonType: "string", minLength: 1 },
              descripcion: { bsonType: "string", minLength: 1 },
              cantidad: { bsonType: ["double", "int", "decimal"], minimum: 0, exclusiveMinimum: true },
              unidad: { bsonType: "string", minLength: 1 }
            }
          }
        },
        subset_pruebas_validadas: {
          bsonType: "array",
          items: {
            bsonType: "object",
            required: ["tipo_prueba", "parametro", "valor_medido", "unidad", "resultado"],
            additionalProperties: false,
            properties: {
              tipo_prueba: { bsonType: "string", minLength: 1 },
              parametro: { bsonType: "string", minLength: 1 },
              valor_medido: { bsonType: ["double", "int", "decimal"] },
              unidad: { bsonType: "string", minLength: 1 },
              resultado: { enum: ["Conforme", "No conforme"] }
            }
          }
        },
        observaciones_cliente: {
          bsonType: "array",
          items: {
            bsonType: "object",
            required: ["fecha", "descripcion", "dentro_del_alcance", "estado"],
            additionalProperties: false,
            properties: {
              fecha: { bsonType: "date" },
              descripcion: { bsonType: "string", minLength: 1 },
              dentro_del_alcance: { bsonType: "bool" },
              estado: { enum: ["Pendiente", "Atendida"] },
              fecha_atencion: { bsonType: ["date", "null"] }
            }
          }
        },
        conformidad: {
          bsonType: "object",
          required: ["estado"],
          additionalProperties: false,
          properties: {
            estado: { enum: ["Pendiente", "Conforme", "Con observaciones"] },
            fecha_conformidad: { bsonType: ["date", "null"] },
            medio: { bsonType: ["string", "null"] },
            representante_aprueba: { bsonType: ["string", "null"] }
          }
        }
      }
    }
  },
  validationLevel: "strict",
  validationAction: "error"
});

keelDb.informes_tecnicos.createIndex(
  { id_tenant: 1, id_informe_sql: 1 },
  { unique: true, name: "uq_informe_tenant_sql" }
);
keelDb.informes_tecnicos.createIndex(
  { id_tenant: 1, "cliente_nave.id_cliente_sql": 1, fecha_emision: -1 },
  { name: "ix_informe_tenant_cliente_fecha" }
);
keelDb.informes_tecnicos.createIndex(
  { id_tenant: 1, "conformidad.estado": 1 },
  { name: "ix_informe_tenant_conformidad" }
);

// ============================================================================
// 4. CARGA DE DATOS DE PRUEBA MULTI-TENANT (Tenant 1: Refrymar | Tenant 2: Pacifico Sur)
// ============================================================================

keelDb.inspecciones_tecnicas.insertMany([
  {
    id_tenant: NumberInt(1),
    id_inspeccion_sql: NumberInt(1),
    id_solicitud_sql: NumberInt(10),
    fecha_inspeccion: ISODate("2026-11-10T09:30:00Z"),
    cliente_resumen: {
      id_cliente_sql: NumberInt(1),
      razon_social: "Pesquera Diamante S.A.",
      ruc: "20159473148"
    },
    embarcacion_resumen: {
      id_embarcacion_sql: NumberInt(1),
      nombre: "E/P Polar IV",
      matricula: "CO-22415-PM",
      puerto_base: "Callao"
    },
    inspector: {
      id_empleado_sql: NumberInt(2),
      nombre_completo: "Carlos Mendoza Quispe",
      especialidad: "Refrigeracion industrial"
    },
    equipos_inspeccionados: [
      {
        id_equipo_sql: NumberInt(1),
        tipo_equipo: "Compresor de refrigeracion",
        marca: "Mycom",
        modelo: "N6WB",
        ubicacion_a_bordo: "Sala de maquinas",
        estado_hallazgo: "Critico",
        mediciones_tecnicas: [
          { parametro: "Presion de succion", valor: 14.2, unidad: "PSI", rango_normal: "20-28 PSI", dentro_de_rango: false },
          { parametro: "Presion de descarga", valor: 198.5, unidad: "PSI", rango_normal: "150-185 PSI", dentro_de_rango: false },
          { parametro: "Temperatura de bodega", valor: 2.4, unidad: "C", rango_normal: "-2 a 0 C", dentro_de_rango: false }
        ]
      },
      {
        id_equipo_sql: NumberInt(2),
        tipo_equipo: "Tablero electrico de fuerza",
        marca: "Schneider",
        modelo: "TeSys-440",
        ubicacion_a_bordo: "Cubierta inferior",
        estado_hallazgo: "Con observaciones",
        mediciones_tecnicas: [
          { parametro: "Voltaje trifasico", valor: 438.0, unidad: "V", rango_normal: "430-450 V", dentro_de_rango: true },
          { parametro: "Corriente pico", valor: 68.4, unidad: "A", rango_normal: "< 62 A", dentro_de_rango: false }
        ]
      }
    ],
    observaciones_generales: "Fuga menor de amoniaco en valvula de servicio y desgaste en placa de valvulas del compresor.",
    alcance_recomendado: [
      "Desmontaje y mantenimiento general de compresor Mycom N6WB",
      "Cambio de kit de valvulas y sellos mecanicos",
      "Prueba de hermeticidad con nitrogeno y recarga de R-717"
    ],
    costo_inspeccion: { monto: 450.0, moneda: "PEN" },
    evidencias: [
      {
        tipo: "Fotografia",
        archivo_url: "https://cdn.keel.pe/tenants/1/insp/1/manometro-succion.jpg",
        descripcion: "Lectura inicial de baja presion en linea de succion",
        fecha_captura: ISODate("2026-11-10T09:50:00Z")
      }
    ]
  },
  {
    id_tenant: NumberInt(2),
    id_inspeccion_sql: NumberInt(1),
    id_solicitud_sql: NumberInt(3),
    fecha_inspeccion: ISODate("2026-11-18T14:00:00Z"),
    cliente_resumen: {
      id_cliente_sql: NumberInt(1),
      razon_social: "Pesquera Diamante S.A.",
      ruc: "20159473148"
    },
    embarcacion_resumen: {
      id_embarcacion_sql: NumberInt(1),
      nombre: "E/P Polar IV",
      matricula: "CO-22415-PM",
      puerto_base: "Chimbote"
    },
    inspector: {
      id_empleado_sql: NumberInt(4),
      nombre_completo: "Jorge Paredes Huaman",
      especialidad: "Estructuras y tuberia"
    },
    equipos_inspeccionados: [
      {
        id_equipo_sql: NumberInt(1),
        tipo_equipo: "Evaporador de placas",
        marca: "Alfa Laval",
        modelo: "M10-BFM",
        ubicacion_a_bordo: "Bodega proa",
        estado_hallazgo: "Con observaciones",
        mediciones_tecnicas: [
          { parametro: "Caida de presion", valor: 1.9, unidad: "bar", rango_normal: "0.5-1.2 bar", dentro_de_rango: false }
        ]
      }
    ],
    observaciones_generales: "Incrustaciones salinas en placas del intercambiador.",
    alcance_recomendado: ["Limpieza quimica y cambio de empaquetaduras del evaporador"],
    costo_inspeccion: { monto: 120.0, moneda: "USD" },
    evidencias: []
  }
]);

keelDb.bitacoras_campo.insertMany([
  {
    id_tenant: NumberInt(1),
    id_orden_sql: NumberInt(1),
    numero_orden: "OS-2026-0018",
    id_trabajo_sql: NumberInt(101),
    especialidad: "Refrigeracion",
    responsable: {
      id_empleado_sql: NumberInt(2),
      nombre_completo: "Carlos Mendoza Quispe"
    },
    estado_actual: "Terminado",
    porcentaje_avance_actual: 100,
    registros_avance: [
      {
        fecha_hora: ISODate("2026-11-12T11:15:00Z"),
        id_empleado_sql: NumberInt(3),
        tecnico: "Luis Salazar Vega",
        descripcion: "Desmontaje de culata y verificacion de desgaste en anillos y valvulas.",
        estado_reportado: "En ejecucion",
        porcentaje_avance: 45,
        ubicacion_muelle: "Muelle SIMA Callao - Espigon 2",
        fotos_urls: ["https://cdn.keel.pe/tenants/1/os/18/culata-desmontada.jpg"]
      },
      {
        fecha_hora: ISODate("2026-11-14T16:40:00Z"),
        id_empleado_sql: NumberInt(2),
        tecnico: "Carlos Mendoza Quispe",
        descripcion: "Instalacion de kit nuevo de valvulas, vacio profundo y carga estabilizada.",
        estado_reportado: "Terminado",
        porcentaje_avance: 100,
        ubicacion_muelle: "Muelle SIMA Callao - Espigon 2",
        fotos_urls: ["https://cdn.keel.pe/tenants/1/os/18/compresor-armado.jpg"]
      }
    ],
    controles_ssoma: [
      {
        fecha: ISODate("2026-11-12T08:00:00Z"),
        momento: "Antes",
        tipo: "Control",
        riesgo: "Fuga de amoniaco R-717",
        checklist_dinamico: {
          detector_amoniaco_calibrado: true,
          equipo_respiracion_autonoma_disponible: true,
          ventilacion_forzada_activa: true,
          concentracion_ppm_inicial: 0
        },
        accion_requerida: "Mantener extractor portatil encendido durante todo el purgado.",
        estado: "Cerrada",
        responsable_ssoma: "Elena Torres Ruiz"
      }
    ],
    pruebas_tecnicas: [
      {
        numero_intento: NumberInt(1),
        fecha: ISODate("2026-11-14T15:00:00Z"),
        tipo_prueba: "Funcionamiento en muelle",
        parametro: "Temperatura de bodega",
        valor_medido: 0.8,
        unidad: "C",
        valor_minimo: -2.0,
        valor_maximo: 0.0,
        resultado: "No conforme",
        tecnico_prueba: "Carlos Mendoza Quispe"
      },
      {
        numero_intento: NumberInt(2),
        fecha: ISODate("2026-11-14T16:30:00Z"),
        tipo_prueba: "Funcionamiento en muelle",
        parametro: "Temperatura de bodega",
        valor_medido: -1.4,
        unidad: "C",
        valor_minimo: -2.0,
        valor_maximo: 0.0,
        resultado: "Conforme",
        tecnico_prueba: "Carlos Mendoza Quispe"
      }
    ],
    ultima_actualizacion: ISODate("2026-11-14T16:40:00Z")
  },
  {
    id_tenant: NumberInt(2),
    id_orden_sql: NumberInt(1),
    numero_orden: "OS-2026-0001",
    id_trabajo_sql: NumberInt(1),
    especialidad: "Mecanica naval",
    responsable: {
      id_empleado_sql: NumberInt(4),
      nombre_completo: "Jorge Paredes Huaman"
    },
    estado_actual: "En ejecucion",
    porcentaje_avance_actual: 60,
    registros_avance: [
      {
        fecha_hora: ISODate("2026-11-20T10:30:00Z"),
        id_empleado_sql: NumberInt(4),
        tecnico: "Jorge Paredes Huaman",
        descripcion: "Desarme de banco de placas y limpieza quimica completada.",
        estado_reportado: "En ejecucion",
        porcentaje_avance: 60,
        ubicacion_muelle: "Muelle Chimbote Norte",
        fotos_urls: []
      }
    ],
    controles_ssoma: [
      {
        fecha: ISODate("2026-11-20T08:15:00Z"),
        momento: "Antes",
        tipo: "Control",
        riesgo: "Espacio confinado en bodega",
        checklist_dinamico: {
          medicion_oxigeno_pct: 20.9,
          vigia_exterior_asignado: true,
          arnes_y_linea_vida: true
        },
        accion_requerida: "Registro de ingreso cada 30 minutos con vigia permanente.",
        estado: "Abierta",
        responsable_ssoma: "Marco Diaz Silva"
      }
    ],
    pruebas_tecnicas: [],
    ultima_actualizacion: ISODate("2026-11-20T10:30:00Z")
  }
]);

keelDb.informes_tecnicos.insertMany([
  {
    id_tenant: NumberInt(1),
    id_informe_sql: NumberInt(1),
    id_orden_sql: NumberInt(1),
    numero_orden: "OS-2026-0018",
    fecha_emision: ISODate("2026-11-15T10:00:00Z"),
    cliente_nave: {
      id_cliente_sql: NumberInt(1),
      razon_social: "Pesquera Diamante S.A.",
      embarcacion: "E/P Polar IV",
      matricula: "CO-22415-PM"
    },
    jefe_tecnico: {
      id_empleado_sql: NumberInt(1),
      nombre_completo: "Ricardo Flores Chavez"
    },
    resumen_ejecutivo: {
      problema_inicial: "La bodega frigorifica no alcanzaba temperatura de conservacion (-1.5 C).",
      diagnostico: "Desgaste severo en platos de valvula del compresor Mycom N6WB y microfuga de amoniaco en valvula de servicio.",
      recomendaciones_preventivas: [
        "Realizar analisis de aceite del compresor cada 1500 horas",
        "Inspeccionar sellos de valvulas antes de cada temporada de pesca"
      ]
    },
    subset_trabajos_resumen: [
      {
        id_trabajo_sql: NumberInt(101),
        descripcion: "Overhaul de compresor Mycom N6WB y cambio de kit de valvulas",
        especialidad: "Refrigeracion",
        estado: "Terminado"
      }
    ],
    subset_materiales_principales: [
      { codigo_articulo: "REP-MYC-014", descripcion: "Kit de valvulas Mycom N6WB", cantidad: 1, unidad: "Juego" },
      { codigo_articulo: "GAS-R717-01", descripcion: "Gas refrigerante Amoniaco R-717", cantidad: 25, unidad: "kg" }
    ],
    subset_pruebas_validadas: [
      { tipo_prueba: "Funcionamiento en muelle", parametro: "Temperatura de bodega", valor_medido: -1.4, unidad: "C", resultado: "Conforme" }
    ],
    observaciones_cliente: [
      {
        fecha: ISODate("2026-11-15T15:20:00Z"),
        descripcion: "Ajustar aislamiento termico en codo de linea de retorno.",
        dentro_del_alcance: true,
        estado: "Atendida",
        fecha_atencion: ISODate("2026-11-16T09:30:00Z")
      }
    ],
    conformidad: {
      estado: "Conforme",
      fecha_conformidad: ISODate("2026-11-16T11:00:00Z"),
      medio: "Plataforma Web Keel",
      representante_aprueba: "Miguel Angel Castro"
    }
  }
]);

print("Base de datos BD_Keel_NoSQL creada y poblada exitosamente.");
print("Colecciones:", keelDb.getCollectionNames().join(", "));
