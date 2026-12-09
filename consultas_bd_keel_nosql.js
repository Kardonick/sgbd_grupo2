// ============================================================================
// CONSULTAS DE LA BASE DE DATOS NO RELACIONAL: BD_Keel_NoSQL
// Startup: DALERST | Producto: Keel (Multi-Tenant)
// Requisito previo: create_bd_keel_nosql.js y carga_datos_bd_keel_nosql.js.
//   mongosh --quiet consultas_bd_keel_nosql.js
//
// Cada integrante implementa tres (3) consultas sobre su módulo:
//   N01-N03  Lenin Giomar Castro Aguirre   inspecciones técnicas (módulos 1 y 2)
//   N04-N06  Franz Pool Nuñez Villazana    bitácoras de campo (módulo 3)
//   N07-N09  Roy Farid Puris Ricaldi       materiales, evidencias y validación (módulo 4)
//   N10-N12  Dair David Ramos Jacay        SSOMA y calidad (módulo 5)
// Toda consulta filtra por id_tenant primero, igual que la aplicación, y así
// aprovecha los índices compuestos que empiezan por id_tenant.
// Las operaciones de escritura de N06 y N09 se deshacen al final de cada
// bloque: el script no deja cambios en los datos.
// ============================================================================

const keelDb = db.getSiblingDB("BD_Keel_NoSQL");
const TENANT = NumberInt(1);
const CORTE = ISODate("2026-11-28T00:00:00-05:00");   // fecha de corte reproducible

// ---------------------------------------------------------------------------
// Utilidades de presentación: imprimen cada resultado como tabla "a|b|c"
// ---------------------------------------------------------------------------
function fmt(v) {
  if (v === null || v === undefined) return "NULL";
  if (v instanceof Date) return new Date(v.getTime() - 5 * 3600 * 1000).toISOString().slice(0, 16).replace("T", " ");
  if (Array.isArray(v)) return v.map(fmt).join(", ");
  if (typeof v === "object" && typeof v.toNumber === "function") return String(v.toNumber());
  if (typeof v === "object" && v.constructor && v.constructor.name === "ObjectId") return v.toString();
  if (typeof v === "object") return JSON.stringify(v);
  return String(v);
}
function tabla(titulo, filas, cols) {
  print("== " + titulo);
  if (!filas.length) { print("(sin filas)"); print(""); return; }
  cols = cols || Object.keys(filas[0]);
  print(cols.join("|"));
  print(cols.map((c) => "-".repeat(c.length)).join("|"));
  filas.forEach((f) => print(cols.map((c) => fmt(f[c])).join("|")));
  print("");
}

// ---------------------------------------------------------------------------
// N00. Equipo e instancia donde se ejecuta el script
// Esperado: nombre real del equipo, versión del servidor y las 3 colecciones.
// ---------------------------------------------------------------------------
tabla("N00. Equipo e instancia", [{
  equipo: db.hostInfo().system.hostname,
  servidor_mongodb: db.version(),
  base: keelDb.getName(),
  inspecciones: keelDb.inspecciones_tecnicas.countDocuments({}),
  bitacoras: keelDb.bitacoras_campo.countDocuments({}),
  informes: keelDb.informes_tecnicos.countDocuments({}),
  fecha_ejecucion: new Date()
}]);

// ============================================================================
// LENIN GIOMAR CASTRO AGUIRRE - inspecciones técnicas
// ============================================================================

// ---------------------------------------------------------------------------
// N01. Resumen de inspecciones por cliente y nave
// Propósito: ver de un vistazo cuántos equipos se revisaron en cada
// inspección y cuántos quedaron críticos o con observaciones ($filter sobre
// el arreglo embebido, sin desarmar el documento).
// Esperado: Polar IV 2 equipos (1 crítico, 1 con observaciones); Don Lucho II
// 2 equipos (0 críticos, 1 con observaciones).
// ---------------------------------------------------------------------------
tabla("N01. Inspecciones por cliente y nave (Castro)", keelDb.inspecciones_tecnicas.aggregate([
  { $match: { id_tenant: TENANT } },
  { $project: {
      _id: 0,
      fecha: "$fecha_inspeccion",
      cliente: "$cliente_resumen.razon_social",
      nave: "$embarcacion_resumen.nombre",
      equipos: { $size: "$equipos_inspeccionados" },
      criticos: { $size: { $filter: { input: "$equipos_inspeccionados", cond: { $eq: ["$$this.estado_hallazgo", "Critico"] } } } },
      con_observaciones: { $size: { $filter: { input: "$equipos_inspeccionados", cond: { $eq: ["$$this.estado_hallazgo", "Con observaciones"] } } } },
      costo: { $concat: ["$costo_inspeccion.moneda", " ", { $toString: "$costo_inspeccion.monto" }] }
  } },
  { $sort: { fecha: 1 } }
]).toArray());

