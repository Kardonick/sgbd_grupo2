// Requiere la carga de volumen del inquilino 3. Solo lee datos.
const keelDb = db.getSiblingDB("BD_Keel_NoSQL");
const tenant = NumberInt(3);
const parametro = NumberInt(100001);
const inspecciones = keelDb.inspecciones_tecnicas;
const bitacoras = keelDb.bitacoras_campo;
const historial = { id_tenant: tenant, "embarcacion_resumen.id_embarcacion_sql": parametro };
const proyeccionHistorial = {
  _id: 0, id_inspeccion_sql: 1, fecha_inspeccion: 1, id_solicitud_sql: 1, observaciones_generales: 1
};
const avanceOrden = [
  { $match: { id_tenant: tenant, id_orden_sql: parametro } },
  { $unwind: "$registros_avance" },
  { $group: {
    _id: "$id_trabajo_sql",
    estado: { $first: "$estado_actual" },
    avances: { $sum: 1 },
    ultimo_porcentaje: { $max: "$registros_avance.porcentaje_avance" },
    ultimo_reporte: { $max: "$registros_avance.fecha_hora" }
  } },
  { $sort: { _id: 1 } }
];

function etapa(plan) {
  if (plan.stage === "COLLSCAN" || plan.stage === "IXSCAN") return plan.stage;
  for (const valor of Object.values(plan)) {
    if (valor !== null && typeof valor === "object") {
      const encontrada = etapa(valor);
      if (encontrada) return encontrada;
    }
  }
}

async function medir(caso, variante, esperado, filas, consultar) {
  await consultar(); // Calentar la caché.
  const resultados = [];
  for (let n = 0; n < 5; n++) {
    const explain = await consultar();
    const pasos = Array.isArray(explain.stages) ? explain.stages : [];
    const cursor = pasos.find((paso) => paso.$cursor)?.$cursor ?? explain;
    const stats = cursor.executionStats;
    const medicion = {
      etapa: etapa(cursor.queryPlanner.winningPlan),
      documentos: Number(stats.totalDocsExamined),
      claves: Number(stats.totalKeysExamined),
      filas: Number(pasos.at(-1)?.nReturned ?? stats.nReturned),
      ms: Number(stats.executionTimeMillis)
    };
    if (medicion.etapa !== esperado || medicion.filas !== filas) {
      throw new Error(caso + " " + variante + ": " + JSON.stringify(medicion));
    }
    resultados.push(medicion);
  }
  const { etapa: acceso, documentos, claves } = resultados[0];
  const tiempos = resultados.map((resultado) => resultado.ms);
  const mediana = [...tiempos].sort((a, b) => a - b)[2];
  print([caso, variante, acceso, documentos, claves, filas, mediana, tiempos.join(", ")].join(" | "));
}

(async () => {
  if (!inspecciones.findOne(historial) || !bitacoras.findOne(avanceOrden[0].$match)) {
    throw new Error("Ejecute primero carga_volumen_bd_keel_nosql.js.");
  }

  print("MongoDB " + keelDb.version() + " | inquilino 3 | embarcación y orden 100001");
  print("Caso | variante | etapa | documentos | claves | filas | mediana ms | cinco tiempos ms");
  for (const [variante, etapaEsperada, v2, v3] of [
    ["sin índice", "COLLSCAN", { $natural: 1 }, { $natural: 1 }],
    ["con índice", "IXSCAN", "ix_insp_tenant_embarcacion_fecha", "uq_bitacora_tenant_orden_trabajo"]
  ]) {
    await medir("V2", variante, etapaEsperada, 30,
      async () => inspecciones.find(historial, proyeccionHistorial).sort({ fecha_inspeccion: -1 }).hint(v2).explain("executionStats"));
    await medir("V3", variante, etapaEsperada, 3,
      async () => bitacoras.explain("executionStats").aggregate(avanceOrden, { hint: v3 }));
  }

  print("\n== Resultados V2");
  const resultadoV2 = inspecciones.find(historial, proyeccionHistorial).sort({ fecha_inspeccion: -1 }).toArray();
  for (const d of resultadoV2) {
    const fecha = d.fecha_inspeccion.toISOString().slice(0, 10);
    print([d.id_inspeccion_sql, fecha, d.id_solicitud_sql, d.observaciones_generales].join("|"));
  }

  const resultadoV3 = bitacoras.aggregate(avanceOrden).toArray();
  print("\n== Resultados V3");
  for (const d of resultadoV3) {
    // Los avances de la prueba fueron generados en hora de Lima (UTC-05:00).
    const horaLima = new Date(d.ultimo_reporte.getTime() - 5 * 3600000);
    const fecha = horaLima.toISOString().slice(0, 19).replace("T", " ");
    print([d._id, d.estado, d.avances, Number(d.ultimo_porcentaje).toFixed(2), fecha].join("|"));
  }
  const avancesV3 = resultadoV3.reduce((total, trabajo) => total + Number(trabajo.avances), 0);
  if (avancesV3 !== 6) throw new Error("V3 debe devolver 6 avances en total.");
  print("V3: " + resultadoV3.length + " trabajos, " + avancesV3 + " avances");

  // storageSize y totalIndexSize se leen del disco: fsync fuerza un checkpoint de
  // WiredTiger para que no salgan casi en cero justo después de la carga.
  keelDb.adminCommand({ fsync: 1 });
  print("\nEspacio | documentos | size (MiB) | storageSize (MiB) | totalIndexSize (MiB)");
  const mib = (bytes) => (Number(bytes) / 1024 ** 2).toFixed(3);
  const totales = [0, 0, 0, 0];
  for (const nombre of ["inspecciones_tecnicas", "bitacoras_campo", "informes_tecnicos"]) {
    const { count, size, storageSize, totalIndexSize } = keelDb.getCollection(nombre).stats();
    [count, size, storageSize, totalIndexSize].forEach((valor, i) => { totales[i] += Number(valor); });
    print([nombre, count, mib(size), mib(storageSize), mib(totalIndexSize)].join(" | "));
  }
  print(["TOTAL", totales[0], ...totales.slice(1).map(mib)].join(" | "));
})();
