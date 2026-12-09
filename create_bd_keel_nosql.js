// ============================================================================
// SCRIPT DE CREACIÓN DE LA BASE DE DATOS NO RELACIONAL: BD_Keel_NoSQL
// Startup: DALERST | Producto: Keel (Multi-Tenant)
// SGBD: MongoDB Server (ejecutable desde mongosh o MongoDB Compass Shell)
// Crea las tres colecciones con su JSON Schema Validation y sus índices.
// Los datos se cargan con carga_datos_bd_keel_nosql.js y se consultan con
// consultas_bd_keel_nosql.js:
//   mongosh --quiet create_bd_keel_nosql.js
//   mongosh --quiet carga_datos_bd_keel_nosql.js
//   mongosh --quiet consultas_bd_keel_nosql.js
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
// 4. RESUMEN
// ============================================================================
print("BD_Keel_NoSQL creada: " + keelDb.getCollectionNames().sort().join(", "));
keelDb.getCollectionNames().sort().forEach((c) => {
  const v = keelDb.getCollectionInfos({ name: c })[0].options;
  print("  " + c + ": validacion " + v.validationLevel + "/" + v.validationAction +
        ", indices: " + keelDb.getCollection(c).getIndexes().map((x) => x.name).join(", "));
});