// ---------------------------------------------------------------------------
// N02. Mediciones fuera de rango por tipo de equipo
// Propósito: detectar qué parámetros fallan con más frecuencia en cada tipo
// de equipo ($unwind de dos niveles sobre el patrón de atributos).
// Esperado: 6 mediciones fuera de rango: compresor (succión, sobrecalentamiento),
// evaporador (2) e intercambiador RSW (2).
// ---------------------------------------------------------------------------
tabla("N02. Mediciones fuera de rango (Castro)", keelDb.inspecciones_tecnicas.aggregate([
  { $match: { id_tenant: TENANT } },
  { $unwind: "$equipos_inspeccionados" },
  { $unwind: "$equipos_inspeccionados.mediciones_tecnicas" },
  { $match: { "equipos_inspeccionados.mediciones_tecnicas.dentro_de_rango": false } },
  { $group: {
      _id: { tipo: "$equipos_inspeccionados.tipo_equipo", parametro: "$equipos_inspeccionados.mediciones_tecnicas.parametro" },
      veces: { $sum: 1 },
      ultimo_valor: { $last: { $concat: [{ $toString: "$equipos_inspeccionados.mediciones_tecnicas.valor" }, " ", "$equipos_inspeccionados.mediciones_tecnicas.unidad"] } },
      rango_normal: { $first: "$equipos_inspeccionados.mediciones_tecnicas.rango_normal" },
      nave: { $last: "$embarcacion_resumen.nombre" }
  } },
  { $project: { _id: 0, tipo_equipo: "$_id.tipo", parametro: "$_id.parametro", veces: 1, ultimo_valor: 1, rango_normal: 1, nave: 1 } },
  { $sort: { tipo_equipo: 1, parametro: 1 } }
]).toArray(), ["tipo_equipo", "parametro", "veces", "ultimo_valor", "rango_normal", "nave"]);

// ---------------------------------------------------------------------------
// N03. Historial de inspecciones de una nave y plan de ejecución
// Propósito: la consulta del portal "historial por embarcación" (HU03); con
// explain() se comprueba que usa el índice compuesto
// ix_insp_tenant_embarcacion_fecha (IXSCAN) y no recorre la colección.
// Esperado: 1 inspección de la E/P Polar IV; etapa IXSCAN con ese índice.
// ---------------------------------------------------------------------------
const filtroN03 = { id_tenant: TENANT, "embarcacion_resumen.id_embarcacion_sql": NumberInt(1) };
const proyN03 = { _id: 0, fecha_inspeccion: 1, "inspector.nombre_completo": 1, observaciones_generales: 1, alcance_recomendado: 1 };
tabla("N03. Historial de inspecciones de la E/P Polar IV (Castro)",
  keelDb.inspecciones_tecnicas.find(filtroN03, proyN03).sort({ fecha_inspeccion: -1 }).toArray()
    .map((d) => ({ fecha: d.fecha_inspeccion, inspector: d.inspector.nombre_completo, observaciones: d.observaciones_generales, alcance: d.alcance_recomendado })));
function etapas(plan) {
  const r = [];
  (function walk(p) { if (!p) return; r.push(p.stage + (p.indexName ? "(" + p.indexName + ")" : "")); walk(p.inputStage); (p.inputStages || []).forEach(walk); })(plan);
  return r.join(" <- ");
}
const exp = keelDb.inspecciones_tecnicas.find(filtroN03, proyN03).sort({ fecha_inspeccion: -1 }).explain("executionStats");
tabla("N03. Plan de ejecución (Castro)", [{
  plan_ganador: etapas(exp.queryPlanner.winningPlan.queryPlan || exp.queryPlanner.winningPlan),
  documentos_examinados: exp.executionStats.totalDocsExamined,
  claves_examinadas: exp.executionStats.totalKeysExamined,
  devueltos: exp.executionStats.nReturned
}]);

// ============================================================================
// FRANZ POOL NUÑEZ VILLAZANA - bitácoras de campo
// ============================================================================

