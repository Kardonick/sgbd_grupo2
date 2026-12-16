// Carga opcional del inquilino 3. Requiere la carga base de MongoDB.
// Los identificadores y las fechas reproducen carga_volumen_bd_keel.sql.
// Seleccionar 100, 1000 o estres (por defecto) con KEEL_NIVEL_VOLUMEN.
const keelDb = db.getSiblingDB("BD_Keel_NoSQL");
const tenant = NumberInt(3);
const base = 100000;
const lote = 5000;
const nivel = process.env.KEEL_NIVEL_VOLUMEN ?? "estres";
const escala = new Map([["100", 13700 / 333000], ["1000", 137000 / 333000], ["estres", 1]]).get(nivel);
if (escala === undefined) throw new Error("KEEL_NIVEL_VOLUMEN debe ser 100, 1000 o estres.");

const clientes = Math.round(300 * escala);
const embarcaciones = Math.round(1000 * escala);
const empleados = Math.max(11, Math.round(100 * escala));
const solicitudes = Math.round(30000 * escala);
const ordenes = Math.round(20000 * escala);
const trabajos = Math.round(50000 * escala);
const especialidad = "Refrigeracion";

const id = (n) => NumberInt(base + n);
const pad = (n, ancho) => String(n).padStart(ancho, "0");
const ciclo = (n, total) => (n - 1) % total + 1;
const naveSolicitud = (n) => n <= 30 ? 1 : (n - 31) % (embarcaciones - 1) + 2;
const ordenTrabajo = (n) => n <= 3 ? 1 : (n - 4) % (ordenes - 1) + 2;
const numeroTrabajo = (n) => n <= 3 ? n : Math.floor((n - 4) / (ordenes - 1)) + 1;
const tecnico = (n) => empleado(11 + (n - 1) % (empleados - 10));

function fecha(n, dias, hora = 0) {
  // SQL Server guarda horas locales de Lima en DATETIME2.
  const diasDesdeInicio = n <= 30 ? (n - 1) * 20 : Math.floor((n - 1) / 50);
  return new Date(Date.UTC(2025, 0, 1 + diasDesdeInicio + dias, hora + 5));
}

function cliente(n) {
  return {
    id_cliente_sql: id(n),
    razon_social: "Pesquera Volumen " + pad(n, 3) + " S.A.C.",
    ruc: "207" + pad(n, 8)
  };
}

function embarcacion(n) {
  return {
    id_embarcacion_sql: id(n),
    nombre: "E/P Volumen " + pad(n, 4),
    matricula: "VO-" + pad(n, 5) + "-PM",
    puerto_base: ["Callao", "Chimbote", "Paita"][ciclo(n, 3) - 1]
  };
}

function empleado(n) {
  return {
    id_empleado_sql: id(n),
    nombre_completo: (n <= 10 ? "Jefe" : "Tecnico") + " Volumen " + pad(n, 3)
  };
}

function numeroOrden(n) {
  return "OS-2025-" + pad(n, 5);
}

function inspeccion(n) {
  const e = naveSolicitud(n);
  return {
    id_tenant: tenant,
    id_inspeccion_sql: id(n),
    id_solicitud_sql: id(n),
    fecha_inspeccion: fecha(n, 1),
    cliente_resumen: cliente(ciclo(e, clientes)),
    embarcacion_resumen: embarcacion(e),
    inspector: { ...tecnico(n), especialidad },
    equipos_inspeccionados: [{
      id_equipo_sql: id(e),
      tipo_equipo: "Sistema RSW",
      marca: "Bitzer",
      modelo: "RSW-" + pad(e, 4),
      ubicacion_a_bordo: "Sala de maquinas",
      estado_hallazgo: "Con observaciones",
      mediciones_tecnicas: [
        { parametro: "Temperatura de bodega", valor: NumberInt(2), unidad: "C", dentro_de_rango: false },
        { parametro: "Presion de succion", valor: NumberDecimal("3.1"), unidad: "bar", dentro_de_rango: false }
      ]
    }],
    observaciones_generales: "Inspeccion del sistema RSW por la solicitud " + (base + n),
    alcance_recomendado: ["Revision y reparacion del sistema de refrigeracion"],
    costo_inspeccion: { monto: NumberDecimal("150.00"), moneda: "PEN" }
  };
}