// ---------------------------------------------------------------------------
// N04. Tablero de avance por orden de servicio
// Propósito: lo que ve el jefe técnico en el celular: trabajos por orden,
// cuántos terminados o en espera y el avance promedio.
// Esperado: OS-2026-0018 2/2 terminados, 100 %; OS-2026-0021 1/2
// terminados, 1 en espera, 65 %.
// ---------------------------------------------------------------------------
tabla("N04. Avance por orden (Nunez)", keelDb.bitacoras_campo.aggregate([
  { $match: { id_tenant: TENANT } },
  { $group: {
      _id: "$numero_orden",
      trabajos: { $sum: 1 },
      terminados: { $sum: { $cond: [{ $eq: ["$estado_actual", "Terminado"] }, 1, 0] } },
      en_espera: { $sum: { $cond: [{ $eq: ["$estado_actual", "En espera"] }, 1, 0] } },
      avance_promedio: { $avg: "$porcentaje_avance_actual" },
      ultima_actualizacion: { $max: "$ultima_actualizacion" }
  } },
  { $project: { _id: 0, orden: "$_id", trabajos: 1, terminados: 1, en_espera: 1, avance_pct: { $round: ["$avance_promedio", 1] }, ultima_actualizacion: 1 } },
  { $sort: { orden: 1 } }
]).toArray(), ["orden", "trabajos", "terminados", "en_espera", "avance_pct", "ultima_actualizacion"]);

// ---------------------------------------------------------------------------
// N05. Último reporte de cada trabajo
// Propósito: mostrar solo el registro más reciente de la bitácora sin traer
// todo el arreglo (proyección $slice: -1).
// Esperado: 4 trabajos del inquilino 1; el trabajo 4 en espera al 30 %.
// ---------------------------------------------------------------------------
tabla("N05. Ultimo reporte por trabajo (Nunez)",
  keelDb.bitacoras_campo.find(
    { id_tenant: TENANT },
    { _id: 0, numero_orden: 1, id_trabajo_sql: 1, estado_actual: 1, registros_avance: { $slice: -1 } }
  ).sort({ numero_orden: 1, id_trabajo_sql: 1 }).toArray()
   .map((d) => ({ orden: d.numero_orden, trabajo: d.id_trabajo_sql, estado: d.estado_actual,
                  fecha: d.registros_avance[0].fecha_hora, tecnico: d.registros_avance[0].tecnico,
                  avance: d.registros_avance[0].porcentaje_avance, reporte: d.registros_avance[0].descripcion })));

// ---------------------------------------------------------------------------
// N06. Registro de un avance desde el celular ($push + $set) y su validación
// Propósito: el técnico agrega un reporte a la bitácora en una sola
// operación atómica sobre el documento; un porcentaje de 130 lo rechaza el
// validador. Al final se deshace el cambio ($pop y $set).
// Esperado: el primer updateOne modifica 1 documento (trabajo 4 pasa a
// En ejecucion, 60 %); el segundo falla con "Document failed validation".
// ---------------------------------------------------------------------------
const filtroN06 = { id_tenant: TENANT, id_orden_sql: NumberInt(2), id_trabajo_sql: NumberInt(4) };
const antesN06 = keelDb.bitacoras_campo.findOne(filtroN06, { _id: 0, estado_actual: 1, porcentaje_avance_actual: 1, ultima_actualizacion: 1, n: { $size: "$registros_avance" } });
const filasN06 = [];
let r = keelDb.bitacoras_campo.updateOne(filtroN06, {
  $push: { registros_avance: {
    fecha_hora: ISODate("2026-11-28T10:00:00-05:00"), id_empleado_sql: NumberInt(4), tecnico: "Miguel Paredes León",
    descripcion: "Válvula recibida e instalada; falta soldar.", estado_reportado: "En ejecucion", porcentaje_avance: 60,
    ubicacion_muelle: "Muelle de Chimbote, zona de reparaciones", fotos_urls: [] } },
  $set: { estado_actual: "En ejecucion", porcentaje_avance_actual: 60, ultima_actualizacion: ISODate("2026-11-28T10:00:00-05:00") }
});
let d = keelDb.bitacoras_campo.findOne(filtroN06, { _id: 0, estado_actual: 1, porcentaje_avance_actual: 1, n: { $size: "$registros_avance" } });
filasN06.push({ operacion: "Agregar reporte al 60 %", resultado: "modificados " + r.modifiedCount, estado: d.estado_actual, avance: d.porcentaje_avance_actual, reportes: d.n });
try {
  keelDb.bitacoras_campo.updateOne(filtroN06, { $set: { porcentaje_avance_actual: 130 } });
  filasN06.push({ operacion: "Fijar avance en 130 %", resultado: "ACEPTADA (no esperado)" });
} catch (e) {
  filasN06.push({ operacion: "Fijar avance en 130 %", resultado: "RECHAZADA: " + (e.errmsg || e.message).split(":: ").pop().split(".")[0], estado: "-", avance: "-", reportes: "-" });
}
keelDb.bitacoras_campo.updateOne(filtroN06, { $pop: { registros_avance: 1 },
  $set: { estado_actual: antesN06.estado_actual, porcentaje_avance_actual: antesN06.porcentaje_avance_actual, ultima_actualizacion: antesN06.ultima_actualizacion } });
d = keelDb.bitacoras_campo.findOne(filtroN06, { _id: 0, estado_actual: 1, porcentaje_avance_actual: 1, n: { $size: "$registros_avance" } });
filasN06.push({ operacion: "Deshacer ($pop y $set)", resultado: "restaurado", estado: d.estado_actual, avance: d.porcentaje_avance_actual, reportes: d.n });
tabla("N06. Registro de avance con $push (Nunez)", filasN06, ["operacion", "resultado", "estado", "avance", "reportes"]);

// ============================================================================
// ROY FARID PURIS RICALDI - materiales, evidencias y validación
// ============================================================================

// ---------------------------------------------------------------------------
// N07. Materiales entregados al cliente según el informe
// Propósito: lo que el portal del cliente muestra como "repuestos y
// materiales usados" (patrón Subset): se lee del informe sin ir al kardex.
// Esperado: 4 materiales de OS-2026-0018: 1 válvula, 2 filtros, 2 galones de
// aceite y 22 kg de R-507 (coincide con el consumo neto del kardex SQL).
// ---------------------------------------------------------------------------
tabla("N07. Materiales por informe (Puris)", keelDb.informes_tecnicos.aggregate([
  { $match: { id_tenant: TENANT } },
  { $unwind: "$subset_materiales_principales" },
  { $project: { _id: 0, orden: "$numero_orden", nave: "$cliente_nave.embarcacion",
                codigo: "$subset_materiales_principales.codigo_articulo",
                descripcion: "$subset_materiales_principales.descripcion",
                cantidad: "$subset_materiales_principales.cantidad",
                unidad: "$subset_materiales_principales.unidad" } },
  { $sort: { orden: 1, codigo: 1 } }
]).toArray(), ["orden", "nave", "codigo", "descripcion", "cantidad", "unidad"]);

// ---------------------------------------------------------------------------
// N08. Archivos de evidencia por origen ($unionWith)
// Propósito: inventario de fotos y documentos guardados en las dos
// colecciones de campo, para auditar que cada inspección y cada reporte
// tenga su respaldo.
// Esperado: 2 fotos de inspección y 2 fotos de reportes de avance; los
// demás reportes no tienen foto.
// ---------------------------------------------------------------------------
tabla("N08. Archivos de evidencia por origen (Puris)", keelDb.inspecciones_tecnicas.aggregate([
  { $match: { id_tenant: TENANT } },
  { $unwind: "$evidencias" },
  { $project: { _id: 0, origen: { $concat: ["Inspección ", { $toString: "$id_inspeccion_sql" }] }, nave: "$embarcacion_resumen.nombre",
                fecha: "$evidencias.fecha_captura", archivo: "$evidencias.archivo_url" } },
  { $unionWith: { coll: "bitacoras_campo", pipeline: [
      { $match: { id_tenant: TENANT } },
      { $unwind: "$registros_avance" },
      { $unwind: "$registros_avance.fotos_urls" },
      { $project: { _id: 0, origen: { $concat: ["Bitácora ", "$numero_orden", " / trabajo ", { $toString: "$id_trabajo_sql" }] },
                    nave: null, fecha: "$registros_avance.fecha_hora", archivo: "$registros_avance.fotos_urls" } }
  ] } },
  { $sort: { fecha: 1 } }
]).toArray(), ["origen", "fecha", "archivo"]);