function bitacora(n) {
  const o = ordenTrabajo(n);
  const responsable = tecnico(n);
  const avance = (dia, descripcion, estado, porcentaje) => ({
    fecha_hora: fecha(o, dia, 17),
    id_empleado_sql: responsable.id_empleado_sql,
    tecnico: responsable.nombre_completo,
    descripcion,
    estado_reportado: estado,
    porcentaje_avance: NumberInt(porcentaje)
  });
  return {
    id_tenant: tenant,
    id_orden_sql: id(o),
    numero_orden: numeroOrden(o),
    id_trabajo_sql: id(n),
    especialidad,
    responsable,
    estado_actual: "Terminado",
    porcentaje_avance_actual: NumberInt(100),
    registros_avance: [
      avance(5, "Avance parcial del trabajo " + (base + n), "En ejecucion", 50),
      avance(6, "Trabajo " + (base + n) + " terminado y probado", "Terminado", 100)
    ],
    controles_ssoma: [],
    pruebas_tecnicas: [],
    ultima_actualizacion: fecha(o, 6, 17)
  };
}

function informe(n) {
  const e = naveSolicitud(n);
  const c = cliente(ciclo(e, clientes));
  const nave = embarcacion(e);
  const resumenTrabajos = [];
  const primero = n === 1 ? 1 : n + 2;
  const ultimo = n === 1 ? 3 : trabajos;
  const salto = n === 1 ? 1 : ordenes - 1;
  for (let t = primero; t <= ultimo; t += salto) {
    resumenTrabajos.push({
      id_trabajo_sql: id(t),
      descripcion: "Trabajo " + numeroTrabajo(t) + " de la orden " + numeroOrden(n),
      especialidad,
      estado: "Terminado"
    });
  }
  return {
    id_tenant: tenant,
    id_informe_sql: id(n),
    id_orden_sql: id(n),
    numero_orden: numeroOrden(n),
    fecha_emision: fecha(n, 8),
    cliente_nave: {
      id_cliente_sql: c.id_cliente_sql,
      razon_social: c.razon_social,
      embarcacion: nave.nombre,
      matricula: nave.matricula
    },
    jefe_tecnico: empleado(ciclo(n, 10)),
    resumen_ejecutivo: {
      problema_inicial: "Falla de refrigeracion reportada en la solicitud " + (base + n),
      diagnostico: "Valvula de expansion y filtro secador defectuosos."
    },
    subset_trabajos_resumen: resumenTrabajos,
    subset_pruebas_validadas: [],
    conformidad: { estado: "Conforme", fecha_conformidad: fecha(n, 9), medio: "Correo" }
  };
}

const cargas = [
  { nombre: "inspecciones_tecnicas", cantidad: solicitudes, generar: inspeccion },
  { nombre: "bitacoras_campo", cantidad: trabajos, generar: bitacora },
  { nombre: "informes_tecnicos", cantidad: ordenes, generar: informe }
];

// Revisar las tres colecciones antes de insertar el primer lote.
for (const { nombre } of cargas) {
  const [info] = keelDb.getCollectionInfos({ name: nombre });
  const coleccion = keelDb.getCollection(nombre);
  if (!info?.options.validator?.$jsonSchema ||
      (info.options.validationLevel ?? "strict") !== "strict" ||
      (info.options.validationAction ?? "error") !== "error") {
    throw new Error("Falta el validador strict/error de " + nombre);
  }
  if (!coleccion.findOne({ id_tenant: NumberInt(1) }) || coleccion.findOne({ id_tenant: tenant })) {
    throw new Error("Se requiere la carga base y un inquilino 3 vacío en " + nombre);
  }
}

print("Nivel de volumen: " + nivel);
print("V1 | colección | lote | documentos | ms");
let totalMs = 0;
let totalDocumentos = 0;
for (const { nombre, cantidad, generar } of cargas) {
  const coleccion = keelDb.getCollection(nombre);
  let coleccionMs = 0;
  for (let primero = 1; primero <= cantidad; primero += lote) {
    const documentos = Array.from({ length: Math.min(lote, cantidad - primero + 1) },
      (_, offset) => generar(primero + offset));
    const inicio = Date.now();
    coleccion.insertMany(documentos, { ordered: false });
    const ms = Date.now() - inicio;
    coleccionMs += ms;
    print(["V1", nombre, Math.ceil(primero / lote), documentos.length, ms].join(" | "));
  }
  const insertados = coleccion.countDocuments({ id_tenant: tenant });
  if (insertados !== cantidad) {
    throw new Error(nombre + ": se esperaban " + cantidad + " documentos y se obtuvieron " + insertados);
  }
  totalMs += coleccionMs;
  totalDocumentos += insertados;
  print(["Subtotal", nombre, insertados, coleccionMs + " ms"].join(" | "));
}
print(["TOTAL", totalDocumentos + " documentos", totalMs + " ms en insertMany"].join(" | "));