// ---------------------------------------------------------------------------
// N09. Pruebas del JSON Schema Validation y de los índices únicos
// Propósito: comprobar que MongoDB rechaza los documentos que romperían las
// reglas de 3.4.2 (cada intento que entrara se borra de inmediato).
// Esperado: los 5 casos RECHAZADOS.
// ---------------------------------------------------------------------------
const casosN09 = [
  { caso: "Bitácora sin id_tenant", regla: "required", col: "bitacoras_campo",
    doc: { id_orden_sql: NumberInt(9), numero_orden: "OS-2026-0099", id_trabajo_sql: NumberInt(99), especialidad: "Refrigeración",
           responsable: { id_empleado_sql: NumberInt(3), nombre_completo: "Luis Huamán Torres" }, estado_actual: "Pendiente",
           porcentaje_avance_actual: 0, ultima_actualizacion: new Date() } },
  { caso: "Bitácora con estado 'Cancelado'", regla: "enum de estado_actual", col: "bitacoras_campo",
    doc: { id_tenant: TENANT, id_orden_sql: NumberInt(9), numero_orden: "OS-2026-0099", id_trabajo_sql: NumberInt(99), especialidad: "Refrigeración",
           responsable: { id_empleado_sql: NumberInt(3), nombre_completo: "Luis Huamán Torres" }, estado_actual: "Cancelado",
           porcentaje_avance_actual: 0, ultima_actualizacion: new Date() } },
  { caso: "Número de orden con formato inválido", regla: "pattern de numero_orden", col: "bitacoras_campo",
    doc: { id_tenant: TENANT, id_orden_sql: NumberInt(9), numero_orden: "orden 99", id_trabajo_sql: NumberInt(99), especialidad: "Refrigeración",
           responsable: { id_empleado_sql: NumberInt(3), nombre_completo: "Luis Huamán Torres" }, estado_actual: "Pendiente",
           porcentaje_avance_actual: 0, ultima_actualizacion: new Date() } },
  { caso: "Inspección con RUC de 10 dígitos y sin equipos", regla: "pattern de ruc, minItems", col: "inspecciones_tecnicas",
    doc: { id_tenant: TENANT, id_inspeccion_sql: NumberInt(99), id_solicitud_sql: NumberInt(99), fecha_inspeccion: new Date(),
           cliente_resumen: { id_cliente_sql: NumberInt(1), razon_social: "Pesquera Diamante S.A.", ruc: "2015947314" },
           embarcacion_resumen: { id_embarcacion_sql: NumberInt(1), nombre: "E/P Polar IV", matricula: "CO-21458-PM", puerto_base: "Callao" },
           inspector: { id_empleado_sql: NumberInt(2), nombre_completo: "Carlos Mendoza Quispe" }, equipos_inspeccionados: [],
           observaciones_generales: "x", costo_inspeccion: { monto: 0, moneda: "PEN" } } },
  { caso: "Segunda bitácora para el mismo trabajo", regla: "índice único uq_bitacora_tenant_orden_trabajo", col: "bitacoras_campo",
    doc: { id_tenant: TENANT, id_orden_sql: NumberInt(1), numero_orden: "OS-2026-0018", id_trabajo_sql: NumberInt(1), especialidad: "Refrigeración",
           responsable: { id_empleado_sql: NumberInt(3), nombre_completo: "Luis Huamán Torres" }, estado_actual: "Pendiente",
           porcentaje_avance_actual: 0, ultima_actualizacion: new Date() } }
];
tabla("N09. Validacion de esquema e indices unicos (Puris)", casosN09.map((c) => {
  try {
    const ins = keelDb.getCollection(c.col).insertOne(c.doc);
    keelDb.getCollection(c.col).deleteOne({ _id: ins.insertedId });
    return { caso: c.caso, esperado: "RECHAZADA", obtenido: "ACEPTADA", verificacion: "FALLA", regla: c.regla, codigo: "-" };
  } catch (e) {
    return { caso: c.caso, esperado: "RECHAZADA", obtenido: "RECHAZADA", verificacion: "OK", regla: c.regla, codigo: e.code };
  }
}), ["caso", "esperado", "obtenido", "verificacion", "codigo", "regla"]);

// ============================================================================
// DAIR DAVID RAMOS JACAY - SSOMA y calidad
// ============================================================================

// ---------------------------------------------------------------------------
// N10. Controles SSOMA abiertos y días abiertos a la fecha de corte
// Propósito: pendientes de seguridad que bloquean trabajos ($dateDiff).
// Esperado (inquilino 1, corte 2026-11-28): 1 abierto en OS-2026-0021,
// riesgo de caída en la escotilla, 2 días.
// ---------------------------------------------------------------------------
tabla("N10. Controles SSOMA abiertos (Ramos)", keelDb.bitacoras_campo.aggregate([
  { $match: { id_tenant: TENANT, "controles_ssoma.estado": "Abierta" } },
  { $unwind: "$controles_ssoma" },
  { $match: { "controles_ssoma.estado": "Abierta" } },
  { $project: { _id: 0, orden: "$numero_orden", trabajo: "$id_trabajo_sql", estado_trabajo: "$estado_actual",
                riesgo: "$controles_ssoma.riesgo", accion: "$controles_ssoma.accion_requerida",
                dias_abierto: { $dateDiff: { startDate: "$controles_ssoma.fecha", endDate: CORTE, unit: "day", timezone: "-05:00" } },
                responsable: "$controles_ssoma.responsable_ssoma" } },
  { $sort: { dias_abierto: -1 } }
]).toArray(), ["orden", "trabajo", "estado_trabajo", "riesgo", "dias_abierto", "responsable", "accion"]);

// ---------------------------------------------------------------------------
// N11. Conformidad de las pruebas al primer intento
// Propósito: indicador de retrabajo por tipo de prueba, calculado sobre los
// intentos guardados en cada bitácora.
// Esperado: temperatura 0 % al primer intento (2 intentos); presión y
// caudal 100 % (igual que la consulta relacional Q16).
// ---------------------------------------------------------------------------
tabla("N11. Pruebas conformes al primer intento (Ramos)", keelDb.bitacoras_campo.aggregate([
  { $match: { id_tenant: TENANT } },
  { $unwind: "$pruebas_tecnicas" },
  { $group: {
      _id: { tipo: "$pruebas_tecnicas.tipo_prueba", trabajo: "$id_trabajo_sql", parametro: "$pruebas_tecnicas.parametro" },
      intentos: { $max: "$pruebas_tecnicas.numero_intento" },
      ok_primero: { $max: { $cond: [{ $and: [{ $eq: ["$pruebas_tecnicas.numero_intento", 1] }, { $eq: ["$pruebas_tecnicas.resultado", "Conforme"] }] }, 1, 0] } }
  } },
  { $group: { _id: "$_id.tipo", pruebas: { $sum: 1 }, conformes_primer_intento: { $sum: "$ok_primero" }, max_intentos: { $max: "$intentos" } } },
  { $project: { _id: 0, tipo_prueba: "$_id", pruebas: 1, conformes_primer_intento: 1,
                primer_intento_pct: { $round: [{ $multiply: [100, { $divide: ["$conformes_primer_intento", "$pruebas"] }] }, 1] }, max_intentos: 1 } },
  { $sort: { primer_intento_pct: 1, tipo_prueba: 1 } }
]).toArray(), ["tipo_prueba", "pruebas", "conformes_primer_intento", "primer_intento_pct", "max_intentos"]);

// ---------------------------------------------------------------------------
// N12. Ítems incumplidos del checklist SSOMA dinámico ($objectToArray)
// Propósito: cada riesgo tiene su propio checklist (patrón polimórfico);
// esta consulta lo convierte en pares clave-valor para listar los ítems en
// false sin conocer de antemano sus nombres.
// Esperado: guantes criogénicos (OS-2026-0018, cerrado) y baranda y
// señalización (OS-2026-0021, abierto).
// ---------------------------------------------------------------------------
tabla("N12. Items incumplidos del checklist SSOMA (Ramos)", keelDb.bitacoras_campo.aggregate([
  { $match: { id_tenant: TENANT } },
  { $unwind: "$controles_ssoma" },
  { $project: { _id: 0, orden: "$numero_orden", riesgo: "$controles_ssoma.riesgo", estado: "$controles_ssoma.estado",
                items: { $objectToArray: "$controles_ssoma.checklist_dinamico" } } },
  { $unwind: "$items" },
  { $match: { "items.v": false } },
  { $project: { orden: 1, riesgo: 1, item_incumplido: "$items.k", estado_control: "$estado" } },
  { $sort: { orden: 1, item_incumplido: 1 } }
]).toArray(), ["orden", "riesgo", "item_incumplido", "estado_control"]);

print("Consultas de BD_Keel_NoSQL completadas.");
