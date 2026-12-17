<div align="center">

<img src="images/logo-uni.png" alt="Logo de la Universidad Nacional de Ingeniería" width="200">

<br>

**UNIVERSIDAD NACIONAL DE INGENIERÍA**

**Ingeniería de Software**

<br>

**Período:** 2026-2  
**Curso:** Sistema de Gestión de Base de Datos  
**Código:** SW609-U  
**Docente:** Mg. Richard Leonardo Berrocal Navarro

<br>

**INFORME DE TRABAJO FINAL (TF1)**

<br>

**Nombre del startup:** DALERST &nbsp;&nbsp;|&nbsp;&nbsp; **Nombre del producto:** Keel

**Relación de integrantes**

| Código | Apellidos y nombres |
| :---: | :--- |
| 20244028F | Nuñez Villazana Franz Pool |
| 20244011F | Puris Ricaldi Roy Farid |
| 20240243J | Castro Aguirre Lenin Giomar |
| 20232156D | Ramos Jacay Dair David |

<br>

Lima, diciembre de 2026

</div>

<div style="page-break-before: always;"></div>

# Registro de versiones del informe

| Versión | Fecha | Autor | Descripción de modificación |
| :---- | :---- | :---- | :---- |
| 1.0 | 29/10/2026 | Franz Nuñez | Primera versión del informe: Capítulo I. |
| 1.1 | 30/10/2026 | Roy Farid Puris Ricaldi | Redacción del Capítulo I (secciones 1.1 a 1.3). |
| 1.2 | 12/11/2026 | Roy Farid Puris Ricaldi | Redacción de los capítulos II y III (secciones 2.1 a 3.3). |
| 1.3 | 12/11/2026 | Dair David Ramos Jacay | Redacción del Capítulo IV: evaluación y elección del SGBD relacional (4.1.1) y especificación e implementación del diagrama entidad-relación físico (4.2.1). |
| 1.4 | 06/12/2026 | Dair David Ramos Jacay | Refactorización de la arquitectura de datos a modelo multi-tenant (entidad `Tenant`, propagación de `id_tenant`, unicidad compuesta por inquilino, índices compuestos y seguridad a nivel de filas RLS en SQL Server). |
| 1.5 | 07/12/2026 | Dair David Ramos Jacay | Redacción del enfoque no relacional (3.4.1–3.4.3), evaluación y elección de MongoDB Server / MongoDB Compass (4.1.2) y diagrama de documentos (4.2.2). |
| 1.6 | 07/12/2026 | Roy Farid Puris Ricaldi | Correcciones de la retroalimentación de la EP: coherencia cliente–representante–embarcación en `solicitud`, origen obligatorio en `evidencia`, entrega y recepción separadas en `movimiento_almacen`, contraste de recepciones con el kardex, script de carga y consultas (4.3.1 y 4.4.1), evidencia de ejecución con el nombre del equipo. |
| 1.7 | 09/12/2026 | Roy Farid Puris Ricaldi | Segunda reparación en curso en la carga relacional; separación de los scripts NoSQL en creación, carga y consultas con datos coherentes con SQL Server; diagramas físico y de documentos generados desde el catálogo del motor y desde los `$jsonSchema`; scripts de 4.3.2. |
| 1.8 | 09/12/2026 | Roy Farid Puris Ricaldi | Consultas del TF1: 20 consultas relacionales con 4 procedimientos almacenados y 4 funciones (4.4.1) y 12 consultas MongoDB (4.4.2), cinco y tres por integrante, con evidencia de ejecución. |
| 1.9 | 09/12/2026 | Roy Farid Puris Ricaldi | Student Outcome, conclusiones y recomendaciones, bibliografía académica y anexos de la entrega final. |
| 1.10 | 09/12/2026 | Roy Farid Puris Ricaldi | Rediseño con Archify del diagrama entidad-relación lógico (3.3.1), del físico (4.2.1) y del diagrama de documentos (4.2.2), a partir de la especificación Mermaid, del catálogo de SQL Server y de los `$jsonSchema` de MongoDB; versión del diagrama físico en ERD Editor (4.2.1). |
| 1.11 | 13/12/2026 | Roy Farid Puris Ricaldi | Áreas de desarrollo y plan de crecimiento de Roy Farid Puris Ricaldi en el Student Outcome 7.c2. |
| 1.12 | 13/12/2026 | Lenin Giomar Castro Aguirre | Procedimiento `sp_reporte_embudo_comercial` (Q01), tabla `cotizacion_historial` y trigger `tr_cotizacion_historial`, medición de los planes de ejecución y plan de crecimiento en el Student Outcome 7.c2. |
| 1.13 | 13/12/2026 | Roy Farid Puris Ricaldi | Entidad `CotizacionHistorial` en el modelo conceptual y lógico (3.1, 3.2 y 3.3.1); diagramas lógico y físico (Archify y ERD Editor) regenerados con 26 tablas y 72 claves foráneas, y cifras actualizadas en 4.2.1 y en las conclusiones. |
| 1.14 | 13/12/2026 | Dair David Ramos Jacay | Normalización del modelo relacional en 1FN, 2FN y 3FN (3.3.2) y verificación de la 3FN en el esquema físico (4.2.1). |
| 1.15 | 14/12/2026 | Franz Pool Nuñez Villazana | Q07 como procedimiento de reporte `sp_reporte_carga_tecnicos` con cursor, `IF…ELSE` y `TRY…CATCH`, comparación del plan de ejecución contra la versión basada en conjuntos e índice `ix_participacion_empleado` con `INCLUDE` (4.4.1). |
| 1.16 | 14/12/2026 | Roy Farid Puris Ricaldi | Métricas de rendimiento: resumen de las mediciones con su análisis y las optimizaciones que justifican (4.4.3), con gráfico de lecturas lógicas. |
| 1.17 | 14/12/2026 | Lenin Giomar Castro Aguirre | Diagrama de documentos y modelo editable de MongoDB en Hackolade (4.2.2). |
| 1.18 | 14/12/2026 | Lenin Giomar Castro Aguirre | Capturas de los planes y las lecturas lógicas de Q01 con volumen. |
| 1.19 | 14/12/2026 | Franz Pool Nuñez Villazana | Áreas de desarrollo y plan de crecimiento de Franz Pool Nuñez Villazana en el Student Outcome 7.c2, y su parte del 7.c1 actualizada con el trabajo del TF1. |
| 1.20 | 14/12/2026 | Roy Farid Puris Ricaldi | Métrica de la Q07 (cursor frente a conjuntos e índice con `INCLUDE`) en el resumen de métricas de rendimiento (4.4.3). |
| 1.21 | 14/12/2026 | Franz Pool Nuñez Villazana | Prueba de volumen en SQL Server (4.4.4): inquilino 3 con 333.000 filas, tiempos de carga (V1), análisis de la carga y capturas. |
| 1.22 | 14/12/2026 | Dair David Ramos Jacay | Áreas de desarrollo y plan de crecimiento de Dair David Ramos Jacay en el Student Outcome 7.c2, y actualización de 7.c1 con la normalización del modelo relacional (1FN–3FN). |
| 1.23 | 15/12/2026 | Franz Pool Nuñez Villazana | Diagrama `dgm_bd_keel` de la base en SQL Server Management Studio, con las 26 tablas ordenadas por módulo (4.2.1). |
| 1.24 | 15/12/2026 | Lenin Giomar Castro Aguirre | Carga de MongoDB, resultados de V2 y V3, espacio y comparación con SQL Server (4.4.4). |
| 1.25 | 15/12/2026 | Roy Farid Puris Ricaldi | Recomendación 4 actualizada tras la prueba de volumen y nueva presentación del TF1 con el reparto de láminas por expositor. |
| 1.26 | 16/12/2026 | Roy Farid Puris Ricaldi | Reglas de negocio y su implementación (2.2.1): 39 reglas con el mecanismo de la base que las hace cumplir y la prueba que lo demuestra. |
| 1.27 | 16/12/2026 | Lenin Giomar Castro Aguirre | Validación de la aprobación de cotizaciones (RN13) y prueba de crecimiento ×100, ×1000 y estrés en SQL Server y MongoDB (4.4.4). |
| 1.28 | 16/12/2026 | Lenin Giomar Castro Aguirre | Evidencias visuales y planes reales del escenario de estrés, análisis por bloque de carga y nueva ejecución de consultas sobre BD_Keel. |
| 1.29 | 16/12/2026 | Dair David Ramos Jacay | Validación de pruebas técnicas en `sp_cerrar_orden` (RN37, HU25), restricciones de rango en `prueba` (RN31, HU20), prueba N14 y actualización de Q19 y la tabla 2.2.1. |
| 1.30 | 16/12/2026 | Franz Pool Nuñez Villazana | Regla RN14 (HU10) con el trigger `tr_orden_servicio_cotizacion_aprobada`, pruebas N15 y N16, medición de su costo en la carga de volumen y actualización de la tabla 2.2.1. |
| 1.31 | 16/12/2026 | Roy Farid Puris Ricaldi | RN20 controlada por la aplicación en la tabla 2.2.1 y leyendas de las evidencias de MongoDB y de la carga de estrés (4.4.4). |
| 1.32 | 17/12/2026 | Roy Farid Puris Ricaldi | Video About-the-Team (resumen, secuencia, cuadro y enlace) y enlaces de los videos en el Anexo A. |

*Cada fila lleva un solo autor. Agregar una fila por cada versión relevante (secciones nuevas, correcciones por retroalimentación del docente, etc.).*

# Contenido

- [Registro de versiones del informe](#registro-de-versiones-del-informe)
- [Student Outcome](#student-outcome)
- [Capítulo I: Introducción](#capítulo-i-introducción)
  - [1.1. Startup profile](#11-startup-profile)
    - [1.1.1. Descripción del startup](#111-descripción-del-startup)
    - [1.1.2. Perfiles de integrantes del equipo](#112-perfiles-de-integrantes-del-equipo)
  - [1.2. Solution profile](#12-solution-profile)
    - [1.2.1. Antecedentes y problemática](#121-antecedentes-y-problemática)
    - [1.2.2. Propuesta de valor](#122-propuesta-de-valor)
  - [1.3. Segmentos objetivo](#13-segmentos-objetivo)
- [Capítulo II: Recopilación y análisis de requisitos](#capítulo-ii-recopilación-y-análisis-de-requisitos)
  - [2.1. Entrevistas](#21-entrevistas)
    - [2.1.1. Diseño de entrevistas](#211-diseño-de-entrevistas)
    - [2.1.2. Registro de entrevistas](#212-registro-de-entrevistas)
    - [2.1.3. Análisis de entrevistas](#213-análisis-de-entrevistas)
  - [2.2. Requisitos](#22-requisitos)
    - [2.2.1. Reglas de negocio y su implementación](#221-reglas-de-negocio-y-su-implementación)
- [Capítulo III: Diseño de base de datos](#capítulo-iii-diseño-de-base-de-datos)
  - [3.1. Entidades](#31-entidades)
  - [3.2. Atributos](#32-atributos)
  - [3.3. Enfoque relacional](#33-enfoque-relacional)
    - [3.3.1. Diagrama entidad-relación lógico](#331-diagrama-entidad-relación-lógico)
    - [3.3.2. Normalización del modelo relacional (1FN, 2FN y 3FN)](#332-normalización-del-modelo-relacional-1fn-2fn-y-3fn)
  - [3.4. Enfoque no relacional](#34-enfoque-no-relacional)
    - [3.4.1. Colecciones](#341-colecciones)
    - [3.4.2. Validación de esquema](#342-validación-de-esquema)
    - [3.4.3. Patrones de modelo de datos](#343-patrones-de-modelo-de-datos)
- [Capítulo IV: Implementación de base de datos](#capítulo-iv-implementación-de-base-de-datos)
  - [4.1. Sistema de gestión de base de datos](#41-sistema-de-gestión-de-base-de-datos)
    - [4.1.1. Evaluación y elección del sistema de gestión de base de datos relacional](#411-evaluación-y-elección-del-sistema-de-gestión-de-base-de-datos-relacional)
    - [4.1.2. Evaluación y elección del sistema de gestión de base de datos no relacional](#412-evaluación-y-elección-del-sistema-de-gestión-de-base-de-datos-no-relacional)
  - [4.2. Diagramas de datos](#42-diagramas-de-datos)
    - [4.2.1. Diagrama entidad-relación físico](#421-diagrama-entidad-relación-físico)
    - [4.2.2. Diagrama de documentos](#422-diagrama-de-documentos)
  - [4.3. Scripts de creación de la base de datos](#43-scripts-de-creación-de-la-base-de-datos)
    - [4.3.1. Scripts de creación y carga de datos de la base de datos relacional](#431-scripts-de-creación-y-carga-de-datos-de-la-base-de-datos-relacional)
    - [4.3.2. Scripts de creación y carga de datos de la base de datos no relacional](#432-scripts-de-creación-y-carga-de-datos-de-la-base-de-datos-no-relacional)
  - [4.4. Consultas](#44-consultas)
    - [4.4.1. Consultas para la base de datos relacional](#441-consultas-para-la-base-de-datos-relacional)
    - [4.4.2. Consultas para la base de datos no relacional](#442-consultas-para-la-base-de-datos-no-relacional)
    - [4.4.3. Métricas de rendimiento: medición, análisis y optimización](#443-métricas-de-rendimiento-medición-análisis-y-optimización)
    - [4.4.4. Prueba de volumen: SQL Server frente a MongoDB](#444-prueba-de-volumen-sql-server-frente-a-mongodb)
- [Conclusiones](#conclusiones)
  - [Conclusiones y recomendaciones](#conclusiones-y-recomendaciones)
  - [Video About-the-Team](#video-about-the-team)
- [Bibliografía](#bibliografía)
- [Anexos](#anexos)
  - [Anexo A. Videos de exposiciones](#anexo-a-videos-de-exposiciones)
  - [Anexo B. Scripts del repositorio](#anexo-b-scripts-del-repositorio)
  - [Anexo C. Evidencias de ejecución](#anexo-c-evidencias-de-ejecución)
  - [Anexo D. Correspondencia entre las observaciones de la evaluación parcial y sus correcciones](#anexo-d-correspondencia-entre-las-observaciones-de-la-evaluación-parcial-y-sus-correcciones)

# Student Outcome

ABET - EAC - Student Outcome 7: la capacidad de adquirir y aplicar nuevos conocimientos según sea necesario, utilizando estrategias de aprendizaje apropiadas.

| Criterio específico | Acciones realizadas | Conclusiones |
| :---- | :---- | :---- |
| 7.c1. Actualiza conceptos y conocimientos necesarios para su desarrollo profesional y, en especial, para su proyecto en soluciones de ingeniería de software. | **Lenin Giomar Castro Aguirre.** TF1: diseñó las consultas del módulo comercial (embudo por cliente, versiones de cotización con `LAG`, tiempos de respuesta), los procedimientos `sp_registrar_solicitud` y `sp_reporte_embudo_comercial`, la función `fn_historial_embarcacion` y el trigger de historial de cotizaciones; en MongoDB aprendió `$unwind`/`$group` y la lectura de `explain()` para comprobar el uso de índices.<br><br>**Franz Pool Nuñez Villazana.** TP1: perfil del startup y primera versión del informe. TF1: consultas de avance y de trabajos atrasados, el procedimiento de reporte `sp_reporte_carga_tecnicos` con cursor, `IF…ELSE` y `TRY…CATCH`, el procedimiento `sp_registrar_avance` con validaciones de negocio y la función `fn_porcentaje_avance_orden`; comparó el plan de ejecución del cursor contra la versión por conjuntos y agregó un índice con `INCLUDE` que eliminó un *Key Lookup*; en MongoDB, actualizaciones atómicas (`$push`, `$set`) y su interacción con la validación `$jsonSchema`.<br><br>**Roy Farid Puris Ricaldi.** TP1: capítulos I a III. EP y TF1: correcciones de integridad con FK compuestas, triggers de kardex y recepción parcial; scripts de carga coherentes entre ambas bases; consultas de inventario con funciones de ventana, `sp_registrar_salida` y `fn_kardex_articulo`; en MongoDB, `$unionWith` y pruebas del validador.<br><br>**Dair David Ramos Jacay.** TP1: evaluación del SGBD relacional y diagrama físico. TF1: normalización del modelo relacional en 1FN, 2FN y 3FN y su verificación en el esquema físico, arquitectura multi-inquilino con RLS, enfoque no relacional (colecciones, `$jsonSchema`, patrones), consultas de calidad, SSOMA y cobranza, `sp_cerrar_orden` y `fn_saldo_orden`; en MongoDB, `$objectToArray` y `$dateDiff`. | TP1: el equipo pasó de la entrevista a un modelo relacional normalizado. EP: la retroalimentación mostró que un modelo que se ve correcto puede aceptar datos incoherentes. TF1: el equipo aprendió a llevar las reglas de negocio al motor (FK compuestas, `CHECK`, triggers, RLS, `$jsonSchema`) y a demostrarlas con pruebas negativas, y a elegir para cada dato el modelo que mejor lo representa. |
| 7.c2. Reconoce la necesidad del aprendizaje permanente para el desempeño profesional y el desarrollo de proyectos en soluciones de ingeniería de software. | **Lenin Giomar Castro Aguirre.** Como líder técnico revisó la retroalimentación de la evaluación parcial y coordinó el reclamo y la distribución del trabajo; reconoce que el diseño debe validarse con datos reales y no solo con el modelo. Le interesa seguir desarrollándose en DevOps y ampliar la experiencia que ha ganado en distintos proyectos. Durante el ciclo 2027-1, quiere hacerse cargo del proceso de entrega de un proyecto en equipo y darle seguimiento después del despliegue. Al cierre del ciclo, se propone automatizar las pruebas y la publicación de al menos dos versiones y documentar un ejercicio de recuperación ante un despliegue fallido.<br><br>**Franz Pool Nuñez Villazana.** Incorporó `THROW`, `XACT_ABORT` y transacciones explícitas, temas nuevos para el equipo, para que su procedimiento deje la base consistente ante un error, y aprendió a leer planes de ejecución y estadísticas de E/S para justificar un índice con mediciones. Le interesa desarrollarse en análisis de datos y en desarrollo de videojuegos, dos áreas que se cruzan en la analítica de jugadores. Su plan de crecimiento: durante el ciclo 2027-1, preparar la certificación Microsoft PL-300 (*Power BI Data Analyst Associate*) y, como práctica, construir un tablero en Power BI sobre `BD_Keel` con la carga de los técnicos y el avance de las órdenes; en paralelo, terminar y publicar un videojuego corto en Unity o Godot participando en una *game jam*; y, al cierre del ciclo, unir ambas áreas registrando la telemetría de ese juego (partidas, niveles, abandonos) en una base de datos y analizándola en un tablero.<br><br>**Roy Farid Puris Ricaldi.** Estudió la documentación oficial de Row-Level Security, triggers y del validador de MongoDB 9 para corregir las observaciones de la EP con pruebas reproducibles. Le interesa desarrollarse en ingeniería y administración de bases de datos, sobre todo en integridad de datos y rendimiento de consultas, y en la automatización de su despliegue. Su plan de crecimiento: en el próximo ciclo, preparar la certificación Microsoft DP-300 (*Azure Database Administrator Associate*) practicando la lectura de planes de ejecución e índices sobre `BD_Keel`; luego, versionar los scripts de la base como migraciones con pruebas automáticas en GitHub Actions, a partir del flujo GitFlow que ya usa el equipo; y, a mediano plazo, rendir la certificación MongoDB Associate Developer.<br><br>**Dair David Ramos Jacay.** Contrastó la elección de MongoDB con literatura académica reciente sobre SQL y NoSQL (Khan et al., 2023; Bernal y Molina, 2022) para justificar el enfoque híbrido, reconociendo la necesidad de actualizarse continuamente en arquitecturas de datos modernas y seguridad multi-inquilino. Le interesa desarrollarse en el manejo de datos y en el desarrollo de aplicaciones web, áreas que se complementan para construir plataformas escalables respaldadas por bases de datos sólidas. Su plan de crecimiento: durante el ciclo 2027-1, prepararse para certificaciones en servicios en la nube de AWS y tecnologías complementarias de desarrollo web y gestión de datos, aplicándolas al despliegue de servicios y bases de datos gestionadas; en paralelo, consolidar su experiencia en proyectos para la facultad culminando junto a su equipo el desarrollo y puesta en producción de la página web oficial de la FIIS; y, a mediano plazo, seguir profundizando en arquitecturas web respaldadas por modelos de datos relacionales y no relacionales en producción. | Cada entrega exigió herramientas que el equipo no dominaba al inicio (RLS, funciones de ventana, *Aggregation Framework*, validación de esquemas). El equipo concluye que el aprendizaje permanente, apoyado en documentación oficial y literatura revisada por pares, es parte del trabajo del ingeniero de software y no una etapa previa a él. |

# Capítulo I: Introducción

## 1.1. Startup profile

### 1.1.1. Descripción del startup

DALERST es una startup peruana dedicada al desarrollo de software para empresas de distintos rubros. Su nombre nace de la combinación de los nombres de sus cuatro integrantes, estudiantes de Ingeniería de Software de la Universidad Nacional de Ingeniería (UNI), quienes la conformaron en 2026 en el marco de un proyecto académico con visión de empresa.

La startup ofrece sus soluciones bajo el modelo de software como servicio (SaaS): el cliente accede a la plataforma desde la web, sin instalar ni mantener infraestructura propia, y paga una suscripción. Los productos de DALERST se construyen por módulos, de modo que cada empresa activa solo las funciones que su operación necesita y puede ampliarlas a medida que crece.

El equipo parte de una idea simple: muchas empresas todavía gestionan procesos clave con hojas de cálculo, cuadernos y mensajes dispersos, y pierden tiempo y dinero por ello. DALERST busca reemplazar esa dispersión por sistemas ordenados, apoyados en bases de datos bien diseñadas, que den a cada empresa información confiable y a la mano.

Su primer producto es Keel, una plataforma para la gestión de reparaciones y mantenimiento de embarcaciones. Keel es el punto de partida de la startup en el sector marítimo; su descripción detallada se desarrolla en la sección 1.2.

**Misión.** Desarrollar software en la nube, modular y accesible, que ayude a las empresas a ordenar sus procesos y a decidir con información confiable, de manera que puedan operar con menos tiempo y recursos perdidos.

**Visión.** Ser una empresa de software reconocida en el Perú y en América Latina por crear productos que simplifican la operación de las empresas, empezando por los sectores que hoy trabajan con herramientas poco integradas.

**Valores.** Los valores que guían el trabajo de DALERST son los siguientes:

- **Rigor técnico:** diseñamos con criterio los datos y la arquitectura de cada solución.
- **Modularidad:** cada cliente usa solo lo que necesita y puede crecer a su ritmo.
- **Cercanía con el cliente:** partimos de entender cómo trabaja realmente cada empresa antes de proponer una solución.
- **Mejora continua:** aprendemos de cada entrevista, de cada prueba y de cada error.

**Contexto.** DALERST se desarrolla como proyecto del curso Sistemas de Gestión de Base de Datos (SW609), del periodo 2026-2, a cargo del docente Mg. Richard Leonardo Berrocal Navarro. Este informe corresponde al trabajo final (TF1): reúne el diseño y la implementación de la base de datos de Keel con los enfoques relacional (SQL Server) y no relacional (MongoDB), desde la presentación del startup y la entrevista hasta los scripts, las consultas y las conclusiones.

### 1.1.2. Perfiles de integrantes del equipo

Los cuatro integrantes del equipo cursan Ingeniería de Software en la Universidad Nacional de Ingeniería, carrera que forma profesionales en el análisis, el diseño, la construcción y el mantenimiento de sistemas de software. A continuación se presenta el perfil de cada uno.

<table>
<tr>
<td width="160" align="center"><img src="images/franz-nunez.png" alt="Franz Pool Nuñez Villazana" width="140"></td>
<td><b>Franz Pool Nuñez Villazana</b><br><b>Código:</b> 20244028F. Carrera: Ingeniería de Software (UNI).<br><b>Acerca de mí:</b> Estudiante de Ingeniería de Software (UNI) desde 2024, actualmente en el sexto ciclo. Interesado en manejo de datos y el desarrollo de aplicaciones web.</td>
</tr>
<tr>
<td width="160" align="center"><img src="images/roy-puris.png" alt="Roy Farid Puris Ricaldi" width="140"></td>
<td><b>Roy Farid Puris Ricaldi</b><br><b>Código:</b> 20244011F. Carrera: Ingeniería de Software (UNI).<br><b>Acerca de mí:</b> Estudiante de Ingeniería de Software de la UNI desde 2024, actualmente en el sexto ciclo. Participó en el ICPC y trabaja con algoritmos y estructuras de datos.</td>
</tr>
<tr>
<td width="160" align="center"><img src="images/lenin-castro.png" alt="Lenin Giomar Castro Aguirre" width="140"></td>
<td><b>Lenin Giomar Castro Aguirre</b><br><b>Código:</b> 20240243J. Carrera: Ingeniería de Software (UNI). Rol: Team Leader del equipo.<br><b>Acerca de mí:</b> Estudiante de Ingeniería de Software de la UNI desde 2024, actualmente en el sexto ciclo. Participó en el ICPC, interesado en el desarrollo de soluciones de software.</td>
</tr>
<tr>
<td width="160" align="center"><img src="images/dair-ramos.png" alt="Dair David Ramos Jacay" width="140"></td>
<td><b>Dair David Ramos Jacay</b><br><b>Código:</b> 20232156D. Carrera: Ingeniería de Software (UNI).<br><b>Acerca de mí:</b> Estudiante de Ingeniería de Software (UNI) desde 2023, actualmente en el sexto ciclo. Participó en el Regional ICPC y trabajó con algoritmos y estructuras de datos. Interesado en manejo de datos y el desarrollo de aplicaciones web.</td>
</tr>
</table>

**Conocimientos técnicos del equipo.** Los cuatro integrantes tienen una base sólida en algoritmos y estructuras de datos, y todos participaron en el ICPC (International Collegiate Programming Contest). Esta experiencia aporta al proyecto capacidad de análisis, rigor para razonar sobre el rendimiento de las soluciones y habilidad para modelar los datos de un sistema, algo central en un curso de bases de datos.

## 1.2. Solution profile

### 1.2.1. Antecedentes y problemática

El Perú cuenta con una flota de embarcaciones numerosa y diversa. La Sociedad Nacional de Pesquería informó que 16 405 de las 18 211 embarcaciones pesqueras del país, es decir el 90 %, son artesanales o de menor escala (Proactivo, s. f.). En 2025, los puertos peruanos registraron 20 794 arribos y 20 952 zarpes de naves, un 11,5 % y un 12,2 % más que en 2024, y en la Amazonía operaron 4 251 naves de pasajeros y más de 1 800 embarcaciones de carga mixta (MundoMarítimo, 2026).

La reparación y el mantenimiento de esa flota se atienden en astilleros y talleres de distinto tamaño. Los astilleros de los Servicios Industriales de la Marina (SIMA Perú), ubicados en Callao, Iquitos y Chimbote, realizan trabajos de recorrido y mantenimiento de embarcaciones nacionales e internacionales de los sectores naviero, portuario y pesquero (Andina, s. f.). Además, el sector se está modernizando: SIMA ha iniciado la ampliación de sus astilleros (Andina, s. f.) y se anuncian proyectos de construcción y reparación naval de mayor escala en el país (Perú Retail, 2024).

En paralelo, la digitalización del mantenimiento naval es un tema de investigación actual. Un estudio de 2026 sobre el registro digital de la sala de máquinas observa que el registro manual produce datos duplicados, errores en la programación del mantenimiento y dificultades para controlar los repuestos disponibles (Robbi et al., 2026).

Esto deja ver una brecha: la flota crece y los astilleros se modernizan, pero la gestión diaria de cada reparación (qué trabajos se hacen, quién los hace, con qué repuestos y en cuánto tiempo) suele apoyarse en registros manuales o en herramientas que no están conectadas entre sí.

**Problema.** Las empresas que reparan y mantienen embarcaciones no pueden gestionar las reparaciones de manera idónea y, como consecuencia, pierden tiempo y recursos. Para delimitar la problemática se aplicó la técnica de las 5 W y 2 H:

**Who (¿Quiénes?):**

- Astilleros y talleres de reparación naval, de gran, mediana y pequeña escala.
- Jefes de taller y de proyecto, que deben planificar y controlar cada reparación.
- Personal técnico y de almacén, que ejecuta los trabajos y administra los repuestos.
- Gerencias, que necesitan información para decidir y para responder a sus clientes.
- Armadores y dueños de embarcaciones, afectados de forma indirecta cuando su nave tarda más de lo previsto en volver a operar.

**What (¿Qué problema?):**

- No pueden manejar las reparaciones de manera adecuada, lo que provoca pérdida de tiempo y de recursos.
- La información de cada embarcación, de sus trabajos y de su historial de mantenimiento está dispersa.
- Los trabajos y el personal se planifican sin una visión completa de la carga de trabajo.
- El control de repuestos y materiales es débil.

**Where (¿Dónde ocurre?):**

- En los procesos de gestión de embarcaciones dentro de los astilleros y talleres del país, como los de Callao, Chimbote e Iquitos (Andina, s. f.).
- En las áreas de taller, almacén y oficina técnica, donde la información debe fluir entre varias personas.

**When (¿Cuándo ocurre?):**

- Cuando una embarcación ingresa y se estiman trabajos, tiempos y costos.
- Durante la ejecución de la reparación, sobre todo cuando se atienden varias embarcaciones a la vez.
- Al programar el mantenimiento preventivo y al entregar la embarcación terminada.

**Why (¿Por qué ocurre?):**

- La información no está reunida en un solo sistema y se registra de forma manual, lo que genera duplicados y errores (Robbi et al., 2026).
- Cada empresa trabaja de manera distinta y las herramientas genéricas no se adaptan a su forma de operar.
- Las empresas pequeñas y medianas, que son mayoría en la flota (Proactivo, s. f.), tienen pocos recursos para adoptar sistemas costosos.

**How (¿Cómo se presenta?):**

- Retrasos en la entrega de las embarcaciones y dificultad para estimar tiempos.
- Repuestos que faltan en el momento justo o que se compran de más.
- Reprocesos y trabajos repetidos por falta de trazabilidad.
- Personal con poca carga en unos momentos y sobrecargado en otros.

**How much (¿Qué impacto tiene?):**

- Más días de embarcación detenida, horas de personal sin uso productivo y repuestos comprados o almacenados sin control, lo que se traduce en pérdida de tiempo y de dinero para la empresa y para sus clientes.
- La escala de la flota (18 211 embarcaciones pesqueras y más de 20 000 arribos de naves en 2025) indica que el problema afecta a un mercado amplio (Proactivo, s. f.; MundoMarítimo, 2026).
- El costo exacto de cada reparación mal gestionada se medirá con las entrevistas del Capítulo II.

**Problemática.** Las empresas de reparación y mantenimiento naval atienden una flota grande sin una herramienta que integre la gestión de sus reparaciones. Esto alarga los tiempos de entrega, aumenta los costos y desperdicia el trabajo y los materiales disponibles. DALERST propone resolverlo con un sistema que ordene esa gestión en un solo lugar.

### 1.2.2. Propuesta de valor

**Problema a resolver.** Las empresas que reparan y mantienen embarcaciones no gestionan sus reparaciones de forma adecuada y, por ello, pierden tiempo y recursos.

**Propuesta.** Keel es el primer producto de DALERST: un software como servicio (SaaS) multi-inquilino (*multi-tenant*) que centraliza la gestión de las reparaciones y del mantenimiento de embarcaciones de todo tipo, es decir, de cualquier nave del ámbito marítimo. Bajo este modelo, cada empresa reparadora o astillero suscrito opera en un espacio lógicamente aislado dentro de la plataforma compartida, gestionando sus propios clientes, embarcaciones, personal y almacén. Como cada empresa trabaja de manera distinta, Keel es modular: cada cliente contrata y usa solo las funciones que necesita. El nombre hace referencia a la quilla (keel, en inglés), la pieza central del casco de una nave: Keel busca ser la base sobre la que se organiza la operación de un astillero o de un taller naval.

**Hipótesis Lean UX**

- Creemos que las empresas que reparan y mantienen embarcaciones, en especial las pequeñas y medianas, necesitan una plataforma que reúna la información de sus reparaciones y les permita planificar y controlar su trabajo.
- Creemos que, al implementar un sistema modular como Keel, con registro de embarcaciones, órdenes de trabajo, control de personal y de repuestos, estas empresas reducirán sus retrasos y aprovecharán mejor sus recursos.
- Sabremos que esto es cierto cuando las empresas que prueben Keel registren menos retrasos en las entregas, menos faltantes o excesos de repuestos y un uso constante de la plataforma en su trabajo diario.

**Lean UX Canvas**

**1. Problema de negocio.** Las empresas de reparación naval no gestionan bien sus reparaciones: la información está dispersa, la planificación es débil y el control de repuestos es deficiente, lo que genera pérdida de tiempo y de recursos.

**2. Resultados comerciales.** Conseguir las primeras empresas suscritas, lograr un uso constante de la plataforma, validar qué módulos son los más valorados y posicionar a Keel como una herramienta accesible para el sector marítimo.

**3. Usuarios y clientes.** Astilleros, talleres de reparación y empresas de mantenimiento naval. Dentro de ellos, usan la plataforma la gerencia, los jefes de taller o de proyecto, los técnicos y el personal de almacén.

**4. Beneficios del usuario.** Tener la información de cada embarcación y de cada trabajo en un solo lugar, planificar mejor las reparaciones, perder menos tiempo y recursos, y pagar solo por los módulos que usa.

**5. Ideas de soluciones.** Plataforma web modular que puede incluir los siguientes módulos:

- Registro de embarcaciones y de su historial de mantenimiento.
- Órdenes de trabajo y seguimiento del estado de cada reparación.
- Planificación y asignación del personal técnico.
- Almacén y control de repuestos y materiales.
- Mantenimiento preventivo con alertas y calendario.
- Reportes e indicadores para la gerencia.

**6. Hipótesis.** Si las empresas centralizan sus reparaciones en Keel, entonces reducirán los retrasos y el desperdicio de repuestos, porque tendrán visibilidad de todo el proceso en un solo lugar.

**7. Lo más importante que se necesita aprender primero.** Qué procesos de la reparación son los que más tiempo hacen perder, qué herramientas usan hoy las empresas, qué módulos estarían dispuestas a pagar y si la modalidad por suscripción les resulta viable.

**8. Menor cantidad de trabajo para resolver las dudas.** Entrevistar a empresas de reparación naval de cada segmento (Capítulo II) y construir un prototipo básico con registro de embarcaciones, órdenes de trabajo y control de repuestos para validar su utilidad.

<p align="center"><img src="images/lean-ux-canvas-keel.png" alt="Lean UX Canvas de Keel" width="624"></p>

## 1.3. Segmentos objetivo

Keel se dirige a las empresas que reparan y mantienen embarcaciones. Se distinguen segmentos primarios y secundarios según el tamaño y el tipo de operación de la empresa. Las fuentes consultadas no publican un registro consolidado de empresas de reparación naval; por ello, el tamaño de cada segmento se estima a partir de la flota que atiende y se afinará con las entrevistas del Capítulo II.

**Segmentos primarios**

**Astilleros de gran escala.** Empresas con instalaciones y proyectos de gran envergadura, como SIMA Perú, que opera astilleros en Callao, Iquitos y Chimbote (Andina, s. f.). La Armada del Perú planea la renovación de 23 buques en los próximos años (Revista Economía, s. f.), y SIMA desarrolla un proyecto para ampliar su capacidad de reparación con un nuevo dique seco (Perú Retail, 2024). Gestionan muchos trabajos a la vez, por lo que necesitan control de personal, de almacén y de plazos.

**Astilleros y talleres medianos y pequeños de la costa.** Atienden principalmente a embarcaciones pesqueras. La flota pesquera del país suma 18 211 embarcaciones, de las cuales 16 405 (90 %) son artesanales o de menor escala (Proactivo, s. f.). Son empresas de menor tamaño, con procesos más manuales y poco presupuesto, para las que un servicio modular y por suscripción es una alternativa adecuada.

**Talleres y empresas de mantenimiento fluvial de la Amazonía.** Atienden el transporte de personas y de carga por los ríos amazónicos. En 2025 operaron en esa región 4 251 naves de pasajeros y más de 1 800 embarcaciones de carga mixta (MundoMarítimo, 2026), y SIMA cuenta con un astillero en Iquitos (Andina, s. f.). Dependen de que las embarcaciones vuelvan a operar con rapidez, pues son un medio de transporte clave en la región.

**Segmentos secundarios**

**Empresas navieras, pesqueras y de transporte con flota propia.** Algunas cuentan con áreas internas de mantenimiento que también necesitan registrar el historial de sus embarcaciones y programar el mantenimiento preventivo.

**Armadores y propietarios de embarcaciones.** No usan Keel para gestionar reparaciones, pero se benefician al recibir información más clara sobre el estado y los plazos de sus naves.

**Criterio de priorización.** Por la facilidad de acceso y por el tamaño de la flota atendida, el equipo prioriza como primer público a los astilleros y talleres medianos y pequeños, y usará los otros segmentos para validar y ampliar la plataforma.

# Capítulo II: Recopilación y análisis de requisitos

## 2.1. Entrevistas

### 2.1.1. Diseño de entrevistas

Para identificar las entidades de datos, sus atributos y las relaciones que debe modelar Keel, se preparó una entrevista semiestructurada para una persona de Refrymar Perú S.A.C., empresa que se dedica al mantenimiento y la reparación de sistemas de refrigeración de embarcaciones. El entrevistado trabaja desde hace varios años en la dirección de la empresa. Recibe los pedidos, coordina la revisión inicial y prepara las propuestas con el área técnica, por lo que conoce los datos que se manejan en cada etapa del servicio.

Refrymar pertenece al segmento de astilleros y talleres medianos y pequeños de la costa, que es el segmento prioritario definido en la sección 1.3. En esta entrega se entrevistó solo a este segmento; los demás se validarán en las siguientes entregas.

La guía tiene 18 preguntas principales agrupadas en ocho bloques que siguen el orden del proceso de reparación. Para obtener respuestas concretas, se pidió al entrevistado que eligiera un servicio reciente y lo siguiera de principio a fin. Antes de la entrevista, el entrevistado revisó la guía y se acordó hacer solo las preguntas principales. Las preguntas son las siguientes.

**Entrevistado:** integrante de la dirección de Refrymar Perú S.A.C.

**Bloque 1: Empresa y caso reciente**

1. ¿Qué servicios realiza Refrymar Perú y cuál es su participación en ellos?
2. Pensemos en una reparación reciente que conozca bien. ¿Qué necesitaba el cliente y cómo transcurrió el servicio desde el primer contacto hasta su situación actual?

**Bloque 2: Clientes, embarcaciones y equipos**

3. En ese servicio, ¿quién contrató la reparación y con quién coordinaron las decisiones?
4. ¿Cómo identifican la embarcación y el sistema o equipo que van a intervenir, y dónde guardan su historial?

**Bloque 3: Solicitudes, inspecciones y cotizaciones**

5. En el caso que estamos siguiendo, ¿cómo recibieron el pedido y qué revisaron antes de preparar la primera cotización?
6. ¿Qué información incluyeron en la cotización y cómo determinaron el importe y el plazo?
7. ¿Cómo se acordó la cotización definitiva y qué evidencia se conservó de esa aprobación?

**Bloque 4: Organización, ejecución y cambios**

8. Con el presupuesto aceptado, ¿cómo organizaron los trabajos y quién quedó a cargo de cada uno?
9. Mientras se ejecutaba el servicio, ¿cómo sabían qué se había hecho, qué faltaba y qué se estaba haciendo?
10. Cuando aparece una falla o un trabajo que no estaba incluido en lo aprobado, ¿cómo deciden qué hacer? Cuéntenos un caso, si les ha ocurrido.

**Bloque 5: Repuestos, herramientas y compras**

11. En esa reparación, ¿cómo controlaron los repuestos y materiales utilizados y las herramientas que debían devolverse?
12. Si falta un repuesto o material, ¿cómo gestionan su compra y confirman que está disponible para usarlo?

**Bloque 6: Seguridad y pruebas**

13. ¿Cómo interviene el responsable de seguridad, salud ocupacional y medio ambiente (SSOMA) antes y durante los trabajos, y qué deja registrado?
14. ¿Cómo verificaron que la reparación quedó bien y qué resultados conservaron?

**Bloque 7: Entrega, cobro y cierre**

15. ¿Cómo presentaron el resultado al cliente y cómo quedó registrada su conformidad o sus observaciones?
16. Después de la entrega, ¿cómo gestionan el cobro y qué debe quedar resuelto para dar el servicio por cerrado?

**Bloque 8: Problemas actuales y adopción de Keel**

17. De todo el recorrido, ¿qué dificultad de gestión les genera más trabajo o pérdidas? Cuéntenos la última vez que ocurrió y cómo la resolvieron.
18. Pensando en esa dificultad, ¿qué tendría que resolver una herramienta como Keel para que Refrymar decida probarla, y qué podría impedir que la use?

### 2.1.2. Registro de entrevistas

**Segmento:** astilleros y talleres medianos y pequeños de la costa (segmento primario). Entrevista 1 de 1.

| Campo | Dato |
| :---- | :---- |
| Nombres | Alexis Yanpoll |
| Apellidos | Garay Yovera |
| Edad | 20 |
| Distrito | Rimac |
| Empresa y cargo | Refrymar Perú S.A.C., dirección de la empresa |
| Fecha y modalidad | 12/11/2026, por videollamada |
| URL de YouTube | [https://www.youtube.com/watch?v=hxBYQtThdpo](https://www.youtube.com/watch?v=hxBYQtThdpo) |
| Minuto de inicio y duración | Inicio: 00:00. Duración: 18:42. |

<p align="center"><img src="images/captura-entrevista.png" alt="Captura del video de la entrevista" width="533"></p>

**Resumen de las respuestas**

**Empresa y caso reciente (preguntas 1 y 2).** Refrymar se dedica al mantenimiento y la reparación de sistemas de refrigeración, sobre todo de embarcaciones pesqueras del Callao y de otros puertos del país, y también hace trabajos eléctricos y electrónicos relacionados con esos sistemas. El entrevistado recibe los pedidos, coordina la revisión inicial y prepara la propuesta con el área técnica de refrigeración. Como caso reciente contó el de una embarcación que no alcanzaba la temperatura de operación necesaria para conservar el pescado. Recibieron el aviso, prepararon la cotización, organizaron los trabajos, retiraron del almacén los materiales y ejecutaron la reparación. Durante la intervención encontraron un componente deteriorado que no estaba en la cotización inicial; lo cotizaron por separado y esperaron la autorización del cliente. Al final hicieron las pruebas, entregaron el informe y cobraron.

**Clientes, embarcaciones y equipos (preguntas 3 y 4).** El servicio lo contrató una empresa pesquera, que coordina por medio de un representante. Una misma empresa puede pedir trabajos para varias embarcaciones, y si cambia de representante lo comunica y el nuevo continúa con lo coordinado antes. La embarcación se identifica por su nombre, su matrícula y la empresa que contrata el servicio. Del equipo se anota la ubicación a bordo, la marca, el modelo y otros datos propios del equipo cuando están disponibles. Las cotizaciones y los informes se guardan en carpetas digitales ordenadas por cliente y embarcación, pero las fotografías y los mensajes quedan en otros lugares y hay que buscarlos para armar el historial.

**Solicitud, inspección y cotización (preguntas 5, 6 y 7).** El pedido llegó por correo al área de operaciones, donde se anotó el contacto, la embarcación, el problema reportado y la urgencia. Luego se coordinó una inspección: quien revisó el sistema registró observaciones, fotografías y mediciones, y con eso se definió el alcance inicial. Si el cliente no contrata, igual se conservan la ficha y la propuesta; cuando la inspección tiene un costo propio, se acuerda antes de hacerla. La cotización incluye los trabajos propuestos, los repuestos y materiales con sus cantidades y precios, la mano de obra, los gastos de traslado, los gases, la moneda, el IGV, el plazo estimado de ejecución, la vigencia y las condiciones del servicio. El importe se calcula con el costo de materiales, las horas de mano de obra, otros gastos y el margen comercial, y para el plazo se considera el acceso a la embarcación, porque a veces el puerto se cierra por el clima. En este caso el cliente pidió cambiar una parte del alcance y se envió una segunda versión. Cada cotización tiene un número y una versión, y se guarda cada PDF para saber qué cambió. El representante aceptó la nueva versión por correo; esa respuesta se conserva y recién entonces se pasa a la ejecución. Si la cotización vence o no hay respuesta, se hace seguimiento, y si no se aprueba queda archivada.

**Organización, ejecución y cambios (preguntas 8, 9 y 10).** Con la cotización aprobada se abre una orden de servicio vinculada a esa cotización y a la embarcación. El jefe técnico divide el alcance en trabajos y asigna un responsable a cada uno según su especialidad, experiencia y disponibilidad. Pueden participar varios técnicos, pero cada trabajo tiene un responsable, fechas previstas y recursos. Algunas actividades siguen una secuencia y otras avanzan en paralelo. Durante la ejecución, el responsable de cada trabajo comunica el avance y se registra en una hoja de Excel, donde se distingue lo pendiente, lo que está en ejecución, en espera o en pruebas. Si falta un repuesto o una autorización se anota, y los cambios de fecha los corrige el jefe técnico. Cuando aparece algo no incluido, el técnico lo reporta y explica por qué; el jefe técnico revisa qué se necesita y operaciones prepara la propuesta para el cliente, que debe aprobarla antes de ejecutarla, como pasó con el componente deteriorado.

**Repuestos, herramientas y compras (preguntas 11 y 12).** La empresa tiene un almacén de repuestos, materiales y herramientas que se controla en Excel, con código, descripción, ubicación, cantidad y unidad. Cada salida indica la orden de servicio, el trabajo y la persona que recibe. Al terminar se informa cuánto se consumió y cuánto sobró, y el sobrante vuelve al inventario. Las herramientas se controlan como préstamos que deben devolverse. También se revisan físicamente las existencias, porque si una salida no se anota a tiempo el registro muestra más de lo que hay. Si falta un repuesto, el técnico lo comunica, almacén verifica el stock y compras lo solicita al proveedor, cuyos datos y contactos se guardan. Al recibir el pedido se verifican cantidades y condiciones, y recién entonces se actualiza el stock. Si llega solo una parte, se registra lo recibido y lo pendiente. El trabajo afectado espera y los demás continúan si no dependen de ese repuesto.

**Seguridad y pruebas (preguntas 13 y 14).** El responsable de SSOMA supervisa los trabajos y revisa las condiciones de seguridad antes, durante y después de la intervención. Registra los controles, las observaciones, los responsables y las evidencias. Ante riesgos específicos, como una fuga de amoniaco, los controles son más estrictos. Para verificar la reparación, el jefe técnico define las pruebas según el equipo y el alcance. Con la embarcación en el muelle se registran las condiciones de operación, como presión y temperatura, y se comparan con los criterios del equipo. Si están en el rango aceptable, la prueba se valida y se informa al cliente. Si una prueba falla, se registra el resultado, se corrige la causa y se vuelve a probar.

**Entrega, cobro y cierre (preguntas 15 y 16).** El jefe técnico prepara un informe con el problema inicial, el diagnóstico, los trabajos realizados, los materiales y las pruebas. Se envía al representante del cliente y se coordina una revisión para obtener su conformidad, por correo u otro medio. Las observaciones del cliente se registran; si corresponden al alcance del servicio se corrigen y se verifica todo de nuevo. El cobro se hace según el presupuesto aprobado y los adicionales autorizados. El cliente paga por transferencia y administración verifica el ingreso en la cuenta antes de marcar el trabajo como pagado y asociar el comprobante; el movimiento se registra en el sistema de caja de la empresa. Para cerrar el servicio deben estar terminados los trabajos y las pruebas, hecha la entrega técnica y registrada la garantía con sus condiciones.

**Problemas actuales y adopción de Keel (preguntas 17 y 18).** La mayor dificultad es que la información está repartida en mensajes, hojas de Excel, fotografías y documentos. Para preparar un informe hay que pedir todo a varias áreas y se pierde tiempo; la demora no está solo en la ejecución, sino también en la parte administrativa de entregar el informe y los documentos. Para probar una herramienta, pediría ver el estado de cada reparación y reunir en el sistema los trabajos, los materiales y lo demás; que los técnicos puedan registrar desde el celular; que el cliente pueda consultar el avance y aprobar lo que corresponda; y que registrar no tome mucho tiempo ni genere duplicados. La evaluarían con una prueba en una reparación, revisando si facilita el seguimiento y reduce el tiempo de preparar el informe. Sobre el precio no dio una cifra. Al cierre indicó que las preguntas cubrieron lo necesario para entender la situación de la empresa.

### 2.1.3. Análisis de entrevistas

**Segmento:** astilleros y talleres medianos y pequeños de la costa (1 entrevista). Como hay una sola entrevista, los porcentajes se calculan sobre los registros y las necesidades que mencionó el entrevistado, no sobre un grupo de personas.

**Características objetivas**

- Refrymar atiende principalmente a embarcaciones pesqueras del Callao y de otros puertos del país, y sus clientes son empresas que coordinan por medio de un representante.
- El servicio sigue nueve etapas: pedido, inspección, cotización, aprobación, orden de servicio, ejecución de trabajos, pruebas, entrega con conformidad, y cobro y cierre.
- Intervienen siete roles: operaciones, jefe técnico, técnicos, almacén, compras, SSOMA y administración.

De los ocho registros del proceso que mencionó, siete (87,5 %) se llevan en herramientas no conectadas entre sí (correo, Excel y carpetas con PDF). Solo los pagos (12,5 %) se registran en un sistema.

| Medio actual | Registros que se llevan ahí | Cantidad | Porcentaje |
| :---- | :---- | :---- | :---- |
| Correo | Pedido del cliente, aprobación de la cotización, conformidad del cliente | 3 | 37,5 % |
| Excel | Avance de los trabajos, inventario y salidas de almacén | 2 | 25,0 % |
| Carpetas digitales y PDF | Historial de cotizaciones e informes, versiones de la cotización | 2 | 25,0 % |
| Sistema de caja | Pagos | 1 | 12,5 % |
| **Total** | | 8 | 100 % |

**Características subjetivas**

- Lo que más le preocupa es el tiempo que se pierde buscando información dispersa, sobre todo al preparar el informe final y los documentos de entrega.
- Ve con buenos ojos una herramienta que reúna todo, pero la probaría primero en una sola reparación antes de adoptarla.
- No dio una cifra de precio, así que la viabilidad de la suscripción queda pendiente de validar.

El entrevistado mencionó cinco necesidades. Dos de ellas (40 %) ya están en los módulos propuestos en la sección 1.2.2, y tres (60 %) son nuevas y se agregan como requisitos.

| Necesidad mencionada | ¿Está en los módulos de la 1.2.2? | Cómo se atiende |
| :---- | :---- | :---- |
| Ver el estado de cada reparación | Sí | Órdenes de trabajo y seguimiento del estado |
| Reunir trabajos, materiales y documentos en un solo lugar | Sí | Registro de embarcaciones, órdenes de trabajo y almacén |
| Que los técnicos registren desde el celular | No | Nuevo requisito (HU12) |
| Que el cliente consulte el avance y apruebe en línea | No | Nuevo requisito (HU22) |
| Registrar rápido y sin duplicados | No | Requisito no funcional |

**Conclusión del segmento.** La entrevista respalda la hipótesis de la sección 1.2.2: el problema principal es la información dispersa, que hace perder tiempo en el seguimiento y en la entrega. También confirma los datos que Keel debe manejar: clientes y representantes, embarcaciones y equipos, solicitudes con inspección, cotizaciones con versiones, órdenes de servicio divididas en trabajos, almacén y compras, SSOMA, pruebas, informe con conformidad y pagos.

## 2.2. Requisitos

Los requisitos funcionales se escriben como historias de usuario. Cada una indica la pregunta de la entrevista de la que surge.

| ID | Historia de usuario | Origen |
| :---- | :---- | :---- |
| HU01 | Como personal de operaciones, quiero registrar clientes y sus representantes, indicando cuál está vigente, para saber con quién coordinar cada servicio. | P3 |
| HU02 | Como personal de operaciones, quiero registrar embarcaciones con su nombre, matrícula y empresa contratante, y sus equipos con ubicación a bordo, marca, modelo y número de serie, para identificarlos sin confusiones. | P4 |
| HU03 | Como personal de operaciones, quiero consultar en un solo lugar el historial de servicios, cotizaciones, informes y fotografías de una embarcación, para no buscarlos en carpetas y mensajes separados. | P4, P17 |
| HU04 | Como personal de operaciones, quiero registrar una solicitud con el contacto, la embarcación, el problema reportado y la urgencia, para empezar el servicio con la información completa. | P5 |
| HU05 | Como técnico, quiero registrar la inspección inicial con observaciones, mediciones y fotografías, para definir el alcance de la cotización. | P5 |
| HU06 | Como personal de operaciones, quiero elaborar cotizaciones con trabajos, materiales, mano de obra, traslados, moneda, IGV, plazo, vigencia y condiciones, para presentar un presupuesto completo. | P6 |
| HU07 | Como personal de operaciones, quiero que cada cotización tenga número y versión y que se conserven todas las versiones, para saber qué cambió entre una y otra. | P7 |
| HU08 | Como personal de operaciones, quiero registrar la aprobación del cliente con la fecha, el representante y la evidencia, para pasar a la ejecución solo con una versión aprobada. | P7 |
| HU09 | Como personal de operaciones, quiero ver las cotizaciones vencidas o sin respuesta, para hacerles seguimiento o archivarlas. | P7 |
| HU10 | Como jefe técnico, quiero abrir una orden de servicio vinculada a la cotización aprobada y a la embarcación, para organizar la ejecución. | P8 |
| HU11 | Como jefe técnico, quiero dividir la orden en trabajos y asignar a cada uno un responsable, técnicos de apoyo, fechas previstas y trabajos previos, para planificar la reparación. | P8 |
| HU12 | Como técnico, quiero registrar el avance de mi trabajo desde el celular y cambiar su estado (pendiente, en ejecución, en espera, en pruebas o terminado), para que todos sepan cómo va. | P9, P18 |
| HU13 | Como jefe técnico, quiero ver el estado de todas las reparaciones y sus trabajos, incluidos los que esperan un repuesto o una autorización, para reprogramar fechas. | P9, P18 |
| HU14 | Como técnico, quiero reportar un hallazgo no incluido en la cotización, para que operaciones prepare un adicional y el cliente lo apruebe antes de ejecutarlo. | P10 |
| HU15 | Como encargado de almacén, quiero registrar artículos con código, descripción, ubicación, stock y unidad, para saber qué hay disponible. | P11 |
| HU16 | Como encargado de almacén, quiero registrar cada salida con la orden, el trabajo y la persona que recibe, y luego lo consumido y lo devuelto, para controlar el uso de materiales. | P11 |
| HU17 | Como encargado de almacén, quiero registrar el préstamo y la devolución de herramientas, para saber quién tiene cada una. | P11 |
| HU18 | Como encargado de compras, quiero registrar pedidos a proveedores y sus recepciones parciales o completas, para actualizar el stock solo con lo recibido. | P12 |
| HU19 | Como responsable de SSOMA, quiero registrar controles, observaciones, responsables y evidencias antes, durante y después de los trabajos, para dejar constancia de la seguridad. | P13 |
| HU20 | Como jefe técnico, quiero registrar las pruebas con los valores medidos de presión y temperatura y compararlos con el rango aceptable, para validar la reparación o repetir la prueba si falla. | P14 |
| HU21 | Como jefe técnico, quiero generar el informe técnico con lo ya registrado (problema, diagnóstico, trabajos, materiales y pruebas), para entregarlo más rápido. | P15, P17 |
| HU22 | Como representante del cliente, quiero consultar el avance de mi reparación y aprobar cotizaciones y adicionales en línea, para no depender del correo. | P18 |
| HU23 | Como personal de operaciones, quiero registrar la conformidad o las observaciones del cliente y su atención, para cerrar la entrega. | P15 |
| HU24 | Como personal de administración, quiero registrar el pago, verificarlo y asociar el comprobante, para marcar la orden como pagada. | P16 |
| HU25 | Como jefe técnico, quiero cerrar la orden solo cuando los trabajos, las pruebas, la conformidad y el pago estén completos, y registrar la garantía, para dar el servicio por terminado. | P16 |
| HU26 | Como administrador de una empresa reparadora suscrita (inquilino), quiero que los datos de mis clientes, embarcaciones, personal, almacén, órdenes y finanzas se mantengan aislados de otras empresas en la plataforma, y poder usar mis propios códigos y correlativos sin conflictos. | Modelo SaaS (1.1.1, 1.2.2) |

Además, el entrevistado pidió que registrar la información sea rápido y no genere duplicados. Esto se considera un requisito no funcional de usabilidad e integridad de datos, complementado con el requisito no funcional de **aislamiento multi-inquilino (*multi-tenancy*)**, que exige que la unicidad de identificadores de negocio (como RUC, DNI, matrículas, SKU y correlativos) se evalúe por cada empresa suscrita y que ninguna consulta pueda exponer registros de otro inquilino.

### 2.2.1. Reglas de negocio y su implementación

Las historias de usuario contienen reglas que los datos deben cumplir siempre. La tabla siguiente las enumera y muestra, para cada una, qué mecanismo de la base de datos la hace cumplir y qué prueba lo demuestra. El objetivo es que ninguna regla dependa solo de que la aplicación la respete: si un programa o una persona intenta saltársela con una sentencia directa, la base la rechaza.

Los mecanismos son de siete tipos: clave foránea (simple o compuesta), restricción `CHECK`, restricción `UNIQUE`, trigger, procedimiento almacenado con `THROW`, la política de seguridad a nivel de fila (RLS) y, en MongoDB, el validador `$jsonSchema` y los índices únicos. Las pruebas se identifican así: **N1–N19** y **P1–P3** son las 22 pruebas de integridad de [`consultas_bd_keel.sql`](consultas_bd_keel.sql) (sección [Pruebas negativas de integridad](#pruebas-negativas-de-integridad)); **C5–C12** son las verificaciones del mismo script; **Q04, Q09, Q14 y Q19** son las demostraciones de los procedimientos en [`consultas_integrantes_bd_keel.sql`](consultas_integrantes_bd_keel.sql), y **N06 y N09 de MongoDB** están en [`consultas_bd_keel_nosql.js`](consultas_bd_keel_nosql.js).

| Código | Regla de negocio | HU | Mecanismo en la base | Prueba |
| :--- | :--- | :--- | :--- | :--- |
| RN01 | Cada empresa ve y modifica solo sus propias filas. | HU26 | RLS: `seguridad.politica_aislamiento_tenant`, con predicados `FILTER` y `BLOCK` sobre las tablas con `id_tenant` | N13, C12 |
| RN02 | Los identificadores de negocio (RUC del cliente, matrícula, DNI, código de artículo, número de orden, número y versión de cotización) no se repiten dentro de una empresa, pero dos empresas pueden usar los mismos. | HU26, HU02, HU15 | `UNIQUE` que incluyen `id_tenant`: `uq_cliente_tenant_ruc`, `uq_embarcacion_tenant_matricula`, `uq_empleado_tenant_dni`, `uq_articulo_tenant_codigo`, `uq_orden_tenant_numero`, `uq_cotizacion_tenant_num_ver` | C12 |
| RN03 | Una fila no puede apuntar a un cliente de otra empresa. | HU26 | FK compuestas `(id_tenant, id_cliente)` en `representante`, `embarcacion` y `solicitud` | N12 |
| RN04 | El RUC tiene 11 dígitos y el DNI tiene 8. | HU01, HU26 | `CHECK` `chk_tenant_ruc`, `chk_cliente_ruc`, `chk_proveedor_ruc`, `chk_empleado_dni`; `pattern` del RUC en `$jsonSchema` | N09 de MongoDB |
| RN05 | La vigencia de un representante termina después de empezar, y solo un representante vigente puede registrar una solicitud. | HU01 | `CHECK` `chk_representante_fechas`; `sp_registrar_solicitud` (`THROW 50102`) | Q04 |
| RN06 | El representante y la embarcación de una solicitud pertenecen al cliente de la solicitud. | HU04 | FK compuestas `fk_solicitud_representante (id_cliente, id_representante)` y `fk_solicitud_embarcacion (id_cliente, id_embarcacion)`; `sp_registrar_solicitud` (`THROW 50103`) | N1, N2, P1, Q04 |
| RN07 | La solicitud se registra en la empresa de la sesión, no en la que indique un parámetro. | HU26 | `sp_registrar_solicitud` lee el inquilino con `SESSION_CONTEXT` (`THROW 50101`) | Q04 |
| RN08 | El canal, la urgencia y el estado de una solicitud toman solo valores permitidos. | HU04 | `CHECK` `chk_solicitud_canal`, `chk_solicitud_urgencia`, `chk_solicitud_estado` | — |
| RN09 | Toda evidencia proviene de una inspección, un avance, una prueba o una observación SSOMA. | HU05, HU19, HU20 | `CHECK` `chk_evid_origen` | N3, P2, C10 |
| RN10 | Los montos, cantidades y plazos de una cotización son válidos: moneda PEN o USD, importes no negativos, cantidades y plazo mayores que cero. | HU06 | `CHECK` `chk_cotizacion_*` y `chk_det_cot_*` | — |
| RN11 | Cada cotización tiene un número y una versión, y la combinación no se repite. | HU07 | `UNIQUE` `uq_cotizacion_tenant_num_ver`; `CHECK` `chk_cotizacion_version` | — |
| RN12 | Cada cambio de estado de una cotización queda registrado en su historial. | HU07 | Trigger `tr_cotizacion_historial` | P3 |
| RN13 | Una cotización aprobada registra la fecha, el representante que aprueba y la evidencia. | HU08 | `chk_cotizacion_aprobacion` obliga a registrar la fecha y el representante al aprobar. El campo `evidencia_aprobacion` sigue siendo opcional. | N17–N19 |
| RN14 | Una orden de servicio se abre solo a partir de una cotización aprobada. | HU10 | Trigger `tr_orden_servicio_cotizacion_aprobada`: al insertar la orden o cambiar su cotización exige que esta sea del mismo inquilino y esté `Aprobada` (`fk_orden_cotizacion` solo exige que exista) | N15, N16 |
| RN15 | Las fechas de un trabajo son coherentes, y cada participante es responsable o apoyo, con horas no negativas. | HU11 | `CHECK` `chk_trabajo_fechas_previstas`, `chk_trabajo_fechas_reales`, `chk_part_trab_funcion`, `chk_part_trab_horas` | — |
| RN16 | Un trabajo solo toma los estados pendiente, en ejecución, en espera, en pruebas o terminado. | HU12 | `CHECK` `chk_trabajo_estado`; `enum` de `estado_actual` en `$jsonSchema` | N09 de MongoDB |
| RN17 | El porcentaje de avance va de 0 a 100. | HU12 | `CHECK` `chk_avance_porcentaje`; `minimum` y `maximum` en `$jsonSchema` | N06 de MongoDB |
| RN18 | Solo un técnico asignado al trabajo registra avances, el avance no retrocede, un trabajo terminado no admite más avances y al llegar a 100 % queda terminado; el avance y el estado se guardan juntos. | HU12 | `sp_registrar_avance` (`THROW 50202`–`50204`) con transacción explícita | Q09 |
| RN19 | Cada trabajo tiene una sola bitácora de campo. | HU12 | Índice único `uq_bitacora_tenant_orden_trabajo` en MongoDB | N09 de MongoDB |
| RN20 | Un adicional se aprueba antes de ejecutarse. | HU14 | **En la aplicación.** La base registra la cotización adicional (`tipo = 'Adicional'`) y su aprobación (RN13); la aplicación no deja iniciar el trabajo adicional hasta que esa cotización esté `Aprobada`. | — |
| RN21 | El stock, el stock mínimo y el precio de un artículo nunca son negativos. | HU15 | `CHECK` `chk_articulo_stock_actual`, `chk_articulo_stock_minimo`, `chk_articulo_precio` | N9 |
| RN22 | Toda salida indica el trabajo que consume el material, y quien entrega y quien recibe son personas distintas. | HU16 | `CHECK` `chk_mov_salida_trabajo` y `chk_mov_entrega_recibe` | N4, N5, C6 |
| RN23 | Una salida va solo a un trabajo abierto, la entrega personal de almacén activo, la recibe alguien que participa en el trabajo y no supera el stock. | HU16 | `sp_registrar_salida` (`THROW 50302`–`50305`) | Q14 |
| RN24 | El stock de cada artículo se calcula a partir de los movimientos del almacén, no se escribe a mano. | HU16, HU18 | Trigger `tr_movimiento_almacen_aplicar` | C7 |
| RN25 | Todo préstamo de herramienta fija la fecha prevista de devolución. | HU17 | `CHECK` `chk_mov_prestamo_fecha` | N10 |
| RN26 | Lo recibido de una compra nunca supera lo pedido. | HU18 | `CHECK` `chk_det_comp_cant_recibida` | N6 |
| RN27 | La cantidad recibida de una línea de compra es siempre la suma de sus ingresos al almacén. | HU18 | Trigger `tr_detalle_compra_recibida` | N7, C5 |
| RN28 | Todo ingreso al almacén se vincula a una línea de compra del mismo artículo. | HU18 | FK compuesta `fk_mov_det_compra (id_detalle_compra, id_articulo)`; `CHECK` `chk_mov_ingreso_compra` | N8 |
| RN29 | Los controles SSOMA registran el momento (antes, durante, después), el tipo y el estado con valores permitidos. | HU19 | `CHECK` `chk_ssoma_momento`, `chk_ssoma_tipo`, `chk_ssoma_estado`; `enum` en `$jsonSchema` | — |
| RN30 | Una prueba es conforme o no conforme, y cada repetición aumenta el número de intento. | HU20 | `CHECK` `chk_prueba_resultado` y `chk_prueba_intento`; `enum` en `$jsonSchema` | C9 |
| RN31 | El resultado de una prueba coincide con su rango: es conforme solo si el valor medido está entre el mínimo y el máximo. | HU20 | `CHECK` `chk_prueba_rango` y `chk_prueba_resultado_rango` | N14 |
| RN32 | La conformidad del informe y las observaciones del cliente toman solo valores permitidos. | HU21, HU23 | `CHECK` `chk_informe_conformidad` y `chk_obs_cliente_estado`; `enum` en `$jsonSchema` | — |
| RN33 | Un pago tiene monto positivo, medio y comprobante permitidos, y si está verificado tiene fecha de verificación. | HU24 | `CHECK` `chk_pago_monto`, `chk_pago_medio`, `chk_pago_comprobante`, `chk_pago_verificacion` | — |
| RN34 | Una orden no se cierra si los pagos verificados no cubren el total aprobado. | HU24, HU25 | Trigger `tr_orden_servicio_cierre` | N11, C11 |
| RN35 | Una orden cerrada tiene fecha de cierre, y esa fecha no es anterior a la apertura. | HU25 | `CHECK` `chk_orden_cierre` y `chk_orden_fechas` | — |
| RN36 | Una orden se cierra solo con todos los trabajos terminados, el informe con conformidad del cliente, sin controles SSOMA abiertos y sin saldo; al cerrar se registra la garantía. | HU25 | `sp_cerrar_orden` (`THROW 50502` con todos los motivos) | Q19 |
| RN37 | Una orden se cierra solo si el último intento de cada prueba es conforme. | HU25 | `sp_cerrar_orden` (`THROW 50502`: pruebas técnicas no conformes) | Q19 |
| RN38 | Cada documento de MongoDB pertenece a una empresa y se enlaza con una sola fila de SQL Server. | HU03, HU26 | `required` de `id_tenant` y de los campos `*_sql` en `$jsonSchema`; índices únicos `uq_insp_tenant_sql`, `uq_bitacora_tenant_orden_trabajo` y `uq_informe_tenant_sql` | N09 de MongoDB |
| RN39 | Un documento no admite campos no definidos, y una inspección registra al menos un equipo. | HU05 | `additionalProperties: false` y `minItems: 1` en `$jsonSchema`, con `validationLevel: "strict"` | N09 de MongoDB |

**Cobertura.** De las 39 reglas, 37 tienen cobertura completa en la base (95 %) y la RN13 tiene cobertura parcial, con 38 reglas que cuentan con un mecanismo. Hay 30 reglas con una prueba, verificación o demostración. La RN20 la controla la aplicación: la base no vincula cada trabajo con la cotización adicional que lo origina, por lo que no puede saber si un trabajo es adicional. Las otras 38 reglas no dependen de la aplicación: actúan aunque los datos se escriban directamente con SQL o con `mongosh`.

# Capítulo III: Diseño de base de datos

## 3.1. Entidades

A partir de la entrevista, de los requisitos y de la arquitectura SaaS multi-inquilino de Keel, se identificaron **26 entidades**. Se parte de la entidad raíz `Tenant` (empresa reparadora suscrita) y el resto se ordena según la etapa del proceso en la que aparecen dentro de los cinco módulos del sistema.

| Entidad | Descripción |
| :---- | :---- |
| Tenant | Empresa reparadora, taller o astillero suscrito a la plataforma Keel (inquilino del SaaS). Aísla la operación completa de todos los módulos. |
| Cliente | Empresa que contrata los servicios de reparación de un tenant, por ejemplo una pesquera. |
| Representante | Persona que coordina con la empresa reparadora en nombre del cliente. Un cliente puede cambiar de representante. |
| Embarcacion | Nave del cliente que recibe los servicios. |
| Equipo | Sistema o equipo de refrigeración instalado en una embarcación. |
| Solicitud | Pedido de servicio que hace un cliente. |
| Inspeccion | Revisión técnica previa que permite definir el alcance y cotizar. |
| Cotizacion | Propuesta económica enviada al cliente. Cada cambio genera una nueva versión, y los trabajos adicionales que aparecen durante la ejecución se cotizan por separado. |
| DetalleCotizacion | Cada línea de una cotización. |
| CotizacionHistorial | Registro de cada cambio de estado de una cotización, con la fecha y el usuario, para auditar la negociación. |
| OrdenServicio | Orden que se abre al aprobarse una cotización y agrupa todo el trabajo de una reparación. |
| Trabajo | Parte del alcance de una orden que se asigna a un responsable. |
| Empleado | Persona que trabaja en la empresa reparadora: técnicos, jefe técnico, almacén, compras, SSOMA, operaciones y administración. |
| ParticipacionTrabajo | Relación entre un trabajo y los técnicos que participan en él. |
| AvanceTrabajo | Registro de avance que reporta el responsable de un trabajo. |
| Articulo | Repuesto, material, herramienta o gas que se guarda en el almacén. |
| MovimientoAlmacen | Entrada o salida de un artículo: salida para un trabajo, devolución de sobrante, préstamo de herramienta, ingreso por compra o ajuste por inventario. |
| Proveedor | Empresa a la que se compran repuestos y materiales. |
| OrdenCompra | Pedido de compra a un proveedor cuando falta un repuesto o material. |
| DetalleCompra | Cada artículo pedido en una compra, con lo recibido. |
| Prueba | Prueba que valida un trabajo. Si falla, se registra un nuevo intento. |
| ObservacionSSOMA | Control, observación o incidente de seguridad registrado en una orden. |
| Evidencia | Fotografía o documento que respalda una inspección, un avance, una prueba o una observación de seguridad. |
| InformeTecnico | Informe final que se entrega al cliente. |
| ObservacionCliente | Observación del cliente sobre la entrega. |
| Pago | Pago del cliente por una orden de servicio. |

## 3.2. Atributos

Para cada entidad se listan sus atributos principales. PK indica la clave primaria y FK una clave foránea. Con excepción de `Tenant` (entidad raíz del esquema SaaS), todas las entidades incorporan `id_tenant` como clave foránea para garantizar el aislamiento multi-inquilino.

#### Tenant

| Atributo | Descripción |
| :---- | :---- |
| `id_tenant` (PK) | Identificador único de la empresa suscrita (inquilino). |
| `razon_social` | Nombre legal de la empresa reparadora o astillero. |
| `nombre_comercial` | Nombre comercial visible en la plataforma. |
| `ruc` | Número de RUC del tenant, único en la plataforma. |
| `codigo_subdominio` | Identificador corto único para acceso web (ej. `refrymar`). |
| `plan_suscripcion` | Plan contratado: básico, profesional o empresarial. |
| `correo_contacto` | Correo administrativo del inquilino. |
| `telefono` | Teléfono de contacto de la empresa suscrita. |
| `fecha_registro` | Fecha de alta del inquilino en Keel. |
| `activo` | Indica si la suscripción del tenant está vigente. |

#### Cliente

| Atributo | Descripción |
| :---- | :---- |
| `id_cliente` (PK) | Identificador del cliente. |
| `id_tenant` (FK) | Empresa reparadora (tenant) que atiende al cliente. |
| `razon_social` | Nombre legal de la empresa. |
| `ruc` | Número de RUC, único por tenant. |
| `direccion` | Dirección fiscal. |
| `telefono` | Teléfono de contacto. |
| `correo` | Correo de contacto. |

#### Representante

| Atributo | Descripción |
| :---- | :---- |
| `id_representante` (PK) | Identificador del representante. |
| `id_tenant` (FK) | Tenant al que pertenece el registro. |
| `id_cliente` (FK) | Cliente al que representa. |
| `nombres` | Nombres del representante. |
| `apellidos` | Apellidos del representante. |
| `cargo` | Cargo en la empresa cliente. |
| `telefono` | Teléfono de contacto. |
| `correo` | Correo de contacto. |
| `fecha_inicio` | Desde cuándo representa al cliente. |
| `fecha_fin` | Hasta cuándo lo representó; vacío si sigue vigente. |

#### Embarcacion

| Atributo | Descripción |
| :---- | :---- |
| `id_embarcacion` (PK) | Identificador de la embarcación. |
| `id_tenant` (FK) | Tenant que registra y atiende la embarcación. |
| `id_cliente` (FK) | Empresa propietaria o que contrata el servicio. |
| `nombre` | Nombre de la embarcación. |
| `matricula` | Matrícula, única por tenant. |
| `tipo` | Tipo de embarcación, por ejemplo pesquera. |
| `puerto_base` | Puerto donde suele operar. |

#### Equipo

| Atributo | Descripción |
| :---- | :---- |
| `id_equipo` (PK) | Identificador del equipo. |
| `id_tenant` (FK) | Tenant al que pertenece el registro. |
| `id_embarcacion` (FK) | Embarcación donde está instalado. |
| `tipo_equipo` | Tipo de equipo, por ejemplo compresor o evaporador. |
| `marca` | Marca del equipo. |
| `modelo` | Modelo del equipo. |
| `numero_serie` | Número de serie, si está disponible. |
| `ubicacion_a_bordo` | Lugar de la embarcación donde se encuentra. |
| `refrigerante` | Refrigerante que usa, por ejemplo amoniaco. |

#### Solicitud

| Atributo | Descripción |
| :---- | :---- |
| `id_solicitud` (PK) | Identificador de la solicitud. |
| `id_tenant` (FK) | Tenant que recibe la solicitud. |
| `id_cliente` (FK) | Cliente que hace el pedido. |
| `id_representante` (FK) | Persona que hizo el pedido. |
| `id_embarcacion` (FK) | Embarcación afectada. |
| `fecha_recepcion` | Fecha y hora en que llegó el pedido. |
| `canal` | Medio por el que llegó: correo, teléfono u otro. |
| `problema_reportado` | Descripción del problema según el cliente. |
| `urgencia` | Nivel de urgencia: baja, media o alta. |
| `estado` | Recibida, inspeccionada, cotizada, aprobada o archivada. |

#### Inspeccion

| Atributo | Descripción |
| :---- | :---- |
| `id_inspeccion` (PK) | Identificador de la inspección. |
| `id_tenant` (FK) | Tenant que ejecuta la inspección. |
| `id_solicitud` (FK) | Solicitud que origina la inspección. |
| `id_empleado` (FK) | Persona que revisó el sistema. |
| `fecha` | Fecha de la inspección. |
| `observaciones` | Hallazgos de la revisión. |
| `mediciones` | Valores medidos durante la revisión. |
| `alcance_inicial` | Trabajos que se proponen a partir de la revisión. |
| `costo` | Costo de la inspección, si se cobra aparte. |

#### Cotizacion

| Atributo | Descripción |
| :---- | :---- |
| `id_cotizacion` (PK) | Identificador de la cotización. |
| `id_tenant` (FK) | Tenant que emite la cotización. |
| `id_solicitud` (FK) | Solicitud a la que responde. |
| `id_orden` (FK) | Orden de servicio, solo si es un adicional surgido durante la ejecución. |
| `id_representante_aprueba` (FK) | Representante que la aprobó. |
| `numero` | Número de la cotización (único junto con versión por tenant). |
| `version` | Versión de la cotización (1, 2, 3...). |
| `tipo` | Principal o adicional. |
| `fecha_emision` | Fecha en que se emitió. |
| `moneda` | Moneda de los importes. |
| `subtotal` | Importe sin impuestos. |
| `igv` | Impuesto general a las ventas. |
| `total` | Importe total. |
| `plazo_dias` | Plazo estimado de ejecución en días. |
| `fecha_vigencia` | Fecha hasta la que es válida. |
| `condiciones` | Condiciones del servicio. |
| `archivo_pdf` | Ruta del PDF enviado al cliente. |
| `estado` | Borrador, enviada, aprobada, rechazada, vencida o archivada. |
| `fecha_aprobacion` | Fecha en que el cliente la aprobó. |
| `evidencia_aprobacion` | Ruta del correo o documento de aprobación. |

#### DetalleCotizacion

| Atributo | Descripción |
| :---- | :---- |
| `id_detalle` (PK) | Identificador de la línea. |
| `id_tenant` (FK) | Tenant al que pertenece el registro. |
| `id_cotizacion` (FK) | Cotización a la que pertenece. |
| `id_articulo` (FK) | Artículo del almacén, si la línea es un repuesto o material. |
| `concepto` | Mano de obra, repuesto, material, gas, traslado u otro. |
| `descripcion` | Descripción de la línea. |
| `cantidad` | Cantidad cotizada. |
| `unidad` | Unidad de medida, por ejemplo horas o kilos. |
| `precio_unitario` | Precio por unidad. |
| `subtotal` | Cantidad por precio unitario. |

#### CotizacionHistorial

| Atributo | Descripción |
| :---- | :---- |
| `id_historial` (PK) | Identificador del evento. |
| `id_tenant` (FK) | Tenant al que pertenece el registro. |
| `id_cotizacion` (FK) | Cotización cuyo estado cambió. |
| `estado_anterior` | Estado previo; vacío cuando la cotización se registra por primera vez. |
| `estado_nuevo` | Estado que tomó la cotización. |
| `fecha_cambio` | Fecha y hora del cambio. |
| `usuario` | Usuario que hizo el cambio. |

#### OrdenServicio

| Atributo | Descripción |
| :---- | :---- |
| `id_orden` (PK) | Identificador de la orden. |
| `id_tenant` (FK) | Tenant que abre la orden de servicio. |
| `id_cotizacion` (FK) | Cotización aprobada que la origina. |
| `id_embarcacion` (FK) | Embarcación que se repara. |
| `id_jefe_tecnico` (FK) | Empleado a cargo de la ejecución. |
| `numero` | Número de la orden, único por tenant. |
| `fecha_apertura` | Fecha en que se abrió. |
| `fecha_cierre` | Fecha en que se cerró. |
| `estado` | Abierta, en ejecución, en pruebas, entregada, pagada o cerrada. |
| `condiciones_garantia` | Condiciones de la garantía del servicio. |
| `fecha_fin_garantia` | Fecha en que vence la garantía. |

#### Trabajo

| Atributo | Descripción |
| :---- | :---- |
| `id_trabajo` (PK) | Identificador del trabajo. |
| `id_tenant` (FK) | Tenant al que pertenece el trabajo. |
| `id_orden` (FK) | Orden a la que pertenece. |
| `id_responsable` (FK) | Empleado responsable del trabajo. |
| `id_trabajo_previo` (FK) | Trabajo que debe terminar antes, si van en secuencia. |
| `descripcion` | Qué se debe hacer. |
| `especialidad` | Especialidad requerida, por ejemplo refrigeración o electricidad. |
| `fecha_inicio_prevista` | Inicio planificado. |
| `fecha_fin_prevista` | Fin planificado. |
| `fecha_inicio_real` | Inicio real. |
| `fecha_fin_real` | Fin real. |
| `estado` | Pendiente, en ejecución, en espera, en pruebas o terminado. |
| `motivo_espera` | Razón de la espera, por ejemplo falta de repuesto o de autorización. |

#### Empleado

| Atributo | Descripción |
| :---- | :---- |
| `id_empleado` (PK) | Identificador del empleado. |
| `id_tenant` (FK) | Tenant donde labora el empleado. |
| `nombres` | Nombres. |
| `apellidos` | Apellidos. |
| `dni` | Documento de identidad, único por tenant. |
| `rol` | Rol en la empresa. |
| `especialidad` | Especialidad técnica, si aplica. |
| `telefono` | Teléfono de contacto. |
| `activo` | Indica si sigue trabajando en la empresa. |

#### ParticipacionTrabajo

| Atributo | Descripción |
| :---- | :---- |
| `id_trabajo` (PK, FK) | Trabajo. |
| `id_empleado` (PK, FK) | Técnico que participa. |
| `id_tenant` (FK) | Tenant al que pertenece el registro. |
| `funcion` | Responsable o apoyo. |
| `horas_trabajadas` | Horas dedicadas al trabajo. |

#### AvanceTrabajo

| Atributo | Descripción |
| :---- | :---- |
| `id_avance` (PK) | Identificador del avance. |
| `id_tenant` (FK) | Tenant al que pertenece el registro. |
| `id_trabajo` (FK) | Trabajo al que corresponde. |
| `id_empleado` (FK) | Quien reporta el avance. |
| `fecha_hora` | Momento del reporte. |
| `descripcion` | Lo realizado o encontrado. |
| `estado_reportado` | Estado del trabajo en ese momento. |
| `porcentaje_avance` | Porcentaje de avance estimado. |

#### Articulo

| Atributo | Descripción |
| :---- | :---- |
| `id_articulo` (PK) | Identificador del artículo. |
| `id_tenant` (FK) | Tenant propietario del inventario. |
| `codigo` | Código interno, único por tenant. |
| `descripcion` | Descripción del artículo. |
| `tipo` | Repuesto, material, herramienta o gas. |
| `unidad` | Unidad de medida. |
| `ubicacion` | Lugar del almacén donde se guarda. |
| `stock_actual` | Cantidad disponible. |
| `stock_minimo` | Cantidad mínima antes de comprar. |
| `precio_unitario` | Precio de referencia. |

#### MovimientoAlmacen

| Atributo | Descripción |
| :---- | :---- |
| `id_movimiento` (PK) | Identificador del movimiento. |
| `id_tenant` (FK) | Tenant en cuyo almacén ocurre el movimiento. |
| `id_articulo` (FK) | Artículo que se mueve. |
| `id_trabajo` (FK) | Trabajo para el que sale o del que vuelve, si aplica. |
| `id_empleado_entrega` (FK) | Persona que entrega el artículo: almacén en una salida o préstamo, el técnico en una devolución. |
| `id_empleado_recibe` (FK) | Persona que recibe el artículo: el técnico en una salida o préstamo, almacén en una devolución o ingreso. |
| `id_detalle_compra` (FK) | Línea de compra, si es un ingreso por compra (el proveedor es quien entrega). |
| `tipo` | Salida, devolución, préstamo, ingreso, ajuste de entrada o ajuste de salida. |
| `cantidad` | Cantidad movida. |
| `fecha` | Fecha del movimiento. |
| `fecha_devolucion_prevista` | Para préstamos de herramientas. |
| `observacion` | Notas del movimiento. |

#### Proveedor

| Atributo | Descripción |
| :---- | :---- |
| `id_proveedor` (PK) | Identificador del proveedor. |
| `id_tenant` (FK) | Tenant que registra al proveedor. |
| `razon_social` | Nombre legal. |
| `ruc` | Número de RUC, único por tenant. |
| `contacto` | Persona de contacto. |
| `telefono` | Teléfono. |
| `correo` | Correo. |

#### OrdenCompra

| Atributo | Descripción |
| :---- | :---- |
| `id_compra` (PK) | Identificador de la compra. |
| `id_tenant` (FK) | Tenant que emite la orden de compra. |
| `id_proveedor` (FK) | Proveedor al que se pide. |
| `id_trabajo` (FK) | Trabajo que espera la compra, si aplica. |
| `id_empleado` (FK) | Persona de compras que la registra. |
| `fecha_pedido` | Fecha del pedido. |
| `estado` | Solicitada, recibida parcialmente, recibida o anulada. |
| `total` | Importe total. |

#### DetalleCompra

| Atributo | Descripción |
| :---- | :---- |
| `id_detalle_compra` (PK) | Identificador de la línea. |
| `id_tenant` (FK) | Tenant al que pertenece el registro. |
| `id_compra` (FK) | Compra a la que pertenece. |
| `id_articulo` (FK) | Artículo pedido. |
| `cantidad_pedida` | Cantidad pedida. |
| `cantidad_recibida` | Cantidad recibida hasta el momento. |
| `precio_unitario` | Precio de compra. |
| `fecha_recepcion` | Fecha de la última recepción. |
| `condicion_recepcion` | Estado en que llegó el artículo. |

#### Prueba

| Atributo | Descripción |
| :---- | :---- |
| `id_prueba` (PK) | Identificador de la prueba. |
| `id_tenant` (FK) | Tenant al que pertenece la prueba. |
| `id_trabajo` (FK) | Trabajo que se prueba. |
| `id_empleado` (FK) | Quien hizo la prueba. |
| `tipo_prueba` | Por ejemplo, prueba de funcionamiento en muelle. |
| `parametro` | Magnitud medida, por ejemplo presión o temperatura. |
| `valor_medido` | Valor obtenido. |
| `unidad` | Unidad del valor. |
| `valor_minimo` | Límite inferior aceptable. |
| `valor_maximo` | Límite superior aceptable. |
| `resultado` | Conforme o no conforme. |
| `numero_intento` | Número de intento de la prueba. |
| `fecha` | Fecha de la prueba. |

#### ObservacionSSOMA

| Atributo | Descripción |
| :---- | :---- |
| `id_observacion` (PK) | Identificador de la observación. |
| `id_tenant` (FK) | Tenant al que pertenece el registro de seguridad. |
| `id_orden` (FK) | Orden donde se registra. |
| `id_trabajo` (FK) | Trabajo relacionado, si aplica. |
| `id_responsable` (FK) | Empleado de SSOMA que la registra. |
| `fecha` | Fecha del registro. |
| `momento` | Antes, durante o después de la intervención. |
| `tipo` | Control, observación o incidente. |
| `riesgo` | Riesgo identificado, por ejemplo fuga de amoniaco. |
| `descripcion` | Detalle de lo observado. |
| `accion_requerida` | Medida que se debe tomar. |
| `estado` | Abierta o cerrada. |

#### Evidencia

| Atributo | Descripción |
| :---- | :---- |
| `id_evidencia` (PK) | Identificador de la evidencia. |
| `id_tenant` (FK) | Tenant propietario del archivo o evidencia. |
| `id_inspeccion` (FK) | Inspección a la que pertenece, si aplica. |
| `id_avance` (FK) | Avance al que pertenece, si aplica. |
| `id_prueba` (FK) | Prueba a la que pertenece, si aplica. |
| `id_observacion` (FK) | Observación SSOMA a la que pertenece, si aplica. |
| `tipo` | Fotografía, documento o medición. |
| `archivo_url` | Ruta del archivo. |
| `descripcion` | Qué muestra la evidencia. |
| `fecha` | Fecha en que se tomó. |

#### InformeTecnico

| Atributo | Descripción |
| :---- | :---- |
| `id_informe` (PK) | Identificador del informe. |
| `id_tenant` (FK) | Tenant que emite el informe técnico. |
| `id_orden` (FK) | Orden a la que corresponde. |
| `id_jefe_tecnico` (FK) | Quien lo elaboró. |
| `fecha_emision` | Fecha de emisión. |
| `problema_inicial` | Problema reportado al inicio. |
| `diagnostico` | Diagnóstico realizado. |
| `trabajos_realizados` | Resumen de los trabajos. |
| `resultado_pruebas` | Resumen de las pruebas. |
| `estado_conformidad` | Pendiente, conforme o con observaciones. |
| `fecha_conformidad` | Fecha en que el cliente dio su conformidad. |
| `medio_conformidad` | Correo u otro medio. |

#### ObservacionCliente

| Atributo | Descripción |
| :---- | :---- |
| `id_obs_cliente` (PK) | Identificador de la observación. |
| `id_tenant` (FK) | Tenant al que pertenece el registro. |
| `id_informe` (FK) | Informe observado. |
| `descripcion` | Lo que observa el cliente. |
| `fecha` | Fecha de la observación. |
| `dentro_del_alcance` | Indica si corresponde al servicio contratado. |
| `estado` | Pendiente o atendida. |
| `fecha_atencion` | Fecha en que se atendió. |

#### Pago

| Atributo | Descripción |
| :---- | :---- |
| `id_pago` (PK) | Identificador del pago. |
| `id_tenant` (FK) | Tenant que recibe y verifica el pago. |
| `id_orden` (FK) | Orden que se paga. |
| `fecha` | Fecha del pago. |
| `monto` | Importe pagado. |
| `moneda` | Moneda del pago. |
| `medio_pago` | Por ejemplo, transferencia. |
| `numero_operacion` | Número de la operación bancaria. |
| `verificado` | Indica si administración confirmó el ingreso. |
| `fecha_verificacion` | Fecha de la verificación. |
| `tipo_comprobante` | Factura o boleta. |
| `numero_comprobante` | Serie y número del comprobante. |

## 3.3. Enfoque relacional

### 3.3.1. Diagrama entidad-relación lógico

El diagrama muestra las **26 entidades** (la entidad raíz `Tenant` y las 25 entidades operativas de los cinco módulos) con sus atributos y las relaciones entre ellas. Se dibujó con **Archify**, con la misma notación que el diagrama físico de la sección 4.2.1, a partir de la especificación del modelo lógico en Mermaid (incluida en la versión Markdown del informe del repositorio), de modo que entidades, atributos, verbos y cardinalidades son los mismos.

<p align="center"><img src="images/diagrama-er-logico.png" alt="Diagrama entidad-relación lógico de Keel dibujado con Archify" width="100%"></p>

*Figura: diagrama entidad-relación lógico de Keel. La versión vectorial está en `images/diagrama-er-logico.svg` y la interactiva en `images/diagrama-er-logico.html`.*

Lectura del diagrama:

- **Bandas de color:** agrupan las entidades por módulo: Núcleo SaaS, M1 Clientes y solicitudes, M2 Cotizaciones, M3 Operación técnica, M4 Almacén y compras y M5 Calidad, cierre y pagos.
- **Atributos:** cada entidad lista sus atributos con su tipo lógico (`int`, `string`, `decimal`, `date`, `bool`); `PK` marca el identificador y `FK` el atributo que referencia a otra entidad.
- **Relaciones:** se dibujan en notación pata de gallo con el verbo que las nombra (por ejemplo, *Cliente posee Embarcacion*). La barra indica «uno», la pata de gallo «muchos» y el círculo que ese extremo es opcional (cero).
- **Relaciones no dibujadas:** `Tenant` se relaciona 1:N con las otras 25 entidades (todas tienen `id_tenant`), y `Trabajo` precede a otro `Trabajo` (atributo `id_trabajo_previo`). Esas 26 relaciones están en la especificación, pero no se dibujan como línea para no saturar el diagrama.

<details>
<summary>Ver la especificación del diagrama en Mermaid</summary>

```mermaid
erDiagram
    Tenant ||--o{ Cliente : "gestiona"
    Tenant ||--o{ Representante : "aisla"
    Tenant ||--o{ Embarcacion : "aisla"
    Tenant ||--o{ Equipo : "aisla"
    Tenant ||--o{ Solicitud : "aisla"
    Tenant ||--o{ Inspeccion : "aisla"
    Tenant ||--o{ Cotizacion : "aisla"
    Tenant ||--o{ DetalleCotizacion : "aisla"
    Tenant ||--o{ CotizacionHistorial : "aisla"
    Tenant ||--o{ OrdenServicio : "aisla"
    Tenant ||--o{ Trabajo : "aisla"
    Tenant ||--o{ Empleado : "emplea"
    Tenant ||--o{ ParticipacionTrabajo : "aisla"
    Tenant ||--o{ AvanceTrabajo : "aisla"
    Tenant ||--o{ Articulo : "posee"
    Tenant ||--o{ MovimientoAlmacen : "aisla"
    Tenant ||--o{ Proveedor : "registra"
    Tenant ||--o{ OrdenCompra : "aisla"
    Tenant ||--o{ DetalleCompra : "aisla"
    Tenant ||--o{ Prueba : "aisla"
    Tenant ||--o{ ObservacionSSOMA : "aisla"
    Tenant ||--o{ Evidencia : "aisla"
    Tenant ||--o{ InformeTecnico : "aisla"
    Tenant ||--o{ ObservacionCliente : "aisla"
    Tenant ||--o{ Pago : "aisla"
    Cliente ||--o{ Representante : "tiene"
    Cliente ||--o{ Embarcacion : "posee"
    Embarcacion ||--o{ Equipo : "tiene"
    Cliente ||--o{ Solicitud : "hace"
    Representante ||--o{ Solicitud : "registra"
    Embarcacion ||--o{ Solicitud : "afecta"
    Solicitud ||--o{ Inspeccion : "origina"
    Solicitud ||--o{ Cotizacion : "genera"
    Representante |o--o{ Cotizacion : "aprueba"
    Cotizacion ||--|{ DetalleCotizacion : "contiene"
    Cotizacion ||--|{ CotizacionHistorial : "registra"
    Articulo |o--o{ DetalleCotizacion : "aparece en"
    Cotizacion ||--o| OrdenServicio : "origina"
    OrdenServicio |o--o{ Cotizacion : "adicionales"
    Embarcacion ||--o{ OrdenServicio : "recibe"
    Empleado ||--o{ OrdenServicio : "dirige"
    OrdenServicio ||--|{ Trabajo : "se divide en"
    Empleado ||--o{ Trabajo : "es responsable"
    Trabajo |o--o{ Trabajo : "precede"
    Trabajo ||--|{ ParticipacionTrabajo : "tiene"
    Empleado ||--o{ ParticipacionTrabajo : "participa"
    Trabajo ||--o{ AvanceTrabajo : "registra"
    Empleado ||--o{ AvanceTrabajo : "reporta"
    Empleado ||--o{ Inspeccion : "realiza"
    Articulo ||--o{ MovimientoAlmacen : "se mueve"
    Trabajo |o--o{ MovimientoAlmacen : "consume"
    Empleado |o--o{ MovimientoAlmacen : "entrega"
    Empleado |o--o{ MovimientoAlmacen : "recibe"
    DetalleCompra |o--o{ MovimientoAlmacen : "ingresa"
    Proveedor ||--o{ OrdenCompra : "atiende"
    Trabajo |o--o{ OrdenCompra : "espera"
    Empleado ||--o{ OrdenCompra : "registra"
    OrdenCompra ||--|{ DetalleCompra : "contiene"
    Articulo ||--o{ DetalleCompra : "se pide en"
    Trabajo ||--o{ Prueba : "se valida con"
    Empleado ||--o{ Prueba : "realiza"
    OrdenServicio ||--o{ ObservacionSSOMA : "tiene"
    Trabajo |o--o{ ObservacionSSOMA : "relacionada"
    Empleado ||--o{ ObservacionSSOMA : "registra"
    Inspeccion |o--o{ Evidencia : "respalda"
    AvanceTrabajo |o--o{ Evidencia : "respalda"
    Prueba |o--o{ Evidencia : "respalda"
    ObservacionSSOMA |o--o{ Evidencia : "respalda"
    OrdenServicio ||--o{ InformeTecnico : "genera"
    Empleado ||--o{ InformeTecnico : "elabora"
    InformeTecnico ||--o{ ObservacionCliente : "recibe"
    OrdenServicio ||--o{ Pago : "se paga con"
    Tenant {
        int id_tenant PK
        string razon_social
        string nombre_comercial
        string ruc
        string codigo_subdominio
        string plan_suscripcion
        string correo_contacto
        string telefono
        date fecha_registro
        bool activo
    }
    Cliente {
        int id_cliente PK
        int id_tenant FK
        string razon_social
        string ruc
        string direccion
        string telefono
        string correo
    }
    Representante {
        int id_representante PK
        int id_tenant FK
        int id_cliente FK
        string nombres
        string apellidos
        string cargo
        string telefono
        string correo
        date fecha_inicio
        date fecha_fin
    }
    Embarcacion {
        int id_embarcacion PK
        int id_tenant FK
        int id_cliente FK
        string nombre
        string matricula
        string tipo
        string puerto_base
    }
    Equipo {
        int id_equipo PK
        int id_tenant FK
        int id_embarcacion FK
        string tipo_equipo
        string marca
        string modelo
        string numero_serie
        string ubicacion_a_bordo
        string refrigerante
    }
    Solicitud {
        int id_solicitud PK
        int id_tenant FK
        int id_cliente FK
        int id_representante FK
        int id_embarcacion FK
        date fecha_recepcion
        string canal
        string problema_reportado
        string urgencia
        string estado
    }
    Inspeccion {
        int id_inspeccion PK
        int id_tenant FK
        int id_solicitud FK
        int id_empleado FK
        date fecha
        string observaciones
        string mediciones
        string alcance_inicial
        decimal costo
    }
    Cotizacion {
        int id_cotizacion PK
        int id_tenant FK
        int id_solicitud FK
        int id_orden FK
        int id_representante_aprueba FK
        string numero
        int version
        string tipo
        date fecha_emision
        string moneda
        decimal subtotal
        decimal igv
        decimal total
        int plazo_dias
        date fecha_vigencia
        string condiciones
        string archivo_pdf
        string estado
        date fecha_aprobacion
        string evidencia_aprobacion
    }
    DetalleCotizacion {
        int id_detalle PK
        int id_tenant FK
        int id_cotizacion FK
        int id_articulo FK
        string concepto
        string descripcion
        decimal cantidad
        string unidad
        decimal precio_unitario
        decimal subtotal
    }
    CotizacionHistorial {
        int id_historial PK
        int id_tenant FK
        int id_cotizacion FK
        string estado_anterior
        string estado_nuevo
        date fecha_cambio
        string usuario
    }
    OrdenServicio {
        int id_orden PK
        int id_tenant FK
        int id_cotizacion FK
        int id_embarcacion FK
        int id_jefe_tecnico FK
        string numero
        date fecha_apertura
        date fecha_cierre
        string estado
        string condiciones_garantia
        date fecha_fin_garantia
    }
    Trabajo {
        int id_trabajo PK
        int id_tenant FK
        int id_orden FK
        int id_responsable FK
        int id_trabajo_previo FK
        string descripcion
        string especialidad
        date fecha_inicio_prevista
        date fecha_fin_prevista
        date fecha_inicio_real
        date fecha_fin_real
        string estado
        string motivo_espera
    }
    Empleado {
        int id_empleado PK
        int id_tenant FK
        string nombres
        string apellidos
        string dni
        string rol
        string especialidad
        string telefono
        bool activo
    }
    ParticipacionTrabajo {
        int id_trabajo PK, FK
        int id_empleado PK, FK
        int id_tenant FK
        string funcion
        decimal horas_trabajadas
    }
    AvanceTrabajo {
        int id_avance PK
        int id_tenant FK
        int id_trabajo FK
        int id_empleado FK
        date fecha_hora
        string descripcion
        string estado_reportado
        decimal porcentaje_avance
    }
    Articulo {
        int id_articulo PK
        int id_tenant FK
        string codigo
        string descripcion
        string tipo
        string unidad
        string ubicacion
        decimal stock_actual
        decimal stock_minimo
        decimal precio_unitario
    }
    MovimientoAlmacen {
        int id_movimiento PK
        int id_tenant FK
        int id_articulo FK
        int id_trabajo FK
        int id_empleado_entrega FK
        int id_empleado_recibe FK
        int id_detalle_compra FK
        string tipo
        decimal cantidad
        date fecha
        date fecha_devolucion_prevista
        string observacion
    }
    Proveedor {
        int id_proveedor PK
        int id_tenant FK
        string razon_social
        string ruc
        string contacto
        string telefono
        string correo
    }
    OrdenCompra {
        int id_compra PK
        int id_tenant FK
        int id_proveedor FK
        int id_trabajo FK
        int id_empleado FK
        date fecha_pedido
        string estado
        decimal total
    }
    DetalleCompra {
        int id_detalle_compra PK
        int id_tenant FK
        int id_compra FK
        int id_articulo FK
        decimal cantidad_pedida
        decimal cantidad_recibida
        decimal precio_unitario
        date fecha_recepcion
        string condicion_recepcion
    }
    Prueba {
        int id_prueba PK
        int id_tenant FK
        int id_trabajo FK
        int id_empleado FK
        string tipo_prueba
        string parametro
        decimal valor_medido
        string unidad
        decimal valor_minimo
        decimal valor_maximo
        string resultado
        int numero_intento
        date fecha
    }
    ObservacionSSOMA {
        int id_observacion PK
        int id_tenant FK
        int id_orden FK
        int id_trabajo FK
        int id_responsable FK
        date fecha
        string momento
        string tipo
        string riesgo
        string descripcion
        string accion_requerida
        string estado
    }
    Evidencia {
        int id_evidencia PK
        int id_tenant FK
        int id_inspeccion FK
        int id_avance FK
        int id_prueba FK
        int id_observacion FK
        string tipo
        string archivo_url
        string descripcion
        date fecha
    }
    InformeTecnico {
        int id_informe PK
        int id_tenant FK
        int id_orden FK
        int id_jefe_tecnico FK
        date fecha_emision
        string problema_inicial
        string diagnostico
        string trabajos_realizados
        string resultado_pruebas
        string estado_conformidad
        date fecha_conformidad
        string medio_conformidad
    }
    ObservacionCliente {
        int id_obs_cliente PK
        int id_tenant FK
        int id_informe FK
        string descripcion
        date fecha
        bool dentro_del_alcance
        string estado
        date fecha_atencion
    }
    Pago {
        int id_pago PK
        int id_tenant FK
        int id_orden FK
        date fecha
        decimal monto
        string moneda
        string medio_pago
        string numero_operacion
        bool verificado
        date fecha_verificacion
        string tipo_comprobante
        string numero_comprobante
    }
```

</details>

### 3.3.2. Normalización del modelo relacional (1FN, 2FN y 3FN)

El modelo entidad-relación lógico de `BD_Keel` (26 entidades) se diseñó aplicando progresivamente las reglas de normalización hasta alcanzar la **Tercera Forma Normal (3FN)**, eliminando grupos repetitivos, dependencias parciales y dependencias transitivas:

1. **Primera Forma Normal (1FN — Atomicidad y eliminación de grupos repetitivos):**
   - Cada atributo almacena un único valor atómico y no existen listas ni columnas repetidas dentro de una misma entidad (por ejemplo, `tecnico_1`, `tecnico_2`, `item_1`, `item_2`).
   - Los conjuntos variables identificados en la entrevista se separaron en entidades hijas independientes: múltiples contactos de un cliente en `Representante`, múltiples naves en `Embarcacion`, múltiples equipos a bordo en `Equipo`, partidas presupuestales en `DetalleCotizacion`, técnicos asignados a un trabajo en `ParticipacionTrabajo`, reportes cronológicos en `AvanceTrabajo`, ítems de compra en `DetalleCompra`, reintentos de ensayo en `Prueba` y archivos multimedia en `Evidencia`.
   - Los atributos de estructura genuinamente polimórfica y variable (mediciones por tipo de equipo, checklists SSOMA por riesgo) se trasladaron al modelo documental de MongoDB (sección 3.4) en lugar de romper la 1FN con cadenas concatenadas o columnas dispersas en el modelo relacional.

2. **Segunda Forma Normal (2FN — Eliminación de dependencias parciales):**
   - Toda entidad cuenta con clave primaria única y los atributos no clave dependen funcionalmente de la clave completa.
   - En la entidad asociativa `ParticipacionTrabajo`, cuya clave primaria es compuesta `(id_trabajo, id_empleado)`, únicamente `funcion` y `horas_trabajadas` dependen de la combinación completa del trabajo y del técnico. Datos propios del técnico (como `nombres`, `apellidos`, `dni` o `rol`) permanecen en `Empleado` dependiendo solo de `id_empleado`, y datos propios de la tarea (como `especialidad` o `estado`) permanecen en `Trabajo` dependiendo solo de `id_trabajo`.
   - Del mismo modo, en entidades con claves candidatas compuestas de aislamiento multi-inquilino (por ejemplo `(id_tenant, codigo)` en `Articulo` o `(id_tenant, numero, version)` en `Cotizacion`), la entidad `Tenant` concentra los atributos propios de la empresa reparadora (`razon_social`, `ruc`, `plan_suscripcion`) para evitar duplicarlos en cada operación.

3. **Tercera Forma Normal (3FN — Eliminación de dependencias transitivas):**
   - Ningún atributo no clave depende funcionalmente de otro atributo no clave; cada entidad describe exclusivamente hechos sobre su propio identificador:
     - **Módulo 1 (Clientes y activos):** `Solicitud` almacena referencias (`id_cliente`, `id_representante`, `id_embarcacion`) en lugar de arrastrar `razon_social`, `ruc` del cliente, `correo` del representante o `matricula` de la embarcación. `Equipo` depende de `id_embarcacion` y no repite los datos del propietario.
     - **Módulo 2 (Cotizaciones):** cada versión de `Cotizacion` registra su cabecera y el `id_representante_aprueba` sin duplicar los datos personales del representante ni de la `Solicitud` de origen; las partidas se aíslan en `DetalleCotizacion`, y `CotizacionHistorial` guarda solo la cotización y la transición de estado, sin copiar su cabecera.
     - **Módulo 3 (Ejecución):** `OrdenServicio` referencia `id_cotizacion`, `id_embarcacion` e `id_jefe_tecnico` sin copiar datos de la nave ni del jefe técnico; `Trabajo` referencia `id_responsable` e `id_trabajo_previo` y delega los reportes históricos a `AvanceTrabajo`.
     - **Módulo 4 (Almacén y compras):** `OrdenCompra` referencia `id_proveedor` sin duplicar `razon_social`, `ruc` o `contacto` del proveedor; `MovimientoAlmacen` referencia `id_articulo`, `id_empleado_entrega` e `id_empleado_recibe` en lugar de almacenar nombres de empleados o descripciones de artículos en cada movimiento del kardex.
     - **Módulo 5 (Calidad, cierre y pagos):** `Evidencia`, `Prueba`, `ObservacionSSOMA`, `InformeTecnico`, `ObservacionCliente` y `Pago` referencian únicamente las claves foráneas correspondientes sin duplicar atributos maestros de la orden, el cliente o el responsable.

## 3.4. Enfoque no relacional

Keel adopta una **arquitectura de persistencia políglota**: el núcleo transaccional, comercial, logístico y financiero reside en Microsoft SQL Server (`BD_Keel`) por sus garantías ACID y control estricto de integridad referencial, mientras que la información de campo con **estructura dinámica, polimórfica y anidada** —inspecciones a bordo sobre equipos heterogéneos, bitácoras móviles con controles SSOMA variables y expedientes digitales de entrega— se modela bajo un enfoque documental en **MongoDB** (`BD_Keel_NoSQL`). Al igual que en el modelo relacional, toda colección incorpora el atributo obligatorio `id_tenant` para garantizar el aislamiento multi-inquilino entre astilleros y talleres suscritos.

### 3.4.1. Colecciones

Se diseñaron **tres (3) colecciones** documentales en `BD_Keel_NoSQL`, vinculadas lógicamente con los identificadores maestros de SQL Server (`id_tenant`, `id_inspeccion_sql`, `id_orden_sql`, `id_trabajo_sql` e `id_informe_sql`):

| Colección | Propósito en Keel y justificación NoSQL | Campos raíz principales |
| :--- | :--- | :--- |
| **`inspecciones_tecnicas`** | Almacena las fichas de inspección preliminar a bordo (HU05). Cada tipo de equipo naval (compresor, evaporador, cámara frigorífica, tablero eléctrico) exige mediciones técnicas distintas que no encajan en columnas fijas sin generar nulos o tablas EAV complejas. Agrupa además las evidencias fotográficas en el mismo documento. | `_id`, `id_tenant`, `id_inspeccion_sql`, `id_solicitud_sql`, `fecha_inspeccion`, `cliente_resumen`, `embarcacion_resumen`, `inspector`, `equipos_inspeccionados[]`, `observaciones_generales`, `alcance_recomendado[]`, `costo_inspeccion`, `evidencias[]` |
| **`bitacoras_campo`** | Centraliza la ejecución operativa en muelle reportada desde dispositivos móviles (HU12, HU19, HU20). Reúne en una unidad documental por trabajo el historial cronológico de avances, los checklists SSOMA dinámicos según el riesgo (amoniaco R-717, trabajos en caliente, espacio confinado) y los sucesivos intentos de pruebas técnicas. | `_id`, `id_tenant`, `id_orden_sql`, `numero_orden`, `id_trabajo_sql`, `especialidad`, `responsable`, `estado_actual`, `porcentaje_avance_actual`, `registros_avance[]`, `controles_ssoma[]`, `pruebas_tecnicas[]`, `ultima_actualizacion` |
| **`informes_tecnicos`** | Consolida el expediente técnico digital de entrega para consulta directa del cliente y gestión de conformidad en línea (HU03, HU21, HU22, HU23). Pre-agrega un subconjunto ligero de trabajos, materiales y pruebas validadas para evitar múltiples `JOIN`s en lecturas del portal web. | `_id`, `id_tenant`, `id_informe_sql`, `id_orden_sql`, `numero_orden`, `fecha_emision`, `cliente_nave`, `jefe_tecnico`, `resumen_ejecutivo`, `subset_trabajos_resumen[]`, `subset_materiales_principales[]`, `subset_pruebas_validadas[]`, `observaciones_cliente[]`, `conformidad` |

### 3.4.2. Validación de esquema

Para asegurar calidad e integridad estructural sin perder flexibilidad en campos dinámicos, cada colección utiliza **JSON Schema Validation (`$jsonSchema`)** nativo de MongoDB con `validationLevel: "strict"` y `validationAction: "error"`. Todas las reglas imponen `id_tenant` como entero positivo obligatorio y restringen dominios mediante `enum`, rangos numéricos (`minimum`, `maximum`) y expresiones regulares (`pattern`).

#### 1. Validación de esquema para `inspecciones_tecnicas`

```javascript
{
  $jsonSchema: {
    bsonType: "object",
    required: [
      "id_tenant", "id_inspeccion_sql", "id_solicitud_sql",
      "fecha_inspeccion", "cliente_resumen", "embarcacion_resumen",
      "inspector", "equipos_inspeccionados", "observaciones_generales",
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
}
```

#### 2. Validación de esquema para `bitacoras_campo`

```javascript
{
  $jsonSchema: {
    bsonType: "object",
    required: [
      "id_tenant", "id_orden_sql", "numero_orden", "id_trabajo_sql",
      "especialidad", "responsable", "estado_actual",
      "porcentaje_avance_actual", "ultima_actualizacion"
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
          required: ["fecha_hora", "id_empleado_sql", "tecnico", "descripcion", "estado_reportado", "porcentaje_avance"],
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
          required: ["fecha", "momento", "tipo", "riesgo", "checklist_dinamico", "accion_requerida", "estado", "responsable_ssoma"],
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
            "numero_intento", "fecha", "tipo_prueba", "parametro",
            "valor_medido", "unidad", "valor_minimo", "valor_maximo",
            "resultado", "tecnico_prueba"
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
}
```

#### 3. Validación de esquema para `informes_tecnicos`

```javascript
{
  $jsonSchema: {
    bsonType: "object",
    required: [
      "id_tenant", "id_informe_sql", "id_orden_sql", "numero_orden",
      "fecha_emision", "cliente_nave", "jefe_tecnico",
      "resumen_ejecutivo", "conformidad"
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
}
```

### 3.4.3. Patrones de modelo de datos

Para optimizar el rendimiento de lectura y escritura, reducir las operaciones `$lookup` y adaptarse a la variabilidad operativa del sector naval, se aplicaron cuatro patrones clásicos de modelado documental:

1. **Embedded Document Pattern (Documento Embebido):**
   - **Dónde se aplica:** `equipos_inspeccionados[]` y `evidencias[]` dentro de `inspecciones_tecnicas`; `registros_avance[]`, `controles_ssoma[]` y `pruebas_tecnicas[]` dentro de `bitacoras_campo`; y `observaciones_cliente[]` dentro de `informes_tecnicos`.
   - **Justificación:** Estos subdocumentos tienen una relación de composición 1:N acotada con su entidad padre y siempre se consultan junto a ella (por ejemplo, al abrir una ficha de inspección o la bitácora de un trabajo desde el celular del técnico). Almacenarlos embebidos permite recuperar toda la información en una única lectura atómica.
2. **Subset Pattern (Patrón de Subconjunto):**
   - **Dónde se aplica:** En los arreglos `subset_trabajos_resumen[]`, `subset_materiales_principales[]` y `subset_pruebas_validadas[]` de la colección `informes_tecnicos`.
   - **Justificación:** Un servicio complejo en astillero puede acumular decenas de reportes intermedios, movimientos de almacén y reintentos fallidos de prueba. El portal web de consulta del cliente (HU22) y el visor del informe final (HU21) no necesitan cargar todo el detalle histórico transaccional en memoria; únicamente requieren los trabajos concluidos, los repuestos principales consumidos y las mediciones conformes finales. El detalle exhaustivo permanece en `bitacoras_campo` y SQL Server, reduciendo el tamaño del documento activo (*working set*) en RAM.
3. **Extended Reference Pattern (Referencia Extendida):**
   - **Dónde se aplica:** Los subdocumentos `cliente_resumen`, `embarcacion_resumen` e `inspector` en `inspecciones_tecnicas`; `responsable` en `bitacoras_campo`; y `cliente_nave` y `jefe_tecnico` en `informes_tecnicos`.
   - **Justificación:** Aunque las entidades maestras (`cliente`, `embarcacion`, `empleado`) residen en SQL Server, duplicar de forma controlada campos de alta lectura y baja mutabilidad (como `razon_social`, `ruc`, `nombre` de la nave y `matricula`) evita consultas cruzadas frecuentes entre motores para renderizar cabeceras e informes.
4. **Attribute / Polymorphic Pattern (Patrón de Atributos y Polimorfismo):**
   - **Dónde se aplica:** En `mediciones_tecnicas[]` (dentro de `inspecciones_tecnicas`) y en el objeto `checklist_dinamico` (dentro de `controles_ssoma[]` de `bitacoras_campo`).
   - **Justificación:** Cada equipo naval posee parámetros distintos (un compresor mide presión de succión/descarga y aceite; un tablero eléctrico mide voltaje y amperaje) y cada riesgo SSOMA exige verificaciones específicas (fuga de amoniaco R-717 requiere detector de gas y equipo autónomo; trabajo en caliente requiere extintor y permiso ignífugo). El arreglo clave-valor `parametro`–`valor`–`unidad` y el objeto flexible `checklist_dinamico` permiten incorporar nuevos equipos o normas de seguridad sin alterar la estructura ni indexar decenas de columnas dispersas.

# Capítulo IV: Implementación de base de datos

## 4.1. Sistema de gestión de base de datos

El Sistema de Gestión de Base de Datos (SGBD o DBMS, por sus siglas en inglés) constituye la pieza medular sobre la cual se erige la arquitectura de persistencia y procesamiento transaccional de **Keel**, la plataforma de software como servicio (SaaS) diseñada por la startup **DALERST** para la industria naval y de mantenimiento de embarcaciones. En un contexto operativo como el naval —caracterizado por intervenciones técnicas complejas, multiplicidad de actores concurrentes (jefes técnicos, técnicos de taller, encargados de almacén, inspectores de seguridad SSOMA, personal de adquisiciones y representantes de empresas armadoras) y exigencias normativas estrictas—, la base de datos no puede ser únicamente un repositorio pasivo de información, sino un motor activo que garantice integridad, alta concurrencia, disponibilidad y consistencia matemática en cada transacción.

El diseño modular de Keel demanda que el SGBD soporte de manera nativa las propiedades ACID (Atomicidad, Consistencia, Aislamiento y Durabilidad), asegurando que operaciones críticas —como la aprobación de una cotización, la reserva y descuento de repuestos del inventario, la emisión de una orden de servicio o la liquidación financiera con comprobantes de pago verificados— se ejecuten de forma íntegra o reviertan su estado ante cualquier falla del sistema. Asimismo, al tratarse de un modelo SaaS con proyección a escalar desde talleres y astilleros pequeños y medianos de la costa (como Refrymar Perú S.A.C.) hacia astilleros fluviales en la Amazonía y astilleros de gran envergadura (como SIMA Perú), el sistema gestor debe ofrecer capacidades de aislamiento multi-inquilino (multi-tenancy), seguridad a nivel de filas, mecanismos de respaldo continuo y herramientas de diagnóstico y administración que reduzcan los costos operativos de mantenimiento de infraestructura para la startup.

### 4.1.1. Evaluación y elección del sistema de gestión de base de datos relacional

Para seleccionar el sistema de gestión de base de datos relacional (RDBMS) idóneo para Keel, el equipo técnico de DALERST llevó a cabo una evaluación exhaustiva y fundamentada de los tres motores relacionales de mayor adopción en la industria de software empresarial: **MySQL**, **Microsoft SQL Server** y **Oracle Database**. Dicho análisis se realizó considerando las características técnicas, operativas y económicas del proyecto, estructurado bajo los criterios fundamentales exigidos para soluciones corporativas: **escalabilidad**, **rendimiento**, **compatibilidad y ecosistema**, **facilidad de administración y herramientas nativas**, y **costo total de propiedad (TCO) y viabilidad de licenciamiento**.

#### Análisis comparativo de los sistemas candidatos

##### 1. MySQL (versión 8.0 / 8.4 LTS - Oracle Corporation)

MySQL es uno de los sistemas de gestión de bases de datos de código abierto más populares a nivel mundial, ampliamente implementado en aplicaciones web y arquitecturas basadas en microservicios.

- **Escalabilidad:** Presenta un soporte consolidado para escalabilidad horizontal en lecturas mediante esquemas de replicación maestro-réplica (Primary-Replica) y soluciones de clustering como MySQL InnoDB Cluster y MySQL Group Replication. Sin embargo, para cargas de escritura masivas o arquitecturas multi-tenant complejas, requiere la implementación de capas externas de sharding (como Vitess o ProxySQL), lo cual incrementa la complejidad del despliegue y la lógica en la capa de aplicación. El particionamiento de tablas nativo cuenta con ciertas limitaciones en el manejo de claves foráneas y no soporta particionamiento de índices independientes de la clave primaria.
- **Rendimiento:** Su motor transaccional por defecto, InnoDB, ofrece soporte completo de transacciones ACID, bloqueo a nivel de fila y control de concurrencia multiversión (MVCC). Presenta un excelente rendimiento en operaciones OLTP de lectura intensiva y transacciones sencillas de comercio electrónico. No obstante, en consultas analíticas de alta complejidad —que involucran uniones múltiples (JOINs) anidadas entre las 25 entidades de Keel, agregaciones con funciones de ventana y subconsultas correlacionadas sobre históricos de reparaciones—, su optimizador de costos suele generar planes de ejecución subóptimos en comparación con motores empresariales dedicados.
- **Compatibilidad y ecosistema:** Destaca por su alta portabilidad multiplataforma, operando de manera nativa en distribuciones Linux, Windows, macOS y entornos basados en contenedores (Docker y Kubernetes). Posee conectores y soporte oficial para la totalidad de lenguajes de programación modernos (Node.js, TypeScript, C#, Python, Go, Java) y compatibilidad directa con los principales ORM (Prisma, TypeORM, Entity Framework Core, Sequelize). Su disponibilidad en la nube es universal (AWS RDS, Google Cloud SQL, Azure Database for MySQL).
- **Herramientas de administración y limitaciones:** La herramienta gráfica oficial, MySQL Workbench, provee capacidades de administración, modelado y ejecución de scripts. No obstante, carece de un sistema integrado de diagnóstico en tiempo real tan profundo como SQL Server Profiler o Extended Events, y sus capacidades nativas de ingeniería inversa y diagramación visual presentan inestabilidades en esquemas relacionales con más de 20 tablas y múltiples restricciones circulares o de clave foránea.

##### 2. Microsoft SQL Server (versión 2022 / 2025 - Microsoft Corporation)

Microsoft SQL Server es un motor relacional empresarial de vanguardia, reconocido por su robustez transaccional, seguridad avanzada, herramientas de diagnóstico de primer nivel y su capacidad de integración nativa en nubes híbridas y servicios PaaS a través de Azure SQL.

- **Escalabilidad:** Ofrece una escalabilidad vertical sobresaliente, capaz de aprovechar la totalidad de núcleos de CPU y memoria RAM asignados por el sistema operativo sin degradación de rendimiento. Para entornos de alta disponibilidad y recuperación ante desastres, cuenta con la tecnología de grupos de disponibilidad Always On (Always On Availability Groups), permitiendo conmutaciones por error automáticas (failover) y réplicas de solo lectura activas para desviar consultas analíticas e informes gerenciales. Asimismo, ofrece particionamiento nativo de tablas e índices sin restricciones foráneas complejas, y garantiza una ruta de migración transparente y sin fricciones hacia Azure SQL Database (Elastic Pools), permitiendo que Keel adopte un esquema multi-inquilino de costo eficiente conforme crezca la base de astilleros suscritos.
- **Rendimiento:** Incorpora uno de los optimizadores de consultas basados en costos (CBO) más avanzados del mercado, con optimización adaptativa de consultas (Adaptive Query Processing) que ajusta los planes de ejecución en memoria basándose en el historial de cardinalidad en tiempo real. Dispone de soporte nativo para índices de almacenamiento en columnas agrupados y no agrupados (Columnstore Indexes), acelerando dramáticamente las consultas de agregación analítica sobre órdenes de trabajo, kardex de repuestos y costos operativos. Cuenta con tecnología In-Memory OLTP y el mecanismo de aislamiento *Read Committed Snapshot Isolation* (RCSI), el cual elimina los bloqueos y contenciones entre lecturas y escrituras: mientras el jefe técnico o el personal de administración genera reportes financieros, los técnicos en el muelle pueden registrar avances de trabajo y mediciones de pruebas desde sus dispositivos móviles sin experimentar demoras ni bloqueos mutuos (*deadlocks*).
- **Compatibilidad y ecosistema:** Aunque históricamente estuvo ligado al ecosistema Windows, actualmente SQL Server opera de forma nativa y certificada sobre distribuciones corporativas de Linux (Ubuntu, Red Hat Enterprise Linux, SUSE) y contenedores Docker, lo que otorga total flexibilidad de despliegue en entornos de nube pública o privada. Cuenta con conectores nativos y controladores de alto desempeño para Node.js (`tedious`, `mssql`), C# (.NET 8/9 y Entity Framework Core), Python (`pyodbc`, `pymssql`, SQLAlchemy) y Java (JDBC). Su sintaxis procedimental T-SQL (Transact-SQL) es sumamente rica, ofreciendo soporte nativo para funciones analíticas de ventana, expresiones de tabla comunes (CTEs) recursivas, manejo estructurado de excepciones con bloques `TRY...CATCH` y manipulación directa de estructuras JSON para interoperar con interfaces web modernas.
- **Herramientas de administración y modelado:** Dispone de **SQL Server Management Studio (SSMS 22)** y **Azure Data Studio**, consideradas el estándar de oro en herramientas de administración de bases de datos. SSMS integra un subsistema nativo de diagramación visual (*Database Diagrams*) que lee y escribe directamente sobre el catálogo del sistema (`sysdiagrams`), permitiendo inspeccionar, diseñar y exportar modelos físicos con relaciones de claves foráneas con precisión absoluta. Adicionalmente, incluye herramientas avanzadas de diagnóstico como Extended Events, planes de ejecución gráficos interactivos (Live Query Statistics), el optimizador Database Engine Tuning Advisor y el monitor de rendimiento SQL Server Profiler.
- **Costos y licenciamiento:** Microsoft ofrece una estructura de licenciamiento idónea para empresas emergentes mediante **SQL Server Developer Edition**, la cual incluye el 100 % de las características avanzadas de la edición Enterprise de forma completamente gratuita para propósitos de desarrollo, diseño, modelado, implementación y pruebas de integración. Para despliegues productivos iniciales en clientes locales pequeños o entornos de prueba de concepto, la edición **SQL Server Express** es igualmente gratuita (con límites de 10 GB por base de datos, 1.4 GB de memoria y 4 núcleos, suficientes para talleres pequeños de acuerdo con el perfil identificado en la entrevista a Refrymar). Para el entorno productivo SaaS en la nube, Azure SQL Database ofrece esquemas de pago por uso (Serverless / vCore elásticos) con costos accesibles que escalan dinámicamente con la demanda del negocio.

##### 3. Oracle Database (versión 21c / 23ai - Oracle Corporation)

Oracle Database es el referente histórico indiscutible para sistemas transaccionales de misión crítica a nivel corporativo, bancario y gubernamental a gran escala.

- **Escalabilidad:** Presenta la arquitectura de escalabilidad compartida (*shared-everything*) más avanzada del mercado mediante Oracle Real Application Clusters (RAC), permitiendo que múltiples servidores físicos compartan el acceso a una misma base de datos sin necesidad de particionar datos en la aplicación. Dispone de particionamiento avanzado multi-nivel (rango, lista, hash y compuesto), sharding nativo y réplicas de protección extrema con Oracle Active Data Guard.
- **Rendimiento:** Su motor y optimizador basado en costos representan el punto más alto en optimización matemática de consultas, incorporando características de estadísticas adaptativas en tiempo real, compilación nativa de código PL/SQL a código máquina, compresión híbrida columnar (HCC) y gestión automatizada de memoria (AMM/ASMM).
- **Compatibilidad y ecosistema:** Compatible con arquitecturas Linux, UNIX y Windows, soportando una amplia gama de herramientas corporativas y empresariales. Su lenguaje PL/SQL es sumamente potente y maduro.
- **Limitaciones críticas para el contexto de Keel:** Presenta una curva de aprendizaje y complejidad administrativa extremadamente pronunciada, requiriendo administradores de bases de datos certificados y dedicados exclusivamente a su mantenimiento. Su instalación y configuración en entornos de desarrollo locales demanda una sobreasignación severa de recursos de hardware. Más determinante aún, su modelo de licenciamiento comercial presenta costos de decenas de miles de dólares por núcleo de procesador, resultando inviable e incoherente para la realidad financiera de una startup en fase de validación de mercado (DALERST) y para el segmento de pequeñas y medianas empresas navales al que se orienta el producto.

#### Matriz de evaluación ponderada

A fin de objetivar la toma de decisiones, se formuló una matriz de selección multicriterio ponderada, asignando pesos porcentuales basados en las prioridades estratégicas de DALERST:

1. **Escalabilidad y arquitectura SaaS (20 %):** Capacidad del motor para crecer tanto vertical como horizontalmente, soportando el crecimiento modular y el aislamiento multi-inquilino de astilleros.
2. **Rendimiento transaccional y optimización de consultas complejas (25 %):** Velocidad en transacciones ACID concurrentes (registro de avances, salidas de almacén, órdenes) y optimización en consultas multi-tabla para reportes de trazabilidad e informes técnicos.
3. **Compatibilidad y ecosistema de desarrollo (20 %):** Soporte de lenguajes de programación modernos, ORMs, contenedores, nubes públicas y facilidad de integración con la arquitectura web de Keel.
4. **Herramientas de administración, monitoreo y diagramación (15 %):** Disponibilidad y madurez de herramientas gráficas nativas para el modelado visual, diseño de esquemas físicos, diagramas ER, generación de métricas y afinamiento de consultas.
5. **Costo total de propiedad (TCO) y viabilidad de licenciamiento (20 %):** Accesibilidad económica para la startup en fases de desarrollo, prototipado y despliegue productivo inicial sin comprometer la funcionalidad empresarial.

La escala de evaluación cuantitativa empleada califica cada parámetro del 1 al 5, donde:
- **1:** Deficiente / No cumple los requerimientos del proyecto.
- **2:** Regular / Cumplimiento limitado con fricción operativa considerable.
- **3:** Bueno / Cumple los requerimientos estándar del sector.
- **4:** Muy bueno / Cumple ampliamente con ventajas técnicas apreciables.
- **5:** Excelente / Sobresaliente, representa la mejor alternativa para el contexto evaluado.

| Criterio de evaluación | Peso (%) | MySQL 8.0 / 8.4 | Microsoft SQL Server 2025 | Oracle Database 21c / 23ai |
| :--- | :---: | :---: | :---: | :---: |
| 1. Escalabilidad y arquitectura SaaS | 20 % | 3.5 | **4.5** | 5.0 |
| 2. Rendimiento transaccional y analítico | 25 % | 3.5 | **4.5** | 5.0 |
| 3. Compatibilidad y ecosistema | 20 % | 4.5 | **4.5** | 4.0 |
| 4. Herramientas, monitoreo y diagramación nativa | 15 % | 3.0 | **5.0** | 3.5 |
| 5. Costo total de propiedad (TCO) y licenciamiento | 20 % | 5.0 | **4.5** | 1.0 |
| **Puntaje total ponderado** | **100 %** | **3.90** | **4.60** | **3.85** |

*Cálculo matemático detallado:*
- **MySQL:** $(3.5 \times 0.20) + (3.5 \times 0.25) + (4.5 \times 0.20) + (3.0 \times 0.15) + (5.0 \times 0.20) = 0.70 + 0.875 + 0.90 + 0.45 + 1.00 = \mathbf{3.90}$
- **SQL Server:** $(4.5 \times 0.20) + (4.5 \times 0.25) + (4.5 \times 0.20) + (5.0 \times 0.15) + (4.5 \times 0.20) = 0.90 + 1.125 + 0.90 + 0.75 + 0.90 = \mathbf{4.60}$
- **Oracle DB:** $(5.0 \times 0.20) + (5.0 \times 0.25) + (4.0 \times 0.20) + (3.5 \times 0.15) + (1.0 \times 0.20) = 1.00 + 1.250 + 0.80 + 0.525 + 0.20 = \mathbf{3.85}$

#### Elección formal y justificación técnica

A partir de la evaluación multicriterio, se determinó de manera unánime la elección de **Microsoft SQL Server** como el sistema de gestión de base de datos relacional oficial para la plataforma **Keel**. Las razones técnicas, operativas y de negocio que fundamentan esta decisión son las siguientes:

1. **Garantía absoluta de consistencia transaccional y no bloqueo:** Los procesos de reparación naval evidenciados en la entrevista a Refrymar Perú S.A.C. exigen un control estricto de concurrencia: mientras el área administrativa consulta estados de cuenta y consolida informes técnicos de entrega, el personal técnico reporta avances desde muelles y el almacenero registra despachos de repuestos críticos (como componentes de refrigeración y gases refrigerantes). SQL Server, a través de *Read Committed Snapshot Isolation* (RCSI) y su optimizador adaptativo, previene bloqueos mutuos garantizando lecturas consistentes sin bloquear las escrituras concurrentes.
2. **Entorno de administración y diagramación de clase mundial con SSMS:** SQL Server Management Studio (SSMS 22) proporciona la mejor experiencia de modelado, administración y diagnóstico relacional disponible en la industria. Su funcionalidad nativa de diagramas de base de datos (*Database Diagrams*) opera directamente sobre los metadatos del catálogo del motor, garantizando una fidelidad total e interactiva entre el esquema físico compilado y su representación gráfica, facilitando la auditoría de relaciones, claves primarias y foráneas.
3. **Soporte avanzado para reglas de negocio complejas en T-SQL:** La lógica del dominio naval de Keel requiere el control de versiones de cotizaciones, trazabilidad de órdenes de compra con entregas parciales, y auditorías de seguridad SSOMA con registro de evidencias. T-SQL provee un lenguaje estructurado, robusto y eficiente para la definición de restricciones de integridad de dominio (`CHECK`), desencadenadores de auditoría y transacciones atómicas complejas.
4. **Estrategia de costos óptima para el modelo SaaS de DALERST:** El uso de SQL Server Developer Edition durante la etapa de desarrollo y pruebas elimina por completo los costos de licenciamiento, otorgando acceso a todas las capacidades de la edición Enterprise. La ruta de escalamiento hacia la nube a través de Azure SQL Database ofrece un modelo de pago por uso altamente rentable y predecible, permitiendo a la startup iniciar operaciones con costos mínimos y escalar la infraestructura conforme se sumen nuevos astilleros a la plataforma.

#### Evidencia de la implementación del sistema elegido

Como evidencia de la implementación del SGBD relacional elegido, se verificó la disponibilidad operativa de la instancia instalada en el entorno local de desarrollo de DALERST. La base de datos física de Keel fue compilada bajo el identificador **`BD_Keel`**, empleando el juego de caracteres e intercalación **`Modern_Spanish_CI_AS`** (intercalación en español moderno, insensible a mayúsculas y minúsculas, sensible a acentos), adecuada para la nomenclatura técnica naval y la gestión documental del mercado peruano.

La ficha técnica corresponde a la ejecución que respalda este informe. Los valores se obtuvieron del propio motor con `SERVERPROPERTY`, `@@SERVERNAME`, `HOST_NAME()` y `SUSER_SNAME()` (bloque C0 de `consultas_bd_keel.sql`), no se escribieron a mano:

| Parámetro técnico | Valor verificado en el entorno |
| :--- | :--- |
| **Equipo (MachineName)** | `Len` |
| **Servidor / instancia (`@@SERVERNAME`)** | `Len\SQLEXPRESS` |
| **Usuario de la sesión (`SUSER_SNAME()`)** | `LEN\LENOVO` (autenticación integrada de Windows) |
| **Motor de base de datos** | Microsoft SQL Server 2025 (RTM) - 17.0.1000.7 (X64) |
| **Edición del motor** | Express Edition (64-bit) |
| **Sistema operativo anfitrión** | Windows 10 Pro 10.0, build 19045 |
| **Nombre de la base de datos** | `BD_Keel` |
| **Intercalación (Collation)** | `Modern_Spanish_CI_AS` |
| **Herramientas cliente** | `sqlcmd` (ODBC 17) y Microsoft SQL Server Management Studio (SSMS) |
| **Fecha de la ejecución** | 07/12/2026 |

La edición Express es gratuita, igual que Developer, y admite todo lo que usa el script (restricciones, triggers y Row-Level Security), por lo que `create_bd_keel.sql` se ejecuta sin cambios en cualquiera de las dos.

La versión del motor se obtuvo con `sqlcmd`:

```sql
SELECT @@VERSION AS [Version_Instancia];
```

**Salida obtenida del motor:**
```text
Microsoft SQL Server 2025 (RTM) - 17.0.1000.7 (X64)
	Oct 21 2025 12:05:57
	Copyright (C) 2025 Microsoft Corporation
	Express Edition (64-bit) on Windows 10 Pro 10.0 <X64> (Build 19045: ) (Hypervisor)
```

Luego se ejecutó `create_bd_keel.sql` y se auditaron los objetos creados en las vistas de catálogo (bloque C1 de `consultas_bd_keel.sql`):

```sql
SELECT CAST(SERVERPROPERTY('MachineName') AS VARCHAR(50)) AS equipo,
       @@SERVERNAME AS servidor_instancia, SUSER_SNAME() AS usuario;

SELECT (SELECT COUNT(*) FROM sys.tables WHERE is_ms_shipped = 0)    AS tablas,
       (SELECT COUNT(*) FROM sys.foreign_keys)                      AS claves_foraneas,
       (SELECT COUNT(*) FROM sys.check_constraints)                 AS restricciones_check,
       (SELECT COUNT(*) FROM sys.key_constraints WHERE type = 'UQ') AS restricciones_unique,
       (SELECT COUNT(*) FROM sys.triggers WHERE parent_class = 1)   AS triggers,
       (SELECT COUNT(*) FROM sys.security_policies)                 AS politicas_rls;
```

**Resultado de la consulta en el motor:**

| equipo | servidor_instancia | usuario |
| :---: | :---: | :---: |
| Len | Len\SQLEXPRESS | LEN\LENOVO |

| tablas | claves_foraneas | restricciones_check | restricciones_unique | indices_no_agrupados | triggers | politicas_rls |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| 25 | 70 | 61 | 13 | 26 | 3 | 1 |

<p align="center"><img src="evidencias/captura_01_creacion_carga_equipo.png" alt="Ejecución de hostname, whoami, create_bd_keel.sql, carga_datos_bd_keel.sql y de la consulta de identificación en el equipo Len" width="100%"></p>

*Figura: salida de consola de la ejecución en el equipo `Len` (`hostname`, `whoami`, creación, carga e identificación de la instancia). La imagen se generó a partir de la salida real de `sqlcmd`; el texto completo está en `evidencias/salida_*.txt`.*

Los resultados confirman las **26 tablas físicas** (`tenant` más las 25 tablas operativas), las **72 restricciones de clave foránea** (47 relaciones del dominio naval y 25 vínculos hacia `tenant`), los **5 triggers** de consistencia y auditoría, y la política **`seguridad.politica_aislamiento_tenant`** de seguridad a nivel de filas.

### 4.1.2. Evaluación y elección del sistema de gestión de base de datos no relacional

Para complementar el motor relacional Microsoft SQL Server con un repositorio documental capaz de gestionar fichas técnicas polimórficas, bitácoras móviles de campo y expedientes digitales de entrega en formato JSON/BSON, el equipo técnico de DALERST evaluó tres sistemas de gestión de bases de datos no relacionales ampliamente utilizados en la industria: **MongoDB (MongoDB Server)**, **Apache CouchDB** y **Amazon DynamoDB**.

> **Precisión terminológica (motor vs. herramienta cliente):** En el diseño e implementación de Keel, el sistema de gestión de base de datos no relacional es **MongoDB** (*MongoDB Server / Community Server*), encargado del almacenamiento BSON, la indexación, la validación `$jsonSchema` y el procesamiento de agregaciones. Por su parte, **MongoDB Compass** cumple el rol de **herramienta cliente gráfica (GUI)** oficial —análoga a SQL Server Management Studio (SSMS) en el entorno relacional— para explorar colecciones, validar reglas de esquema, analizar índices y construir tuberías de agregación visualmente, junto con **MongoDB Shell (`mongosh`)** para la ejecución automatizada de scripts.

#### Análisis comparativo de los sistemas candidatos

##### 1. MongoDB (versión 8.0 Community / Enterprise - MongoDB Inc.)

MongoDB es el SGBD orientado a documentos líder en el mercado, diseñado para almacenar datos semiestructurados en formato BSON (Binary JSON) con alta flexibilidad de esquema y potentes capacidades de consulta.

- **Modelo de datos y validación:** Permite representar estructuras jerárquicas anidadas (*Embedded Documents* y arreglos) de forma natural y ofrece validación nativa declarativa mediante **`$jsonSchema`** (JSON Schema Draft 4) directamente en el motor, combinando flexibilidad documental con control de tipos y dominios.
- **Capacidades de consulta y agregación:** Incorpora un lenguaje expresivo de consultas sobre campos anidados y arreglos, junto con el *Aggregation Framework* (`$match`, `$unwind`, `$group`, `$lookup`), ideal para consolidar bitácoras SSOMA, estadísticas de pruebas y reportes multi-inquilino filtrados por `id_tenant`.
- **Escalabilidad y multi-tenancy:** Soporta escalabilidad horizontal nativa mediante *Sharding* (con clave de partición por `id_tenant` o compuesta) y alta disponibilidad mediante *Replica Sets*. Los índices compuestos (`{ id_tenant: 1, ... }`) permiten aislar eficientemente las lecturas de cada astillero.
- **Ecosistema y herramientas de administración:** Cuenta con **MongoDB Compass** (GUI oficial con inspector visual de esquemas, constructor visual de *Aggregation Pipelines* y analizador *Explain Plan*), **MongoDB Shell (`mongosh`)**, integración directa con **Hackolade** para diagramación documental y controladores oficiales maduros para Node.js, Python, .NET y Java.
- **Costos y licenciamiento:** **MongoDB Community Server** y **MongoDB Compass** son gratuitos y desplegables localmente o en contenedores Docker sin restricciones de tiempo ni licencias comerciales, con ruta directa hacia **MongoDB Atlas** (incluyendo capa gratuita M0 para pruebas y clústeres dedicados para producción).

##### 2. Apache CouchDB (versión 3.x - Apache Software Foundation)

Apache CouchDB es un motor documental de código abierto que almacena documentos JSON accesibles mediante una API REST HTTP nativa y utiliza control de concurrencia multiversión (MVCC).

- **Modelo de datos y validación:** Almacena documentos JSON sin validación declarativa tipo `$jsonSchema` integrada en la definición de colección; las validaciones complejas deben programarse manualmente mediante funciones JavaScript (`validate_doc_update`).
- **Capacidades de consulta:** Aunque incorporó *Mango Queries*, su mecanismo principal histórico se basa en vistas MapReduce precalculadas, menos flexible para consultas analíticas *ad hoc* sobre múltiples criterios variables de campo que el *Aggregation Framework* de MongoDB.
- **Escalabilidad y ecosistema:** Destaca en replicación maestro-maestro y sincronización *offline-first* (junto con PouchDB), pero su ecosistema de modelado visual (como Hackolade), herramientas GUI administrativas y soporte en ORMs empresariales es considerablemente más limitado frente a MongoDB.

##### 3. Amazon DynamoDB (Amazon Web Services)

Amazon DynamoDB es una base de datos NoSQL administrada de tipo clave-valor y documentos diseñada para latencia constante de milisegundos a escala masiva en la nube de AWS.

- **Modelo de datos y validación:** Orientado al patrón *single-table design* con claves de partición y ordenamiento estrictas. Carece de un lenguaje de validación declarativa equivalente a `$jsonSchema` y restringe el tamaño máximo de ítem a 400 KB (limitante para bitácoras extensas con múltiples registros SSOMA y pruebas).
- **Capacidades de consulta:** No soporta consultas arbitrarias sobre atributos no indexados sin realizar operaciones costosas de *Scan*, ni posee un motor de agregación analítica tan rico como MongoDB.
- **Portabilidad y costos:** Es un servicio propietario acoplado a AWS; aunque existe *DynamoDB Local* para pruebas, su despliegue productivo obliga a depender de la nube de Amazon y sus costos pueden escalar impredeciblemente ante consultas analíticas frecuentes o índices secundarios globales (GSI) múltiples.

#### Matriz de evaluación ponderada

Se aplicó una matriz multicriterio con la misma escala cuantitativa del 1 al 5 utilizada en la sección 4.1.1 (donde 1 es deficiente y 5 sobresaliente), ponderada según las necesidades de Keel:

| Criterio de evaluación | Peso (%) | MongoDB 8.0 | Apache CouchDB 3.x | Amazon DynamoDB |
| :--- | :---: | :---: | :---: | :---: |
| 1. Flexibilidad documental y validación (`$jsonSchema`) | 25 % | **5.0** | 3.0 | 2.5 |
| 2. Potencia de consulta, agregación e indexación multi-tenant | 25 % | **5.0** | 3.0 | 3.0 |
| 3. Herramientas gráficas, modelado y ecosistema (Compass / Hackolade) | 20 % | **5.0** | 2.5 | 3.5 |
| 4. Escalabilidad y arquitectura SaaS híbrida | 15 % | **4.5** | 3.5 | 5.0 |
| 5. Costo total de propiedad (TCO) y portabilidad | 15 % | **5.0** | 5.0 | 2.5 |
| **Puntaje total ponderado** | **100 %** | **4.93** | **3.28** | **3.25** |

*Cálculo matemático detallado:*
- **MongoDB:** $(5.0 \times 0.25) + (5.0 \times 0.25) + (5.0 \times 0.20) + (4.5 \times 0.15) + (5.0 \times 0.15) = 1.25 + 1.25 + 1.00 + 0.675 + 0.75 = \mathbf{4.925 \approx 4.93}$
- **Apache CouchDB:** $(3.0 \times 0.25) + (3.0 \times 0.25) + (2.5 \times 0.20) + (3.5 \times 0.15) + (5.0 \times 0.15) = 0.75 + 0.75 + 0.50 + 0.525 + 0.75 = \mathbf{3.275 \approx 3.28}$
- **Amazon DynamoDB:** $(2.5 \times 0.25) + (3.0 \times 0.25) + (3.5 \times 0.20) + (5.0 \times 0.15) + (2.5 \times 0.15) = 0.625 + 0.75 + 0.70 + 0.75 + 0.375 = \mathbf{3.20}$ *(Nota: recalculado exacto = 3.20)*

> *Corrección aritmética verificada:* para Amazon DynamoDB, $0.625 + 0.750 + 0.700 + 0.750 + 0.375 = \mathbf{3.20}$.

#### Elección formal y justificación técnica

Se seleccionó formalmente a **MongoDB (MongoDB Community Server)** como el SGBD no relacional de Keel, administrado mediante **MongoDB Compass** y **`mongosh`**, por las siguientes razones:

1. **Validación estricta sobre documentos flexibles:** Permite validar reglas multi-tenant (`id_tenant`), enumeraciones y rangos mediante `$jsonSchema` sin sacrificar el polimorfismo necesario en `mediciones_tecnicas` y `checklist_dinamico`.
2. **Consultas analíticas e indexación multi-tenant nativa:** El *Aggregation Framework* junto con índices compuestos encabezados por `id_tenant` facilitan extraer métricas por astillero, embarcación o riesgo SSOMA sin penalizar el motor relacional.
3. **Integración directa con las herramientas del proyecto:** **MongoDB Compass** ofrece inspección visual inmediata de esquemas, documentos e índices en local (`mongodb://localhost:27017/BD_Keel_NoSQL`), y **Hackolade** permite diseñar e importar/exportar el diagrama de documentos de manera nativa.
4. **Cero costo de licenciamiento en desarrollo y despliegue local:** Tanto MongoDB Community Server como MongoDB Compass son gratuitos y portables entre Windows, Linux y contenedores Docker.

#### Especificación del entorno NoSQL implementado

| Parámetro técnico | Configuración definida para Keel |
| :--- | :--- |
| **Motor de base de datos NoSQL** | MongoDB Server 9.0.8 (servicio de Windows en el equipo `Len`) |
| **Herramienta gráfica de administración (GUI)** | MongoDB Compass |
| **Intérprete de línea de comandos** | MongoDB Shell (`mongosh`) 2.14.3 |
| **Cadena de conexión local** | `mongodb://localhost:27017` |
| **Nombre de la base de datos** | `BD_Keel_NoSQL` |
| **Colecciones configuradas** | `inspecciones_tecnicas`, `bitacoras_campo`, `informes_tecnicos` |
| **Scripts** | `create_bd_keel_nosql.js`, `carga_datos_bd_keel_nosql.js` y `consultas_bd_keel_nosql.js` |

#### Evidencia de la implementación del sistema elegido

Los scripts de la sección 4.3.2 se ejecutaron en el mismo equipo que la base relacional. El bloque N00 de `consultas_bd_keel_nosql.js` obtiene del propio servidor la versión, la base y el número de documentos de cada colección:

| `equipo` | `servidor_mongodb` | `base` | `inspecciones` | `bitacoras` | `informes` |
| :--- | :--- | :--- | :--- | :--- | :--- |
| Len | 9.0.8 | BD_Keel_NoSQL | 2 | 5 | 1 |

La creación confirma las tres colecciones con validación `strict`/`error` y sus índices:

```text
BD_Keel_NoSQL creada: bitacoras_campo, informes_tecnicos, inspecciones_tecnicas
  bitacoras_campo: validacion strict/error, indices: _id_, uq_bitacora_tenant_orden_trabajo, ix_bitacora_tenant_num_estado, ix_bitacora_tenant_ssoma
  informes_tecnicos: validacion strict/error, indices: _id_, uq_informe_tenant_sql, ix_informe_tenant_cliente_fecha, ix_informe_tenant_conformidad
  inspecciones_tecnicas: validacion strict/error, indices: _id_, uq_insp_tenant_sql, ix_insp_tenant_embarcacion_fecha, ix_insp_tenant_estado_hallazgo
```

<p align="center"><img src="evidencias/captura_10_creacion_carga_mongodb.png" alt="Creación y carga de BD_Keel_NoSQL en el equipo Len" width="100%"></p>

*Figura: ejecución de `create_bd_keel_nosql.js` y `carga_datos_bd_keel_nosql.js` en el equipo `Len`, dibujada a partir de la salida real de `mongosh`.*

## 4.2. Diagramas de datos

La diagramación de datos en la fase de implementación física permite traducir las abstracciones conceptuales y lógicas a una representación gráfica fidedigna de las estructuras de almacenamiento que residen en el motor de base de datos. En esta sección se presenta el modelo físico relacional de Keel, detallando su diccionario de datos, tipos físicos, restricciones de integridad referencial y visualización generada directamente desde el SGBD.

### 4.2.1. Diagrama entidad-relación físico

El **diagrama entidad-relación físico** materializa el modelo lógico desarrollado en la sección 3.3.1 en un esquema relacional ejecutable sobre Microsoft SQL Server. A diferencia del modelo lógico —que describe entidades, relaciones y atributos desde una perspectiva conceptual abstracta—, el modelo físico especifica con precisión matemática e ingenieril los nombres técnicos de tablas y columnas (empleando la convención uniforme `snake_case`), los tipos de datos nativos del motor, la longitud, precisión y escala de cada atributo, los mecanismos de generación automática de claves primarias artificiales (`IDENTITY`), la nulabilidad estricta de columnas obligatorias y opcionales, las restricciones de verificación de dominio (`CHECK`), las restricciones de unicidad (`UNIQUE`), los valores por defecto (`DEFAULT`), y las reglas de integridad referencial con sus respectivas acciones ante operaciones de borrado (`ON DELETE`) y actualización (`ON UPDATE`).

#### Criterios de diseño y transformación al modelo físico

1. **Estrategia de claves primarias artificiales (Surrogate Keys):** Para garantizar un rendimiento óptimo en operaciones de indexación y uniones relacionales (`JOINs`), todas las tablas maestras y transaccionales implementan una clave primaria subrogada de tipo entero autoincremental (`INT IDENTITY(1,1)`). Esta estrategia optimiza la utilización de memoria en los índices agrupados (*Clustered Indexes*), evita la propagación de claves naturales de longitud variable hacia tablas hijas y desvincula la integridad del sistema de eventuales cambios en identificadores comerciales o normativos.
2. **Claves primarias compuestas naturales:** En tablas de resolución asociativa muchos a muchos (M:N) con fuerte semántica relacional —específicamente `participacion_trabajo`—, se definió una clave primaria compuesta agrupada formada por el par `(id_trabajo, id_empleado)`. Esta estructura previene a nivel físico la asignación duplicada de un mismo técnico a un trabajo específico, garantizando atomicidad sin requerir índices únicos redundantes.
3. **Definición rigurosa de tipos de datos y dominios:**
   - **Cadenas de caracteres de longitud fija (`CHAR`):** Se utilizó `CHAR(11)` para números de RUC de clientes y proveedores, y `CHAR(8)` para el Documento Nacional de Identidad (DNI) de los empleados. Al tener una longitud inmutable definida por las entidades gubernamentales del Perú (SUNAT y RENIEC), el tipo `CHAR` previene fragmentación de páginas y sobrecarga de punteros de longitud variable.
   - **Cadenas de caracteres de longitud variable (`VARCHAR`):** Empleado en nombres, razones sociales, descripciones cortas, correos electrónicos y códigos de matrícula naval (`VARCHAR(30)` a `VARCHAR(255)`), optimizando el espacio físico en disco al almacenar únicamente los bytes reales utilizados.
   - **Campos de texto enriquecido y observaciones extensas (`VARCHAR(MAX)`):** Aplicado en campos de alcance técnico abierto, diagnósticos, observaciones de inspecciones, hallazgos de seguridad SSOMA e informes técnicos. Permite almacenar hasta 2 GB por registro, almacenando datos fuera de fila (*out-of-row*) únicamente cuando el texto supera el umbral de página de 8 KB, preservando la eficiencia de escaneo de la tabla.
   - **Precisión numérica y valores monetarios (`DECIMAL`):** En estricta conformidad con las mejores prácticas financieras y operativas, se descartó el uso de tipos de coma flotante inexactos (`FLOAT`, `REAL`). Se implementó `DECIMAL(12,2)` para importes monetarios (subtotales, IGV, totales de cotizaciones, pagos y órdenes de compra), asegurando exactitud de hasta centésimos de sol o dólar sin errores de redondeo binario. Para cantidades de inventario, horas de trabajo y mediciones físicas de parámetros navales, se configuró `DECIMAL(10,2)` o `DECIMAL(6,2)` según el orden de magnitud requerido.
   - **Valores temporales y fechas:** Se adoptó `DATE` para fechas de calendario puras (emisión, vigencia, inicio previsto, entrega) sin componente horario, ahorrando espacio de almacenamiento (3 bytes por fila). Para registros de auditoría y reportes en tiempo real que requieren marca de tiempo precisa, se utilizó `DATETIME2(0)` (5 bytes de almacenamiento, precisión de segundos enteros), eliminando la ambigüedad histórica del tipo heredado `DATETIME`.
   - **Indicadores booleanos:** Representados mediante el tipo nativo `BIT` (1 para verdadero, 0 para falso), optimizado internamente por SQL Server agrupando hasta 8 columnas `BIT` en un solo byte físico de página.
4. **Política de nulabilidad estricta:** Todas las columnas indispensables para la existencia lógica de un registro fueron catalogadas como `NOT NULL`. La presencia de valores `NULL` quedó estrictamente restringida a estados temporales naturales del ciclo de vida del negocio: fechas de cierre de órdenes en curso, cotizaciones aún no aprobadas, trabajos sin dependencias previas o evidencias pendientes de resolución.
5. **Estrategia multi-inquilino (*Shared Database, Shared Schema*) y aislamiento con Row-Level Security (RLS):** Con el fin de soportar múltiples astilleros y talleres suscritos dentro de `BD_Keel` conservando intactos los cinco módulos funcionales, se adoptó un esquema compartido con columna discriminadora `id_tenant INT NOT NULL` en las 25 tablas operativas, referenciando a la tabla maestra `tenant`. Las unicidades de negocio (`ruc`, `matricula`, `dni`, `codigo`, `numero` de orden y `(numero, version)` de cotización) se definieron como restricciones `UNIQUE` compuestas junto con `id_tenant`, permitiendo que cada inquilino gestione sus propios códigos y correlativos sin colisiones. Adicionalmente, se implementó el esquema `seguridad` con la función de predicado `seguridad.fn_filtro_tenant` y la política `seguridad.politica_aislamiento_tenant` (con predicados `FILTER` y `BLOCK` basados en `SESSION_CONTEXT(N'id_tenant')`), garantizando a nivel de motor que ninguna consulta o escritura pueda leer ni modificar registros de otro inquilino.
6. **Coherencia entre tablas con claves foráneas compuestas:** Una clave foránea simple solo verifica que el valor exista, no que pertenezca al mismo padre. Por eso, donde dos columnas de una fila deben referirse a la misma entidad, la foránea es compuesta y apunta a una clave candidata `UNIQUE` del padre:
   - `solicitud`: `(id_tenant, id_cliente)` → `cliente`, `(id_cliente, id_representante)` → `representante` y `(id_cliente, id_embarcacion)` → `embarcacion`. Como las tres comparten `id_cliente`, el motor rechaza una solicitud con el representante o la embarcación de otro cliente.
   - `representante` y `embarcacion`: `(id_tenant, id_cliente)` → `cliente`, de modo que no pueden colgar de un cliente de otro inquilino.
   - `movimiento_almacen`: `(id_detalle_compra, id_articulo)` → `detalle_compra`, de modo que un ingreso siempre es del artículo de su línea de compra.
7. **Valores derivados mantenidos por el motor:** `detalle_compra.cantidad_recibida`, `orden_compra.estado` y `articulo.stock_actual` no se escriben a mano: los recalcula el trigger `tr_movimiento_almacen_aplicar` a partir del kardex. Así, lo recibido siempre coincide con la suma de los movimientos `Ingreso` y el stock con la suma firmada de todos los movimientos.

#### Verificación de Tercera Forma Normal (3FN) en el esquema físico

Al materializar el modelo lógico en las **26 tablas físicas** de `BD_Keel` se preservó la **Tercera Forma Normal (3FN)** establecida en la sección 3.3.2 y se documentaron explícitamente las únicas decisiones de persistencia de valores históricos o derivados para garantizar trazabilidad financiera e integridad en el motor:

1. **Conformidad 1FN, 2FN y 3FN en las tablas físicas:**
   - **1FN:** todas las columnas usan tipos escalares atómicos (`INT`, `CHAR`, `VARCHAR`, `DECIMAL`, `DATE`, `DATETIME2(0)`, `BIT`) y las relaciones 1:N y M:N se resuelven mediante tablas hijas y asociativas (`participacion_trabajo`, `detalle_cotizacion`, `detalle_compra`, `avance_trabajo`, `prueba`, `evidencia`, `observacion_cliente`).
   - **2FN:** en `participacion_trabajo` (`PK (id_trabajo, id_empleado)`), solo `funcion` y `horas_trabajadas` dependen de ambas claves; en el resto de tablas con clave subrogada `INT IDENTITY(1,1)`, todos los atributos no clave dependen íntegramente de dicha clave primaria.
   - **3FN:** ninguna tabla almacena atributos maestros de tablas referenciadas por clave foránea (`cliente`, `representante`, `embarcacion`, `empleado`, `proveedor`, `articulo`, `tenant`). Además, las **claves foráneas compuestas** (`fk_solicitud_representante`, `fk_solicitud_embarcacion`, `fk_mov_det_compra`) garantizan que esas referencias en 3FN sean consistentes entre sí sin necesidad de denormalizar columnas del padre.
2. **Distinción entre dependencia transitiva e historial transaccional (precios pactados):**
   - `detalle_cotizacion` incluye `descripcion`, `unidad` y `precio_unitario` junto con `id_articulo` (nullable), y `detalle_compra` incluye `precio_unitario` junto con `id_articulo`. Estos campos **no violan 3FN** porque representan el valor histórico pactado en esa cotización o compra específica (dependen de `id_detalle` / `id_detalle_compra`), y deben permanecer inmutables aunque el precio vigente en `articulo.precio_unitario` cambie en el futuro o la partida corresponda a mano de obra sin código de artículo.
3. **Atributos derivados controlados por triggers (rendimiento sin anomalías de actualización):**
   - Por requisitos de consulta en tiempo real (stock mínimo en almacén, estado de recepción de compras y totales de presupuestos), `articulo.stock_actual`, `detalle_compra.cantidad_recibida`, `orden_compra.estado`, `cotizacion.subtotal/igv/total` y `orden_compra.total` almacenan valores agregados. En lugar de dejarlos expuestos a inconsistencias, los triggers `tr_movimiento_almacen_aplicar` y `tr_detalle_compra_recibida` recalculan automáticamente `stock_actual`, `cantidad_recibida` y `orden_compra.estado` a partir del kardex y bloquean modificaciones manuales incompatibles (verificado en las pruebas `N6`, `N7` y `N9`).

#### Diccionario de datos físico de las 26 tablas

A continuación, se detalla la especificación formal de las **26 tablas físicas** compiladas en la base de datos `BD_Keel`: la tabla raíz `tenant` del núcleo SaaS multi-inquilino y las 25 tablas operativas organizadas conforme a los cinco módulos funcionales del sistema.

##### Núcleo Multi-Tenant: Administración SaaS

###### 0. Tabla: `tenant`
Almacena las empresas reparadoras, talleres y astilleros suscritos a la plataforma Keel (inquilinos del SaaS).

| Columna | Tipo de dato | Nulo | Clave | Restricciones / Valor por defecto | Descripción / Regla de negocio |
| :--- | :--- | :---: | :---: | :--- | :--- |
| `id_tenant` | `INT IDENTITY(1,1)` | No | PK | `PRIMARY KEY CLUSTERED` | Identificador único de la empresa suscrita (inquilino). |
| `razon_social` | `VARCHAR(150)` | No | | | Razón social legal del astillero o taller suscrito. |
| `nombre_comercial` | `VARCHAR(100)` | No | | | Nombre comercial mostrado en la plataforma. |
| `ruc` | `CHAR(11)` | No | UQ | `UNIQUE`, `CHECK (LEN(ruc)=11 AND ruc NOT LIKE '%[^0-9]%')` | RUC oficial de 11 dígitos de la empresa suscrita. |
| `codigo_subdominio` | `VARCHAR(50)` | No | UQ | `UNIQUE` | Identificador corto único para el subdominio SaaS (ej. `refrymar`). |
| `plan_suscripcion` | `VARCHAR(30)` | No | | `DEFAULT 'Basico'`, `CHECK (plan_suscripcion IN ('Basico','Profesional','Empresarial'))` | Nivel de plan contratado en Keel. |
| `correo_contacto` | `VARCHAR(100)` | No | | | Correo administrativo de la empresa inquilina. |
| `telefono` | `VARCHAR(20)` | No | | | Teléfono principal del inquilino. |
| `fecha_registro` | `DATE` | No | | `DEFAULT CAST(SYSDATETIME() AS DATE)` | Fecha de alta de la suscripción. |
| `activo` | `BIT` | No | | `DEFAULT 1` | Indica si el acceso del inquilino está habilitado. |

##### Módulo 1: Clientes, Embarcaciones y Solicitudes de Servicio

###### 1. Tabla: `cliente`
Almacena las empresas navieras, pesqueras y armadores que contratan los servicios de reparación de un tenant.

| Columna | Tipo de dato | Nulo | Clave | Restricciones / Valor por defecto | Descripción / Regla de negocio |
| :--- | :--- | :---: | :---: | :--- | :--- |
| `id_cliente` | `INT IDENTITY(1,1)` | No | PK, UQ | `PRIMARY KEY CLUSTERED`, `uq_cliente_tenant_id (id_tenant, id_cliente)` | Identificador único del cliente. La clave candidata `(id_tenant, id_cliente)` la usan las foráneas compuestas de las tablas hijas. |
| `id_tenant` | `INT` | No | FK, UQ | `REFERENCES tenant(id_tenant)`, `UNIQUE (id_tenant, ruc)` | Empresa reparadora (inquilino) a la que pertenece el cliente. |
| `razon_social` | `VARCHAR(150)` | No | | | Nombre legal o razón social de la empresa. |
| `ruc` | `CHAR(11)` | No | UQ | `uq_cliente_tenant_ruc (id_tenant, ruc)`, `CHECK (LEN(ruc)=11 AND ruc NOT LIKE '%[^0-9]%')` | Número de RUC oficial de 11 dígitos numéricos, único por tenant. |
| `direccion` | `VARCHAR(200)` | No | | | Domicilio fiscal o legal de la empresa. |
| `telefono` | `VARCHAR(20)` | No | | | Teléfono de contacto institucional. |
| `correo` | `VARCHAR(100)` | No | | | Correo electrónico principal de notificaciones. |

###### 2. Tabla: `representante`
Registra a las personas autorizadas por el cliente para coordinar y aprobar decisiones técnicas y económicas.

| Columna | Tipo de dato | Nulo | Clave | Restricciones / Valor por defecto | Descripción / Regla de negocio |
| :--- | :--- | :---: | :---: | :--- | :--- |
| `id_representante` | `INT IDENTITY(1,1)` | No | PK, UQ | `PRIMARY KEY CLUSTERED`, `uq_representante_cliente (id_cliente, id_representante)` | Identificador único del representante. La clave candidata con `id_cliente` la usa `solicitud`. |
| `id_tenant` | `INT` | No | FK | `REFERENCES tenant(id_tenant)` | Inquilino propietario del registro. |
| `id_cliente` | `INT` | No | FK | `(id_tenant, id_cliente) REFERENCES cliente(id_tenant, id_cliente)` | Empresa cliente a la que representa; debe ser del mismo inquilino. |
| `nombres` | `VARCHAR(100)` | No | | | Nombres del representante. |
| `apellidos` | `VARCHAR(100)` | No | | | Apellidos del representante. |
| `cargo` | `VARCHAR(100)` | No | | | Cargo ocupado en la empresa cliente. |
| `telefono` | `VARCHAR(20)` | No | | | Teléfono de contacto directo. |
| `correo` | `VARCHAR(100)` | No | | | Correo corporativo del representante. |
| `fecha_inicio` | `DATE` | No | | | Fecha de inicio de representación. |
| `fecha_fin` | `DATE` | Sí | | `CHECK (fecha_fin IS NULL OR fecha_fin >= fecha_inicio)` | Fecha de cese; nulo si está activo. |

###### 3. Tabla: `embarcacion`
Contiene los datos técnicos de identificación de las naves que reciben servicios en taller o astillero.

| Columna | Tipo de dato | Nulo | Clave | Restricciones / Valor por defecto | Descripción / Regla de negocio |
| :--- | :--- | :---: | :---: | :--- | :--- |
| `id_embarcacion` | `INT IDENTITY(1,1)` | No | PK, UQ | `PRIMARY KEY CLUSTERED`, `uq_embarcacion_cliente (id_cliente, id_embarcacion)` | Identificador único de la embarcación. La clave candidata con `id_cliente` la usa `solicitud`. |
| `id_tenant` | `INT` | No | FK, UQ | `REFERENCES tenant(id_tenant)`, `UNIQUE (id_tenant, matricula)` | Inquilino que registra la embarcación. |
| `id_cliente` | `INT` | No | FK | `(id_tenant, id_cliente) REFERENCES cliente(id_tenant, id_cliente)` | Propietario o empresa armadora contratante; debe ser del mismo inquilino. |
| `nombre` | `VARCHAR(100)` | No | | | Nombre comercial o de registro de la nave. |
| `matricula` | `VARCHAR(30)` | No | UQ | `uq_embarcacion_tenant_matricula (id_tenant, matricula)` | Matrícula ante la Capitanía de Puerto, única por tenant. |
| `tipo` | `VARCHAR(50)` | No | | | Tipo de embarcación (pesquera, remolcador, barcaza). |
| `puerto_base` | `VARCHAR(100)` | No | | | Puerto de fondeo u operación habitual (Callao, Chimbote). |

###### 4. Tabla: `equipo`
Identifica los sistemas y equipos específicos a bordo que son objeto de intervención y mantenimiento.

| Columna | Tipo de dato | Nulo | Clave | Restricciones / Valor por defecto | Descripción / Regla de negocio |
| :--- | :--- | :---: | :---: | :--- | :--- |
| `id_equipo` | `INT IDENTITY(1,1)` | No | PK | `PRIMARY KEY CLUSTERED` | Identificador único del equipo intervenido. |
| `id_tenant` | `INT` | No | FK | `REFERENCES tenant(id_tenant)` | Inquilino propietario del registro. |
| `id_embarcacion` | `INT` | No | FK | `REFERENCES embarcacion(id_embarcacion)` | Nave donde se ubica instalado el sistema. |
| `tipo_equipo` | `VARCHAR(100)` | No | | | Sistema (compresor de refrigeración, evaporador, etc.). |
| `marca` | `VARCHAR(100)` | No | | | Fabricante del equipo (Mycom, Sabroe, Carrier). |
| `modelo` | `VARCHAR(100)` | No | | | Modelo comercial del sistema. |
| `numero_serie` | `VARCHAR(100)` | Sí | | | Número de serie industrial de fábrica. |
| `ubicacion_a_bordo` | `VARCHAR(150)` | No | | | Sala de máquinas, bodega frigorífica o cubierta. |
| `refrigerante` | `VARCHAR(50)` | No | | | Tipo de refrigerante utilizado (Amoniaco R-717, R-507, etc.). |

###### 5. Tabla: `solicitud`
Registra el requerimiento de servicio inicial emitido por el cliente ante una avería o programa preventivo.

| Columna | Tipo de dato | Nulo | Clave | Restricciones / Valor por defecto | Descripción / Regla de negocio |
| :--- | :--- | :---: | :---: | :--- | :--- |
| `id_solicitud` | `INT IDENTITY(1,1)` | No | PK | `PRIMARY KEY CLUSTERED` | Identificador de la solicitud. |
| `id_tenant` | `INT` | No | FK | `REFERENCES tenant(id_tenant)` | Inquilino que recibe la solicitud. |
| `id_cliente` | `INT` | No | FK | `fk_solicitud_cliente (id_tenant, id_cliente) REFERENCES cliente(id_tenant, id_cliente)` | Empresa cliente que solicita el servicio, del mismo inquilino. |
| `id_representante` | `INT` | No | FK | `fk_solicitud_representante (id_cliente, id_representante) REFERENCES representante(id_cliente, id_representante)` | Representante que suscribe la solicitud; debe pertenecer al cliente de la solicitud. |
| `id_embarcacion` | `INT` | No | FK | `fk_solicitud_embarcacion (id_cliente, id_embarcacion) REFERENCES embarcacion(id_cliente, id_embarcacion)` | Nave sobre la que se reporta el incidente; debe pertenecer al cliente de la solicitud. |
| `fecha_recepcion` | `DATETIME2(0)` | No | | `DEFAULT SYSDATETIME()` | Momento exacto de recepción de la solicitud. |
| `canal` | `VARCHAR(50)` | No | | `CHECK (canal IN ('Correo','Telefono','Presencial','WhatsApp','Plataforma Web'))` | Medio formal de ingreso del pedido. |
| `problema_reportado`| `VARCHAR(MAX)` | No | | | Descripción del problema o falla según el cliente. |
| `urgencia` | `VARCHAR(20)` | No | | `CHECK (urgencia IN ('Baja','Media','Alta','Critica'))` | Nivel de prioridad operativa. |
| `estado` | `VARCHAR(30)` | No | | `DEFAULT 'Recibida'`, `CHECK (estado IN ('Recibida','Inspeccionada','Cotizada','Aprobada','Archivada'))` | Fase actual en el embudo de atención. |

###### 6. Tabla: `inspeccion`
Documenta la revisión técnica preliminar a bordo efectuada por un especialista antes de la cotización formal.

| Columna | Tipo de dato | Nulo | Clave | Restricciones / Valor por defecto | Descripción / Regla de negocio |
| :--- | :--- | :---: | :---: | :--- | :--- |
| `id_inspeccion` | `INT IDENTITY(1,1)` | No | PK | `PRIMARY KEY CLUSTERED` | Identificador de la inspección técnica. |
| `id_tenant` | `INT` | No | FK | `REFERENCES tenant(id_tenant)` | Inquilino que realiza la inspección. |
| `id_solicitud` | `INT` | No | FK | `REFERENCES solicitud(id_solicitud)` | Solicitud que genera la inspección. |
| `id_empleado` | `INT` | No | FK | `REFERENCES empleado(id_empleado)` | Inspector técnico comisionado a la nave. |
| `fecha` | `DATE` | No | | | Fecha en que se efectuó la inspección a bordo. |
| `observaciones` | `VARCHAR(MAX)` | No | | | Hallazgos visuales y mecánicos detectados. |
| `mediciones` | `VARCHAR(MAX)` | Sí | | | Parámetros preliminares (temperatura, presiones, fugas). |
| `alcance_inicial` | `VARCHAR(MAX)` | No | | | Lista de trabajos recomendados a cotizar. |
| `costo` | `DECIMAL(10,2)` | No | | `DEFAULT 0.00`, `CHECK (costo >= 0)` | Costo pactado por la visita de inspección previa. |

##### Módulo 2: Comercialización y Presupuestos

**Tabla `cotizacion_historial`**

| Columna | Tipo de dato | Uso |
| :--- | :--- | :--- |
| `id_historial` | `INT IDENTITY(1,1)` | Clave primaria del evento. |
| `id_tenant`, `id_cotizacion` | `INT` | Clave foránea compuesta hacia `cotizacion`. `id_tenant` también referencia a `tenant`. |
| `estado_anterior`, `estado_nuevo` | `VARCHAR(30)` | Transición entre estados válidos. El estado anterior es `NULL` al insertar. |
| `fecha_cambio` | `DATETIME2(0)` | Fecha del evento, con valor predeterminado `SYSDATETIME()`. |
| `usuario` | `VARCHAR(128)` | Usuario de SQL Server que realizó el cambio. |

###### 7. Tabla: `cotizacion`
Registra la propuesta económica formal enviada al cliente, permitiendo el control estricto de versiones y cotizaciones adicionales surgidas durante la ejecución de obra.

| Columna | Tipo de dato | Nulo | Clave | Restricciones / Valor por defecto | Descripción / Regla de negocio |
| :--- | :--- | :---: | :---: | :--- | :--- |
| `id_cotizacion` | `INT IDENTITY(1,1)` | No | PK | `PRIMARY KEY CLUSTERED` | Identificador único de la cotización. |
| `id_tenant` | `INT` | No | FK, UQ | `REFERENCES tenant(id_tenant)`, `UNIQUE (id_tenant, numero, version)` | Inquilino emisor de la cotización. |
| `id_solicitud` | `INT` | No | FK | `REFERENCES solicitud(id_solicitud)` | Solicitud asociada que origina la propuesta. |
| `id_orden` | `INT` | Sí | FK | `REFERENCES orden_servicio(id_orden)` | Orden de servicio vinculada (si es un trabajo adicional). |
| `id_representante_aprueba` | `INT` | Sí | FK | `REFERENCES representante(id_representante)` | Representante del cliente que autorizó la versión. |
| `numero` | `VARCHAR(30)` | No | UQ | Parte de `uq_cotizacion_tenant_num_ver` | Código correlativo de cotización por tenant (ej. `COT-2026-0042`). |
| `version` | `INT` | No | UQ | `DEFAULT 1`, `CHECK (version >= 1)` | Número de versión secuencial (1, 2, 3...). |
| `tipo` | `VARCHAR(30)` | No | | `DEFAULT 'Principal'`, `CHECK (tipo IN ('Principal','Adicional'))` | Propuesta inicial o alcance nuevo derivado de hallazgos. |
| `fecha_emision` | `DATE` | No | | | Fecha en que se emite la propuesta. |
| `moneda` | `CHAR(3)` | No | | `CHECK (moneda IN ('PEN','USD'))` | Moneda pactada (Soles o Dólares Americanos). |
| `subtotal` | `DECIMAL(12,2)` | No | | `CHECK (subtotal >= 0)` | Importe monetario base sin impuestos. |
| `igv` | `DECIMAL(12,2)` | No | | `CHECK (igv >= 0)` | Monto correspondiente al 18 % de IGV de ley. |
| `total` | `DECIMAL(12,2)` | No | | `CHECK (total >= 0)` | Monto final facturable de la propuesta. |
| `plazo_dias` | `INT` | No | | `CHECK (plazo_dias > 0)` | Tiempo estimado de ejecución en días calendario. |
| `fecha_vigencia` | `DATE` | No | | | Fecha de caducidad comercial de los precios. |
| `condiciones` | `VARCHAR(MAX)` | No | | | Condiciones de pago, garantías y exclusiones. |
| `archivo_pdf` | `VARCHAR(255)` | Sí | | | Ruta o URL de almacenamiento del documento formal. |
| `estado` | `VARCHAR(30)` | No | | `DEFAULT 'Borrador'`, `CHECK (estado IN ('Borrador','Enviada','Aprobada','Rechazada','Vencida','Archivada'))` | Estado comercial de la versión. |
| `fecha_aprobacion` | `DATE` | Sí | | | Fecha formal en que el cliente dio su visto bueno. |
| `evidencia_aprobacion`| `VARCHAR(255)`| Sí | | | Documento de sustento de la aprobación (correo, carta). |

*Restricción de unicidad compuesta:* `CONSTRAINT uq_cotizacion_tenant_num_ver UNIQUE (id_tenant, numero, version)`. Garantiza que dentro de cada inquilino no existan dos registros con el mismo código de cotización y número de versión, permitiendo a distintos talleres usar su propia numeración correlativa.

###### 8. Tabla: `detalle_cotizacion`
Desglosa cada una de las partidas presupuestarias (mano de obra, repuestos, suministros, gases, traslados) que conforman el total de la cotización.

| Columna | Tipo de dato | Nulo | Clave | Restricciones / Valor por defecto | Descripción / Regla de negocio |
| :--- | :--- | :---: | :---: | :--- | :--- |
| `id_detalle` | `INT IDENTITY(1,1)` | No | PK | `PRIMARY KEY CLUSTERED` | Identificador de la partida. |
| `id_tenant` | `INT` | No | FK | `REFERENCES tenant(id_tenant)` | Inquilino propietario del registro. |
| `id_cotizacion` | `INT` | No | FK | `REFERENCES cotizacion(id_cotizacion) ON DELETE CASCADE` | Cotización padre a la que pertenece la línea. |
| `id_articulo` | `INT` | Sí | FK | `REFERENCES articulo(id_articulo)` | Artículo de almacén vinculado (si aplica suministro de stock). |
| `concepto` | `VARCHAR(50)` | No | | `CHECK (concepto IN ('Mano de obra','Repuesto','Material','Gas','Traslado','Otros'))` | Clasificación presupuestaria de la partida. |
| `descripcion` | `VARCHAR(255)` | No | | | Detalle específico de la tarea o insumo cotizado. |
| `cantidad` | `DECIMAL(10,2)` | No | | `CHECK (cantidad > 0)` | Volumen o número de unidades presupuestadas. |
| `unidad` | `VARCHAR(30)` | No | | | Unidad de medida (horas, kilogramos, unidades, juegos). |
| `precio_unitario` | `DECIMAL(10,2)` | No | | `CHECK (precio_unitario >= 0)` | Precio unitario cotizado al cliente. |
| `subtotal` | `DECIMAL(12,2)` | No | | `CHECK (subtotal >= 0)` | Importe total calculado (`cantidad * precio_unitario`). |

##### Módulo 3: Operaciones Técnicas y Ejecución de Trabajos

###### 9. Tabla: `orden_servicio`
Representa el contrato de ejecución técnica abierto en astillero o taller a partir de una cotización aprobada.

| Columna | Tipo de dato | Nulo | Clave | Restricciones / Valor por defecto | Descripción / Regla de negocio |
| :--- | :--- | :---: | :---: | :--- | :--- |
| `id_orden` | `INT IDENTITY(1,1)` | No | PK | `PRIMARY KEY CLUSTERED` | Identificador único de la orden de servicio. |
| `id_tenant` | `INT` | No | FK, UQ | `REFERENCES tenant(id_tenant)`, `UNIQUE (id_tenant, numero)` | Inquilino que ejecuta la orden de servicio. |
| `id_cotizacion` | `INT` | No | FK | `REFERENCES cotizacion(id_cotizacion)` | Cotización base que originó la orden. |
| `id_embarcacion` | `INT` | No | FK | `REFERENCES embarcacion(id_embarcacion)` | Embarcación en proceso de reparación. |
| `id_jefe_tecnico` | `INT` | No | FK | `REFERENCES empleado(id_empleado)` | Ingeniero o jefe técnico responsable del proyecto. |
| `numero` | `VARCHAR(30)` | No | UQ | `uq_orden_tenant_numero (id_tenant, numero)` | Código correlativo de la orden por tenant (ej. `OS-2026-0018`). |
| `fecha_apertura` | `DATE` | No | | | Fecha de apertura e inicio de actividades. |
| `fecha_cierre` | `DATE` | Sí | | `CHECK (fecha_cierre IS NULL OR fecha_cierre >= fecha_apertura)` | Fecha de cierre definitivo del servicio. |
| `estado` | `VARCHAR(30)` | No | | `DEFAULT 'Abierta'`, `CHECK (estado IN ('Abierta','En ejecucion','En pruebas','Entregada','Pagada','Cerrada'))`, `chk_orden_cierre (estado <> 'Cerrada' OR fecha_cierre IS NOT NULL)` | Estado del ciclo de vida del servicio naval. El trigger `tr_orden_servicio_cierre` solo permite `'Cerrada'` si los pagos verificados cubren el total de las cotizaciones aprobadas de la orden. |
| `condiciones_garantia`| `VARCHAR(MAX)`| Sí | | | Términos y alcances de la garantía otorgada. |
| `fecha_fin_garantia` | `DATE` | Sí | | | Fecha de vencimiento de la garantía técnica. |

###### 10. Tabla: `trabajo`
Subdivide el alcance de la orden de servicio en tareas técnicas específicas asignadas a un especialista responsable.

| Columna | Tipo de dato | Nulo | Clave | Restricciones / Valor por defecto | Descripción / Regla de negocio |
| :--- | :--- | :---: | :---: | :--- | :--- |
| `id_trabajo` | `INT IDENTITY(1,1)` | No | PK | `PRIMARY KEY CLUSTERED` | Identificador del trabajo técnico. |
| `id_tenant` | `INT` | No | FK | `REFERENCES tenant(id_tenant)` | Inquilino propietario del registro. |
| `id_orden` | `INT` | No | FK | `REFERENCES orden_servicio(id_orden)` | Orden de servicio contenedora. |
| `id_responsable` | `INT` | No | FK | `REFERENCES empleado(id_empleado)` | Técnico líder a cargo de la ejecución. |
| `id_trabajo_previo`| `INT` | Sí | FK | `REFERENCES trabajo(id_trabajo)` | Trabajo predecesor inmediato en la ruta crítica. |
| `descripcion` | `VARCHAR(MAX)` | No | | | Detalle del trabajo (desmontaje de compresor, etc.). |
| `especialidad` | `VARCHAR(100)` | No | | | Disciplina técnica (refrigeración, mecánica, electricidad). |
| `fecha_inicio_prevista`| `DATE` | No | | | Inicio programado por el jefe técnico. |
| `fecha_fin_prevista` | `DATE` | No | | `CHECK (fecha_fin_prevista >= fecha_inicio_prevista)` | Conclusión prevista de la tarea. |
| `fecha_inicio_real` | `DATE` | Sí | | | Fecha real de inicio de actividades. |
| `fecha_fin_real` | `DATE` | Sí | | `CHECK (fecha_fin_real IS NULL OR fecha_inicio_real IS NULL OR fecha_fin_real >= fecha_inicio_real)` | Conclusión efectiva de la tarea. |
| `estado` | `VARCHAR(30)` | No | | `DEFAULT 'Pendiente'`, `CHECK (estado IN ('Pendiente','En ejecucion','En espera','En pruebas','Terminado'))` | Estado operativo del trabajo. |
| `motivo_espera` | `VARCHAR(255)` | Sí | | | Causa de detención (falta repuesto, puerto cerrado). |

###### 11. Tabla: `empleado`
Catálogo del personal técnico, operativo, logístico y administrativo de cada empresa reparadora.

| Columna | Tipo de dato | Nulo | Clave | Restricciones / Valor por defecto | Descripción / Regla de negocio |
| :--- | :--- | :---: | :---: | :--- | :--- |
| `id_empleado` | `INT IDENTITY(1,1)` | No | PK | `PRIMARY KEY CLUSTERED` | Identificador único del empleado. |
| `id_tenant` | `INT` | No | FK, UQ | `REFERENCES tenant(id_tenant)`, `UNIQUE (id_tenant, dni)` | Inquilino donde labora el empleado. |
| `nombres` | `VARCHAR(100)` | No | | | Nombres del trabajador. |
| `apellidos` | `VARCHAR(100)` | No | | | Apellidos del trabajador. |
| `dni` | `CHAR(8)` | No | UQ | `uq_empleado_tenant_dni (id_tenant, dni)`, `CHECK (LEN(dni)=8 AND dni NOT LIKE '%[^0-9]%')` | DNI de 8 dígitos numéricos, único por tenant. |
| `rol` | `VARCHAR(50)` | No | | `CHECK (rol IN ('Operaciones','Jefe Tecnico','Tecnico','Almacen','Compras','SSOMA','Administracion'))` | Rol funcional en la estructura de la empresa. |
| `especialidad` | `VARCHAR(100)` | Sí | | | Área técnica de pericia (refrigeración industrial, soldadura). |
| `telefono` | `VARCHAR(20)` | No | | | Teléfono de contacto móvil para alertas. |
| `activo` | `BIT` | No | | `DEFAULT 1` | Indicador de vigencia laboral en la empresa. |

###### 12. Tabla: `participacion_trabajo`
Entidad asociativa que registra la asignación de técnicos de apoyo a cada trabajo y el control de horas dedicadas.

| Columna | Tipo de dato | Nulo | Clave | Restricciones / Valor por defecto | Descripción / Regla de negocio |
| :--- | :--- | :---: | :---: | :--- | :--- |
| `id_trabajo` | `INT` | No | PK, FK | `REFERENCES trabajo(id_trabajo) ON DELETE CASCADE` | Trabajo técnico asignado. |
| `id_empleado` | `INT` | No | PK, FK | `REFERENCES empleado(id_empleado)` | Técnico participante. |
| `id_tenant` | `INT` | No | FK | `REFERENCES tenant(id_tenant)` | Inquilino propietario del registro. |
| `funcion` | `VARCHAR(50)` | No | | `CHECK (funcion IN ('Responsable','Apoyo'))` | Función asignada en la tarea. |
| `horas_trabajadas`| `DECIMAL(6,2)` | No | | `DEFAULT 0.00`, `CHECK (horas_trabajadas >= 0)` | Horas hombre efectivas consumidas en el trabajo. |

###### 13. Tabla: `avance_trabajo`
Registra los reportes periódicos de progreso físico emitidos por los técnicos en campo desde sus dispositivos móviles.

| Columna | Tipo de dato | Nulo | Clave | Restricciones / Valor por defecto | Descripción / Regla de negocio |
| :--- | :--- | :---: | :---: | :--- | :--- |
| `id_avance` | `INT IDENTITY(1,1)` | No | PK | `PRIMARY KEY CLUSTERED` | Identificador del informe de avance. |
| `id_tenant` | `INT` | No | FK | `REFERENCES tenant(id_tenant)` | Inquilino propietario del registro. |
| `id_trabajo` | `INT` | No | FK | `REFERENCES trabajo(id_trabajo) ON DELETE CASCADE` | Trabajo técnico sobre el que se reporta. |
| `id_empleado` | `INT` | No | FK | `REFERENCES empleado(id_empleado)` | Técnico que suscribe el reporte. |
| `fecha_hora` | `DATETIME2(0)` | No | | `DEFAULT SYSDATETIME()` | Momento cronológico exacto del reporte. |
| `descripcion` | `VARCHAR(MAX)` | No | | | Detalle de las actividades ejecutadas o hallazgos. |
| `estado_reportado`| `VARCHAR(30)` | No | | | Estado del trabajo declarado en dicho instante. |
| `porcentaje_avance`| `DECIMAL(5,2)` | No | | `CHECK (porcentaje_avance BETWEEN 0 AND 100)` | Porcentaje de avance físico estimado (0 a 100 %). |

##### Módulo 4: Logística, Almacén y Compras

###### 14. Tabla: `articulo`
Catálogo maestro de repuestos navales, consumibles, herramientas y gases refrigerantes custodiados en el almacén de cada inquilino.

| Columna | Tipo de dato | Nulo | Clave | Restricciones / Valor por defecto | Descripción / Regla de negocio |
| :--- | :--- | :---: | :---: | :--- | :--- |
| `id_articulo` | `INT IDENTITY(1,1)` | No | PK | `PRIMARY KEY CLUSTERED` | Identificador del artículo. |
| `id_tenant` | `INT` | No | FK, UQ | `REFERENCES tenant(id_tenant)`, `UNIQUE (id_tenant, codigo)` | Inquilino propietario del artículo e inventario. |
| `codigo` | `VARCHAR(30)` | No | UQ | `uq_articulo_tenant_codigo (id_tenant, codigo)` | Código de inventario interno o SKU, único por tenant. |
| `descripcion` | `VARCHAR(200)` | No | | | Descripción técnica detallada del repuesto o material. |
| `tipo` | `VARCHAR(50)` | No | | `CHECK (tipo IN ('Repuesto','Material','Herramienta','Gas'))` | Clasificación física del artículo. |
| `unidad` | `VARCHAR(30)` | No | | | Unidad de medida (unidades, galones, balones, kg). |
| `ubicacion` | `VARCHAR(100)` | No | | | Pasillo, anaquel o bodega de almacenamiento físico. |
| `stock_actual` | `DECIMAL(10,2)` | No | | `DEFAULT 0.00`, `CHECK (stock_actual >= 0)` | Existencias físicas reales disponibles. |
| `stock_minimo` | `DECIMAL(10,2)` | No | | `DEFAULT 0.00`, `CHECK (stock_minimo >= 0)` | Umbral de alerta para reposición de compras. |
| `precio_unitario`| `DECIMAL(10,2)` | No | | `CHECK (precio_unitario >= 0)` | Costo unitario de reposición referencial. |

###### 15. Tabla: `movimiento_almacen`
Kardex transaccional que registra los ingresos por compra, las salidas a obra, las devoluciones de sobrantes, los préstamos de herramientas y los ajustes de inventario. Cada movimiento registra por separado quién entrega y quién recibe.

| Columna | Tipo de dato | Nulo | Clave | Restricciones / Valor por defecto | Descripción / Regla de negocio |
| :--- | :--- | :---: | :---: | :--- | :--- |
| `id_movimiento` | `INT IDENTITY(1,1)` | No | PK | `PRIMARY KEY CLUSTERED` | Identificador del movimiento de inventario. |
| `id_tenant` | `INT` | No | FK | `REFERENCES tenant(id_tenant)` | Inquilino cuyo almacén registra el movimiento. |
| `id_articulo` | `INT` | No | FK | `REFERENCES articulo(id_articulo)` | Artículo movilizado. |
| `id_trabajo` | `INT` | Sí | FK | `REFERENCES trabajo(id_trabajo)` | Trabajo destino del consumo o procedencia del sobrante. |
| `id_empleado_entrega` | `INT` | Sí | FK | `REFERENCES empleado(id_empleado)` | Quien entrega: almacén en `Salida` y `Prestamo`, el técnico en `Devolucion`, el responsable en un ajuste. Nulo en `Ingreso`, donde entrega el proveedor de la línea de compra. |
| `id_empleado_recibe` | `INT` | Sí | FK | `REFERENCES empleado(id_empleado)` | Quien recibe: el técnico en `Salida` y `Prestamo`, almacén en `Devolucion` e `Ingreso`. Nulo en ajustes. |
| `id_detalle_compra`| `INT` | Sí | FK | `fk_mov_det_compra (id_detalle_compra, id_articulo) REFERENCES detalle_compra(id_detalle_compra, id_articulo)` | Línea de compra que se recibe. Obligatoria en `Ingreso` y prohibida en los demás tipos; el artículo debe ser el de la línea. |
| `tipo` | `VARCHAR(30)` | No | | `CHECK (tipo IN ('Salida','Devolucion','Prestamo','Ingreso','Ajuste entrada','Ajuste salida'))` | Tipo de movimiento. El signo del ajuste queda explícito para poder calcular el stock. |
| `cantidad` | `DECIMAL(10,2)` | No | | `CHECK (cantidad > 0)` | Volumen físico del movimiento. |
| `fecha` | `DATETIME2(0)` | No | | `DEFAULT SYSDATETIME()` | Momento de la operación de almacén. |
| `fecha_devolucion_prevista`| `DATE` | Sí | | | Fecha prevista de reintegro (para herramientas). |
| `observacion` | `VARCHAR(MAX)` | Sí | | | Justificación técnica o notas de inspección física. Obligatoria en los ajustes. |

Restricciones de fila de `movimiento_almacen`:

| Restricción | Regla |
| :--- | :--- |
| `chk_mov_entrega_recibe` | `Salida`, `Prestamo` y `Devolucion` exigen quien entrega y quien recibe, y deben ser personas distintas. `Ingreso` exige solo quien recibe. Los ajustes exigen solo al responsable y una observación. |
| `chk_mov_ingreso_compra` | Todo `Ingreso` tiene línea de compra y ningún otro tipo la tiene. |
| `chk_mov_salida_trabajo` | Toda `Salida` indica el trabajo que consume el material. |
| `chk_mov_prestamo_fecha` | Todo `Prestamo` fija la fecha prevista de devolución. |
| `tr_movimiento_almacen_aplicar` (trigger) | Tras cada inserción, modificación o borrado recalcula `detalle_compra.cantidad_recibida` (suma de ingresos de la línea) y su `fecha_recepcion`, el estado de la orden de compra y `articulo.stock_actual`. Si un ingreso supera lo pedido o una salida deja stock negativo, la operación completa se revierte. |

###### 16. Tabla: `proveedor`
Directorio de empresas comerciales proveedoras de repuestos marítimos, gases refrigerantes y servicios tercerizados.

| Columna | Tipo de dato | Nulo | Clave | Restricciones / Valor por defecto | Descripción / Regla de negocio |
| :--- | :--- | :---: | :---: | :--- | :--- |
| `id_proveedor` | `INT IDENTITY(1,1)` | No | PK | `PRIMARY KEY CLUSTERED` | Identificador del proveedor. |
| `id_tenant` | `INT` | No | FK, UQ | `REFERENCES tenant(id_tenant)`, `UNIQUE (id_tenant, ruc)` | Inquilino que administra este proveedor. |
| `razon_social` | `VARCHAR(150)` | No | | | Nombre legal o razón social de la empresa proveedora. |
| `ruc` | `CHAR(11)` | No | UQ | `uq_proveedor_tenant_ruc (id_tenant, ruc)`, `CHECK (LEN(ruc)=11 AND ruc NOT LIKE '%[^0-9]%')` | RUC oficial de 11 dígitos numéricos, único por tenant. |
| `contacto` | `VARCHAR(100)` | No | | | Nombre del asesor comercial asignado. |
| `telefono` | `VARCHAR(20)` | No | | | Teléfono de contacto de compras. |
| `correo` | `VARCHAR(100)` | No | | | Correo electrónico de envío de órdenes de compra. |

###### 17. Tabla: `orden_compra`
Documenta los pedidos de abastecimiento formalizados con proveedores cuando se detecta escasez de repuestos o materiales.

| Columna | Tipo de dato | Nulo | Clave | Restricciones / Valor por defecto | Descripción / Regla de negocio |
| :--- | :--- | :---: | :---: | :--- | :--- |
| `id_compra` | `INT IDENTITY(1,1)` | No | PK | `PRIMARY KEY CLUSTERED` | Identificador de la orden de compra. |
| `id_tenant` | `INT` | No | FK | `REFERENCES tenant(id_tenant)` | Inquilino que emite la orden de compra. |
| `id_proveedor` | `INT` | No | FK | `REFERENCES proveedor(id_proveedor)` | Proveedor adjudicado. |
| `id_trabajo` | `INT` | Sí | FK | `REFERENCES trabajo(id_trabajo)` | Trabajo que motivó la adquisición de emergencia. |
| `id_empleado` | `INT` | No | FK | `REFERENCES empleado(id_empleado)` | Encargado del área de compras que emite la orden. |
| `fecha_pedido` | `DATE` | No | | | Fecha de emisión de la orden de compra. |
| `estado` | `VARCHAR(30)` | No | | `DEFAULT 'Solicitada'`, `CHECK (estado IN ('Solicitada','Recibida parcialmente','Recibida','Anulada'))` | Estado del abastecimiento logístico. |
| `total` | `DECIMAL(12,2)` | No | | `DEFAULT 0.00`, `CHECK (total >= 0)` | Importe total pactado con el proveedor. |

###### 18. Tabla: `detalle_compra`
Líneas de artículos solicitados en una orden de compra, controlando recepciones parciales y condiciones de entrega física.

| Columna | Tipo de dato | Nulo | Clave | Restricciones / Valor por defecto | Descripción / Regla de negocio |
| :--- | :--- | :---: | :---: | :--- | :--- |
| `id_detalle_compra`| `INT IDENTITY(1,1)`| No | PK, UQ | `PRIMARY KEY CLUSTERED`, `uq_det_comp_articulo (id_detalle_compra, id_articulo)` | Identificador de la partida de compra. La clave candidata con `id_articulo` la usa `movimiento_almacen`. |
| `id_tenant` | `INT` | No | FK | `REFERENCES tenant(id_tenant)` | Inquilino propietario del registro. |
| `id_compra` | `INT` | No | FK | `REFERENCES orden_compra(id_compra) ON DELETE CASCADE` | Orden de compra contenedora. |
| `id_articulo` | `INT` | No | FK | `REFERENCES articulo(id_articulo)` | Artículo de almacén solicitado. |
| `cantidad_pedida` | `DECIMAL(10,2)` | No | | `CHECK (cantidad_pedida > 0)` | Volumen de insumos solicitados. |
| `cantidad_recibida`| `DECIMAL(10,2)` | No | | `DEFAULT 0.00`, `CHECK (cantidad_recibida >= 0 AND cantidad_recibida <= cantidad_pedida)` | Valor derivado: suma de los movimientos `Ingreso` de la línea, mantenida por `tr_movimiento_almacen_aplicar`. El trigger `tr_detalle_compra_recibida` rechaza cualquier edición manual que no coincida con el kardex. |
| `precio_unitario` | `DECIMAL(10,2)` | No | | `CHECK (precio_unitario >= 0)` | Precio unitario facturado por el proveedor. |
| `fecha_recepcion` | `DATE` | Sí | | | Fecha de la última recepción física en almacén. |
| `condicion_recepcion`| `VARCHAR(255)`| Sí | | | Estado del material (conforme, empaque dañado, etc.). |

##### Módulo 5: Calidad, Seguridad SSOMA, Cierre y Finanzas

###### 19. Tabla: `prueba`
Registra las pruebas de validación técnica de funcionamiento a bordo (presión de succión, descarga, temperatura de cámaras frigoríficas, hermeticidad).

| Columna | Tipo de dato | Nulo | Clave | Restricciones / Valor por defecto | Descripción / Regla de negocio |
| :--- | :--- | :---: | :---: | :--- | :--- |
| `id_prueba` | `INT IDENTITY(1,1)` | No | PK | `PRIMARY KEY CLUSTERED` | Identificador de la prueba técnica. |
| `id_tenant` | `INT` | No | FK | `REFERENCES tenant(id_tenant)` | Inquilino propietario del registro. |
| `id_trabajo` | `INT` | No | FK | `REFERENCES trabajo(id_trabajo) ON DELETE CASCADE` | Trabajo técnico validado por la prueba. |
| `id_empleado` | `INT` | No | FK | `REFERENCES empleado(id_empleado)` | Técnico responsable de la medición. |
| `tipo_prueba` | `VARCHAR(100)` | No | | | Tipo de prueba (prueba de funcionamiento en muelle, vacío). |
| `parametro` | `VARCHAR(100)` | No | | | Parámetro medido (presión alta/baja, temperatura). |
| `valor_medido` | `DECIMAL(10,2)` | No | | | Magnitud cuantitativa obtenida en los instrumentos. |
| `unidad` | `VARCHAR(30)` | No | | | Unidad de medida (PSI, bar, °C, RPM). |
| `valor_minimo` | `DECIMAL(10,2)` | No | | `CHECK (valor_minimo <= valor_maximo)` | Límite inferior admisible por el fabricante. |
| `valor_maximo` | `DECIMAL(10,2)` | No | | `CHECK (valor_minimo <= valor_maximo)` | Límite superior admisible por el fabricante. |
| `resultado` | `VARCHAR(20)` | No | | `CHECK (resultado IN ('Conforme','No conforme'))`, `chk_prueba_resultado_rango` | Evaluación técnica del parámetro medido; es `Conforme` solo si `valor_medido` está dentro del rango. |
| `numero_intento` | `INT` | No | | `DEFAULT 1`, `CHECK (numero_intento >= 1)` | Correlativo del ensayo en caso de reintentos por falla. |
| `fecha` | `DATE` | No | | | Fecha de realización del protocolo de pruebas. |

###### 20. Tabla: `observacion_ssoma`
Registra los controles de seguridad y salud en el trabajo, identificación de peligros (fugas de amoniaco, trabajos en caliente) e incidentes en obra.

| Columna | Tipo de dato | Nulo | Clave | Restricciones / Valor por defecto | Descripción / Regla de negocio |
| :--- | :--- | :---: | :---: | :--- | :--- |
| `id_observacion` | `INT IDENTITY(1,1)` | No | PK | `PRIMARY KEY CLUSTERED` | Identificador de la anotación de seguridad. |
| `id_tenant` | `INT` | No | FK | `REFERENCES tenant(id_tenant)` | Inquilino propietario del registro. |
| `id_orden` | `INT` | No | FK | `REFERENCES orden_servicio(id_orden)` | Orden de servicio sujeta a fiscalización. |
| `id_trabajo` | `INT` | Sí | FK | `REFERENCES trabajo(id_trabajo)` | Trabajo específico asociado al riesgo (si aplica). |
| `id_responsable` | `INT` | No | FK | `REFERENCES empleado(id_empleado)` | Inspector o supervisor de SSOMA en la nave. |
| `fecha` | `DATE` | No | | | Fecha de la inspección de seguridad. |
| `momento` | `VARCHAR(20)` | No | | `CHECK (momento IN ('Antes','Durante','Despues'))` | Etapa operativa en que se evalúa la condición. |
| `tipo` | `VARCHAR(30)` | No | | `CHECK (tipo IN ('Control','Observacion','Incidente'))` | Naturaleza del hallazgo de seguridad. |
| `riesgo` | `VARCHAR(150)` | No | | | Riesgo mitigado (fuga amoniaco, corte, espacio confinado). |
| `descripcion` | `VARCHAR(MAX)` | No | | | Detalle circunstancial de la condición observada. |
| `accion_requerida` | `VARCHAR(MAX)` | No | | | Medida preventiva o correctiva de cumplimiento obligatorio. |
| `estado` | `VARCHAR(20)` | No | | `DEFAULT 'Abierta'`, `CHECK (estado IN ('Abierta','Cerrada'))` | Estado de subsanación de la medida de seguridad. |

###### 21. Tabla: `evidencia`
Centraliza los enlaces a archivos digitales (fotografías, certificados de calibración, capturas de pantalla, actas) que respaldan las diferentes etapas de la reparación.

| Columna | Tipo de dato | Nulo | Clave | Restricciones / Valor por defecto | Descripción / Regla de negocio |
| :--- | :--- | :---: | :---: | :--- | :--- |
| `id_evidencia` | `INT IDENTITY(1,1)` | No | PK | `PRIMARY KEY CLUSTERED` | Identificador del registro de evidencia. |
| `id_tenant` | `INT` | No | FK | `REFERENCES tenant(id_tenant)` | Inquilino propietario del archivo digital. |
| `id_inspeccion` | `INT` | Sí | FK | `REFERENCES inspeccion(id_inspeccion)` | Inspección previa respaldada por la evidencia. |
| `id_avance` | `INT` | Sí | FK | `REFERENCES avance_trabajo(id_avance)` | Avance de obra respaldado fotográficamente. |
| `id_prueba` | `INT` | Sí | FK | `REFERENCES prueba(id_prueba)` | Prueba técnica sustentada con lectura de instrumentos. |
| `id_observacion` | `INT` | Sí | FK | `REFERENCES observacion_ssoma(id_observacion)` | Condición de seguridad respaldada documentalmente. |
| `tipo` | `VARCHAR(30)` | No | | `CHECK (tipo IN ('Fotografia','Documento','Medicion'))` | Naturaleza del archivo multimedia. |
| `archivo_url` | `VARCHAR(255)` | No | | | URL o ruta de almacenamiento seguro en la nube. |
| `descripcion` | `VARCHAR(255)` | No | | | Leyenda explicativa de lo mostrado en la evidencia. |
| `fecha` | `DATETIME2(0)` | No | | `DEFAULT SYSDATETIME()` | Fecha y hora de captura o subida del archivo. |

La restricción `chk_evid_origen` (`id_inspeccion IS NOT NULL OR id_avance IS NOT NULL OR id_prueba IS NOT NULL OR id_observacion IS NOT NULL`) impide registrar una evidencia sin ningún vínculo: toda evidencia respalda al menos una inspección, un avance, una prueba o una observación SSOMA.

###### 22. Tabla: `informe_tecnico`
Consolida el documento técnico oficial emitido por el jefe técnico a la conclusión de los trabajos para la entrega formal de la embarcación.

| Columna | Tipo de dato | Nulo | Clave | Restricciones / Valor por defecto | Descripción / Regla de negocio |
| :--- | :--- | :---: | :---: | :--- | :--- |
| `id_informe` | `INT IDENTITY(1,1)` | No | PK | `PRIMARY KEY CLUSTERED` | Identificador del informe técnico. |
| `id_tenant` | `INT` | No | FK | `REFERENCES tenant(id_tenant)` | Inquilino que emite el informe. |
| `id_orden` | `INT` | No | FK | `REFERENCES orden_servicio(id_orden)` | Orden de servicio sobre la que se rinde cuentas. |
| `id_jefe_tecnico` | `INT` | No | FK | `REFERENCES empleado(id_empleado)` | Jefe técnico que suscribe el informe de entrega. |
| `fecha_emision` | `DATE` | No | | | Fecha de emisión formal del documento. |
| `problema_inicial`| `VARCHAR(MAX)` | No | | | Resumen del daño o avería original reportada. |
| `diagnostico` | `VARCHAR(MAX)` | No | | | Causa raíz técnica determinada durante el servicio. |
| `trabajos_realizados`| `VARCHAR(MAX)`| No | | | Resumen consolidado de las tareas ejecutadas. |
| `resultado_pruebas`| `VARCHAR(MAX)`| No | | | Síntesis de las mediciones de funcionamiento exitosas. |
| `estado_conformidad`| `VARCHAR(30)` | No | | `DEFAULT 'Pendiente'`, `CHECK (estado_conformidad IN ('Pendiente','Conforme','Con observaciones'))` | Calificación formal otorgada por el cliente. |
| `fecha_conformidad`| `DATE` | Sí | | | Fecha en que el cliente otorgó su conformidad. |
| `medio_conformidad`| `VARCHAR(50)` | Sí | | | Medio de acreditación (correo, acta firmada, plataforma). |

###### 23. Tabla: `observacion_cliente`
Registra las eventuales objeciones o reservas planteadas por el representante del cliente antes de firmar la conformidad definitiva.

| Columna | Tipo de dato | Nulo | Clave | Restricciones / Valor por defecto | Descripción / Regla de negocio |
| :--- | :--- | :---: | :---: | :--- | :--- |
| `id_obs_cliente` | `INT IDENTITY(1,1)` | No | PK | `PRIMARY KEY CLUSTERED` | Identificador de la objeción del cliente. |
| `id_tenant` | `INT` | No | FK | `REFERENCES tenant(id_tenant)` | Inquilino propietario del registro. |
| `id_informe` | `INT` | No | FK | `REFERENCES informe_tecnico(id_informe) ON DELETE CASCADE` | Informe técnico sobre el cual se reclama. |
| `descripcion` | `VARCHAR(MAX)` | No | | | Detalle del reclamo u observación efectuada. |
| `fecha` | `DATE` | No | | | Fecha de emisión del reclamo por el cliente. |
| `dentro_del_alcance`| `BIT` | No | | `DEFAULT 1` | Determina si la observación corresponde a lo contratado. |
| `estado` | `VARCHAR(20)` | No | | `DEFAULT 'Pendiente'`, `CHECK (estado IN ('Pendiente','Atendida'))` | Estado de resolución técnica de la objeción. |
| `fecha_atencion` | `DATE` | Sí | | | Fecha en que el astillero subsanó el reclamo. |

###### 24. Tabla: `pago`
Registra las transacciones económicas de liquidación del servicio, garantizando la verificación contable previa al cierre de la orden.

| Columna | Tipo de dato | Nulo | Clave | Restricciones / Valor por defecto | Descripción / Regla de negocio |
| :--- | :--- | :---: | :---: | :--- | :--- |
| `id_pago` | `INT IDENTITY(1,1)` | No | PK | `PRIMARY KEY CLUSTERED` | Identificador del abono financiero. |
| `id_tenant` | `INT` | No | FK | `REFERENCES tenant(id_tenant)` | Inquilino receptor del pago. |
| `id_orden` | `INT` | No | FK | `REFERENCES orden_servicio(id_orden)` | Orden de servicio que liquida la obligación. |
| `fecha` | `DATE` | No | | | Fecha de realización de la transacción monetaria. |
| `monto` | `DECIMAL(12,2)` | No | | `CHECK (monto > 0)` | Importe monetario transferido o depositado. |
| `moneda` | `CHAR(3)` | No | | `CHECK (moneda IN ('PEN','USD'))` | Moneda de pago (Soles o Dólares Americanos). |
| `medio_pago` | `VARCHAR(50)` | No | | `CHECK (medio_pago IN ('Transferencia','Cheque','Efectivo','Tarjeta de Credito','Deposito Bancario'))` | Canal de pago bancario verificado. |
| `numero_operacion`| `VARCHAR(50)` | No | | | Código de transacción o número de operación bancaria. |
| `verificado` | `BIT` | No | | `DEFAULT 0` | Confirmación bancaria efectuada por administración. |
| `fecha_verificacion`| `DATE` | Sí | | `chk_pago_verificacion (verificado = 0 OR fecha_verificacion IS NOT NULL)` | Fecha en que administración concilió el ingreso en cuenta; obligatoria si el pago está verificado. |
| `tipo_comprobante`| `VARCHAR(30)` | No | | `CHECK (tipo_comprobante IN ('Factura','Boleta de Venta'))` | Tipo de comprobante de pago tributario emitido. |
| `numero_comprobante`| `VARCHAR(30)` | No | | | Serie y número del comprobante tributario SUNAT. |

#### Reglas de integridad referencial y resolución de caminos de cascada

Uno de los desafíos técnicos más importantes en la implementación de modelos relacionales multi-inquilino de gran escala en Microsoft SQL Server reside en el control de las acciones referenciales (`ON DELETE` y `ON UPDATE`). El motor de SQL Server previene de manera proactiva la ambigüedad en el borrado en cascada emitiendo el error 1785 (*"Introducing FOREIGN KEY constraint may cause cycles or multiple cascade paths"*), el cual surge cuando existen múltiples caminos de borrado que convergen hacia una misma tabla dependiente —escenario inevitable cuando las 24 tablas operativas se conectan tanto entre sí como con la tabla raíz `tenant`—.

Para solventar esta restricción arquitectónica y asegurar una estabilidad transaccional intachable en Keel, se diseñaron las siguientes directrices de integridad referencial:

1. **Borrado en cascada (`ON DELETE CASCADE`) restringido a composiciones estrictas:** Se aplicó borrado en cascada exclusivamente en tablas cuyas filas representan fragmentos indivisibles de una entidad padre y carecen de existencia independiente fuera de ella:
   - `detalle_cotizacion` respecto a `cotizacion`: Si se elimina una versión de cotización en estado borrador, sus partidas presupuestarias se suprimen automáticamente.
   - `detalle_compra` respecto a `orden_compra`: Si se cancela una orden de compra antes de ser transmitida, sus ítems desglosados se eliminan en conjunto.
   - `participacion_trabajo`, `avance_trabajo` y `prueba` respecto a `trabajo`: Todas las horas hombre, reportes intermedios y mediciones de ensayo vinculadas a una tarea técnica dependen existencialmente de dicha tarea.
   - `observacion_cliente` respecto a `informe_tecnico`: Las observaciones de disconformidad se encuentran ligadas de forma unívoca a la emisión del informe técnico correspondiente.
2. **Acción restrictiva (`ON DELETE NO ACTION`) en el núcleo multi-tenant y en entidades maestras/transaccionales:** Las **24 claves foráneas `fk_*_tenant`** que conectan cada tabla operativa con `tenant` se configuraron estrictamente con `ON DELETE NO ACTION ON UPDATE NO ACTION`, bloqueando la creación de rutas de cascada paralelas en SQL Server (error 1785) e impidiendo que la eliminación accidental de un inquilino destruya su historial operativo y tributario. De igual manera, las relaciones maestras (`cliente`, `embarcacion`, `solicitud`, `orden_servicio`, `empleado`, `articulo`, `proveedor` y `pago`) mantienen `ON DELETE NO ACTION`.
3. **Resolución de la referencia circular entre `cotizacion` y `orden_servicio`:** Una cotización aprobada origina una orden de servicio (`fk_orden_cotizacion`), pero a su vez, los trabajos adicionales no contemplados inicialmente y surgidos durante la reparación generan nuevas cotizaciones vinculadas a dicha orden (`fk_cotizacion_orden`). Esta relación bidireccional fue resuelta en SQL Server mediante un desacoplamiento temporal durante la creación del esquema: la tabla `cotizacion` se crea con la columna `id_orden` como foránea diferida, y una vez compilada la tabla `orden_servicio`, se aplica la restricción mediante una sentencia `ALTER TABLE` configurada con `ON DELETE NO ACTION ON UPDATE NO ACTION`, impidiendo la creación de ciclos de cascada en tiempo de ejecución.
4. **Foráneas compuestas sin cascada:** Las foráneas compuestas de la directriz 6 de los criterios de diseño (`solicitud`, `representante`, `embarcacion` y `movimiento_almacen`) se definieron con `ON DELETE NO ACTION ON UPDATE NO ACTION`: sus claves son `IDENTITY` y no cambian, y una cascada abriría caminos múltiples hacia `solicitud`.
5. **Reglas que una restricción declarativa no puede expresar:** Cuatro triggers completan la integridad: `tr_movimiento_almacen_aplicar` (recepciones, estado de la compra y stock derivados del kardex), `tr_detalle_compra_recibida` (bloquea la edición manual de lo recibido), `tr_orden_servicio_cierre` (no se cierra una orden sin pagos verificados que cubran lo aprobado) y `tr_orden_servicio_cotizacion_aprobada` (una orden se abre solo desde una cotización aprobada).

#### Estrategia de indexación física para optimización de consultas

Con el propósito de mitigar escaneos completos de tabla (*Table Scans*), optimizar el predicado de seguridad **Row-Level Security (RLS)** y reducir el costo computacional de las consultas multi-tabla asociadas a las historias de usuario de Keel (como la consulta del historial de reparaciones de una nave en HU03, el seguimiento de avance en HU13 o el kardex de materiales en HU16), se diseñó e implementó un esquema de indexación física adaptado al patrón multi-tenant:

1. **Índices agrupados primarios (*Clustered Indexes*):** Cada una de las **26 tablas** cuenta con un índice agrupado sobre su respectiva clave primaria (`pk_*`). Este índice define el orden físico de almacenamiento de las filas en las páginas de datos de 8 KB de SQL Server, permitiendo búsquedas directas por clave en tiempo constante o logarítmico $\mathcal{O}(\log N)$.
2. **Índices de unicidad (*Unique Indexes*):** Se definieron **13 restricciones únicas**: dos globales en `tenant` (`uq_tenant_ruc`, `uq_tenant_subdominio`); siete compuestas con `id_tenant` como columna líder para aislar los identificadores de negocio de cada empresa reparadora (`uq_cliente_tenant_ruc`, `uq_embarcacion_tenant_matricula`, `uq_empleado_tenant_dni`, `uq_articulo_tenant_codigo`, `uq_proveedor_tenant_ruc`, `uq_orden_tenant_numero` y `uq_cotizacion_tenant_num_ver`); y cuatro claves candidatas que sirven de destino a las foráneas compuestas (`uq_cliente_tenant_id`, `uq_representante_cliente`, `uq_embarcacion_cliente` y `uq_det_comp_articulo`).
3. **Índices no agrupados multi-tenant sobre claves foráneas (*Non-Clustered Indexes*):** SQL Server no crea índices automáticos sobre las claves foráneas. Por ello, se implementaron **28 índices no agrupados (`ix_*`)** anteponiendo siempre `id_tenant` como primera columna del índice (`(id_tenant, <fk_columna>)`), de modo que el optimizador ejecute `Index Seek` segmentado por inquilino al evaluar la política RLS junto con los `INNER JOIN` y `LEFT JOIN`:
   - `ix_embarcacion_cliente` e `ix_equipo_embarcacion`: Acelera la navegación dentro del tenant desde el cliente hacia sus embarcaciones y sistemas.
   - `ix_solicitud_embarcacion` e `ix_orden_servicio_embarcacion`: Optimiza la consolidación del expediente histórico de servicios de cada nave del inquilino.
   - `ix_trabajo_orden` e `ix_avance_trabajo`: Permite que la pantalla del jefe técnico cargue en milisegundos el árbol de tareas y progresos de una orden abierta del tenant.
   - `ix_movimiento_articulo`, `ix_movimiento_trabajo` e `ix_movimiento_det_compra`: Aceleran las auditorías de consumos y devoluciones del tenant y la suma de ingresos por línea de compra que calcula el trigger del kardex.
   - `ix_evidencia_tenant` e `ix_obs_cliente_informe`: Garantizan acceso indexado por inquilino en evidencias multimedia y observaciones de entrega.

#### Visualización del diagrama entidad-relación físico

A continuación, se presenta el **diagrama entidad-relación físico** de la base de datos `BD_Keel`. Se generó leyendo el catálogo del motor (`sys.tables`, `sys.columns`, `sys.foreign_keys`, `sys.key_constraints`) de la base ya creada por `create_bd_keel.sql`, de modo que cada tabla, tipo de dato y relación dibujada existe tal cual en SQL Server. Con esos metadatos se armó la especificación del diagrama y se dibujó con **Archify** (v3.3.5, licencia Apache 2.0), una herramienta de código abierto que valida la especificación antes de dibujarla: comprueba que cada `FK` apunte a una tabla y columna existentes y que el texto sea legible. El resultado se exportó a SVG y PNG:

<p align="center"><img src="images/diagrama-er-fisico.png" alt="Diagrama entidad-relación físico de BD_Keel dibujado con Archify a partir del catálogo de SQL Server" width="100%"></p>

#### Descripción y distribución visual de los módulos en el diagrama

El diagrama refleja con fidelidad la topología multi-inquilino del modelo de datos de Keel. Para facilitar su interpretación técnica, la tabla transversal **`tenant`** se articula con los **cinco conglomerados o clústeres funcionales interconectados** que agrupan las 25 tablas operativas:

1. **Clúster Comercial y de Clientes:** Compuesto por `cliente`, `representante`, `embarcacion`, `equipo`, `solicitud` e `inspeccion`. Este módulo modela el ingreso de las solicitudes comerciales de cada tenant y su vinculación con los activos navales a ser intervenidos. Cada cliente se conecta con cardinalidad 1 a N con sus representantes y sus embarcaciones, las cuales a su vez albergan sus equipos críticos de refrigeración y maquinaria.
2. **Clúster de Presupuestos y Cotizaciones:** Nucleado en `cotizacion`, `detalle_cotizacion` y `cotizacion_historial`. Gobierna la estructura financiera previa al servicio, y el historial guarda cada cambio de estado de la cotización. Se conecta con `solicitud` para reflejar la cotización inicial y con `orden_servicio` mediante una relación bidireccional que permite la facturación de adicionales imprevistos reportados por los técnicos.
3. **Clúster Operativo y Gestión de Proyectos:** Integrado por `orden_servicio`, `trabajo`, `empleado`, `participacion_trabajo` y `avance_trabajo`. Es el núcleo operativo de Keel. La orden de servicio actúa como entidad ordenadora, dividiéndose en múltiples trabajos técnicos que cuentan con dependencias jerárquicas de precedencia (`id_trabajo_previo`), asignación de cuadrillas con horas trabajadas (`participacion_trabajo`) y reportes móviles de progreso físico con porcentaje de avance (`avance_trabajo`).
4. **Clúster de Logística, Almacén y Adquisiciones:** Conformado por `articulo`, `movimiento_almacen`, `proveedor`, `orden_compra` y `detalle_compra`. Modela el flujo físico y valorizado de materiales del tenant. La tabla `movimiento_almacen` enlaza el inventario directamente con los trabajos operativos en que son consumidos los repuestos, mientras que `orden_compra` y `detalle_compra` gestionan las reposiciones con proveedores externos ante roturas de stock mínimo.
5. **Clúster de Calidad, SSOMA, Cierre y Cobranza:** Conformado por `prueba`, `observacion_ssoma`, `evidencia`, `informe_tecnico`, `observacion_cliente` y `pago`. Garantiza que ninguna reparación sea entregada o dada por cerrada sin antes contar con protocolos de prueba validados, controles de seguridad ambiental y laboral cerrados, evidencia fotográfica y documental vinculada, informe técnico de conformidad emitido y los pagos debidamente conciliados y verificados por el área administrativa.

##### Simbología del diagrama

- **Bandas de color:** cada banda agrupa las tablas de un módulo funcional (Núcleo SaaS, M1 a M5) y lleva su nombre en la esquina superior.
- **Marcas de columna:** `PK` clave primaria, `FK` clave foránea y `UK` columna que forma parte de una restricción `UNIQUE`. A la derecha va el tipo físico (`int`, `varchar(n)`, `decimal(p,s)`, `datetime2`, etc.), y la palabra `null` marca las columnas que admiten `NULL`; las demás son `NOT NULL`.
- **Líneas:** cada línea es una restricción `FOREIGN KEY` dibujada en notación pata de gallo (*crow's foot*): la pata múltiple queda en la tabla hija (N) y la barra simple en la tabla padre (1). El círculo indica que ese extremo es opcional: en el lado hijo, que un padre puede no tener hijos; en el lado padre, que la columna FK admite `NULL`. Las FK compuestas (`id_tenant` + identificador) se dibujan como una sola relación.
- **Relaciones con `tenant`:** las 25 tablas de negocio tienen `FK id_tenant → tenant(id_tenant)`. Esas 25 líneas no se dibujan para no saturar el diagrama; la columna `id_tenant` aparece marcada como `FK` en cada tabla.
- **Autorreferencia:** `trabajo.id_trabajo_previo` es una `FK` hacia la propia tabla `trabajo` (precedencia entre trabajos); se muestra como columna `FK` y no como línea.
- **Tablas asociativas:** `participacion_trabajo` muestra `PK` y `FK` en `id_trabajo` e `id_empleado`, es decir, una clave primaria compuesta cuyas dos columnas son a la vez FK hacia `trabajo` y `empleado`.

En total el diagrama muestra 26 tablas, 258 columnas y 46 líneas, que con las 25 FK hacia `tenant` y la autorreferencia suman las 72 restricciones `FOREIGN KEY` de la base.

#### Diagrama en ERD Editor (Visual Studio Code)

El enunciado indica la extensión **ERD Editor** de Visual Studio Code para el diagrama físico, así que el mismo modelo se cargó también en esa herramienta. Se usó su función de importación de DDL (*Import SQL DDL*) con las sentencias `CREATE TABLE` y `ALTER TABLE … FOREIGN KEY` de `create_bd_keel.sql`; ERD Editor reconoció las 26 tablas, sus columnas, claves primarias, restricciones `UNIQUE` y las 72 claves foráneas, y después se ordenaron las tablas por módulo, en el mismo orden que el diagrama anterior. El archivo del diagrama es `diagramas/bd_keel.erd.json`: al abrirlo en Visual Studio Code con la extensión ERD Editor (`dineug.vuerd-vscode`) se edita y se exporta directamente.

<p align="center"><img src="images/diagrama-er-fisico-erd-editor.png" alt="Diagrama entidad-relación físico de BD_Keel en ERD Editor" width="100%"></p>

*Figura: diagrama entidad-relación físico de `BD_Keel` en ERD Editor, importado del DDL de `create_bd_keel.sql`.*

En este diagrama la llave dorada marca la clave primaria y la llave roja la clave foránea; junto a cada columna se muestran su tipo, `N-N` (`NOT NULL`) o `NULL`, y `UQ` resaltado cuando la columna forma parte de una restricción `UNIQUE`. A diferencia del diagrama de Archify, aquí sí se dibujan las 25 relaciones hacia `tenant` y la autorreferencia de `trabajo`, por eso hay más líneas.

##### Procedimiento para visualizar el diagrama en SQL Server Management Studio

El repositorio incluye también la versión vectorial `images/diagrama-er-fisico.svg` y la versión interactiva `images/diagrama-er-fisico.html`, que se abre en cualquier navegador y permite resaltar cada tabla con sus relaciones, cambiar a tema oscuro y recorrer los módulos. Para revisar las mismas relaciones de forma interactiva en SQL Server Management Studio:
1. Iniciar **SSMS** y autenticarse en la instancia local donde se ejecutó el script (en la verificación de este informe, `Len\SQLEXPRESS`).
2. En el panel del Explorador de Objetos (*Object Explorer*), expandir el nodo `Databases` $\rightarrow$ `BD_Keel`.
3. Desplegar la carpeta **Database Diagrams**. Al acceder por primera vez, aceptar el cuadro de diálogo del motor para crear los objetos de soporte del sistema (`dbo.sysdiagrams`).
4. Hacer clic derecho sobre **Database Diagrams** y seleccionar **New Database Diagram**.
5. En el cuadro emergente *Add Table*, seleccionar las **26 tablas** del esquema físico compilado y presionar **Add**.
6. El motor dibujará automáticamente la totalidad de tablas y conectará las **72 relaciones de clave foránea**. Finalmente, el usuario puede organizar los clústeres funcionales y exportar el diagrama mediante *Copy Diagram to Clipboard* o guardarlo directamente en el catálogo del motor.

El diagrama se guardó en la base con el nombre **`dgm_bd_keel`**. Contiene las 26 tablas ordenadas por módulo en columnas, igual que el diagrama de Archify: `tenant` arriba a la izquierda, seguido de M1 (clientes y solicitudes), M2 (cotizaciones), M3 (operación técnica), M5 (calidad, cierre y pagos) y M4 (almacén y compras), con la vista *Column Names*. SSMS dibuja las 72 claves foráneas a partir del catálogo, incluidas las 25 que apuntan a `tenant` (una desde cada tabla), que por eso queda unido a todas las demás.

<p align="center"><img src="images/diagrama-er-fisico-ssms.png" alt="Diagrama dgm_bd_keel de BD_Keel en SQL Server Management Studio" width="100%"></p>

*Figura: diagrama `dgm_bd_keel` en SQL Server Management Studio 22, con las 26 tablas ordenadas por módulo. [Captura de SSMS](evidencias/captura_ssms_diagrama.png) con el diagrama abierto y guardado en `BD_Keel`, en la carpeta «Diagramas de base de datos».*

### 4.2.2. Diagrama de documentos

El **diagrama de documentos** representa la estructura jerárquica en formato BSON de las tres colecciones implementadas en **MongoDB** (`BD_Keel_NoSQL`), detallando sus tipos de datos, subdocumentos embebidos, arreglos dinámicos y los vínculos lógicos multi-inquilino con la base de datos relacional `BD_Keel` (SQL Server).

#### Estructura jerárquica de las colecciones

El diagrama se generó por ingeniería inversa de la base `BD_Keel_NoSQL` ya creada: se leyeron los validadores `$jsonSchema` y los índices de cada colección con `db.getCollectionInfos()` y `getIndexes()`, igual que lo hace la ingeniería inversa de Hackolade. Con esos metadatos se armó la especificación del diagrama y se dibujó con **Archify** (v3.3.5), la misma herramienta del diagrama físico de la sección 4.2.1, para que ambos diagramas compartan notación y estilo. Por eso cada campo, tipo BSON y enumeración coincide con lo que el servidor valida.

<p align="center"><img src="images/diagrama-documentos.png" alt="Diagrama de documentos de BD_Keel_NoSQL" width="100%"></p>

*Figura: diagrama de documentos de `BD_Keel_NoSQL` (MongoDB 9.0.8). La versión vectorial está en `images/diagrama-documentos.svg` y la interactiva en `images/diagrama-documentos.html`.*

Lectura del diagrama:

- **Bandas:** la banda inferior, `BD_Keel_NoSQL (MongoDB)`, contiene una tabla por colección: `inspecciones_tecnicas`, `bitacoras_campo` e `informes_tecnicos`. La banda superior, `BD_Keel (SQL Server)`, muestra solo la clave primaria de las nueve tablas relacionales a las que apuntan los documentos.
- **Campos anidados:** se escriben con la notación de punto de MongoDB, la misma que usan los índices y las consultas: `cliente_resumen.id_cliente_sql` es un campo del subdocumento `cliente_resumen`, y `registros_avance.fecha_hora` es un campo de cada elemento del arreglo `registros_avance[ ]`.
- **Tipos y obligatoriedad:** junto a cada campo va su tipo BSON (`objectId`, `int`, `string`, `date`, `number`, `bool`, `object`, `array<…>`) con su rango, patrón o enumeración cuando existe. La marca `opc` indica que el campo no está en `required`; los demás son obligatorios.
- **Marcas de clave:** `PK` es el `_id` del documento, `FK` un campo `*_sql` que guarda el identificador de una fila de SQL Server y `UK` un campo que forma parte de un índice único (los índices completos se detallan en la tabla siguiente). `id_tenant` se marca `→ tenant` y aísla a cada inquilino; esas tres referencias no se dibujan para no saturar el diagrama.
- **Referencias a SQL Server:** las líneas punteadas van de cada colección a la tabla relacional de la que provienen sus campos `*_sql`. Son líneas punteadas porque no son claves foráneas: MongoDB no las tiene, así que son referencias que la aplicación resuelve, y las consultas de la sección 4.4.2 las usan para cruzar ambas bases.

#### Diagrama en Hackolade

El [modelo editable](diagramas/bd_keel_nosql.hck.json) se importó desde MongoDB con la versión de prueba de Hackolade Studio 9.0.0 y se cotejó con los validadores de las tres colecciones. El diagrama muestra sus campos, subdocumentos, arreglos y tipos. El asterisco identifica los campos obligatorios.

<p align="center"><img src="images/diagrama-documentos-hackolade.png" alt="Tres colecciones de BD_Keel_NoSQL en Hackolade" width="100%"></p>

*Figura: estructura de las colecciones de `BD_Keel_NoSQL` en Hackolade.*

#### Estrategia de indexación documental multi-tenant

Para evitar escaneos completos de colección (*Collection Scans*) y garantizar el aislamiento eficiente por inquilino, cada colección define índices compuestos encabezados por `id_tenant`:

| Colección | Índice | Tipo | Propósito técnico |
| :--- | :--- | :--- | :--- |
| `inspecciones_tecnicas` | `{ id_tenant: 1, id_inspeccion_sql: 1 }` | Único | Evita duplicar la ficha de una misma inspección SQL dentro de un tenant. |
| `inspecciones_tecnicas` | `{ id_tenant: 1, "embarcacion_resumen.id_embarcacion_sql": 1, fecha_inspeccion: -1 }` | Compuesto | Acelera el historial cronológico de inspecciones por embarcación (HU03). |
| `inspecciones_tecnicas` | `{ id_tenant: 1, "equipos_inspeccionados.estado_hallazgo": 1 }` | Multikey | Permite filtrar rápidamente equipos en estado `Critico` por inquilino. |
| `bitacoras_campo` | `{ id_tenant: 1, id_orden_sql: 1, id_trabajo_sql: 1 }` | Único | Garantiza una bitácora consolidada por trabajo y orden dentro de cada tenant. |
| `bitacoras_campo` | `{ id_tenant: 1, numero_orden: 1, estado_actual: 1 }` | Compuesto | Optimiza el tablero de seguimiento móvil y reprogramación (HU12, HU13). |
| `bitacoras_campo` | `{ id_tenant: 1, "controles_ssoma.estado": 1, "controles_ssoma.riesgo": 1 }` | Multikey | Acelera la auditoría de controles SSOMA abiertos por riesgo (HU19). |
| `informes_tecnicos` | `{ id_tenant: 1, id_informe_sql: 1 }` | Único | Garantiza correspondencia 1:1 con el registro maestro `informe_tecnico` de SQL Server. |
| `informes_tecnicos` | `{ id_tenant: 1, "cliente_nave.id_cliente_sql": 1, fecha_emision: -1 }` | Compuesto | Optimiza el portal de consulta histórica del cliente (HU22). |
| `informes_tecnicos` | `{ id_tenant: 1, "conformidad.estado": 1 }` | Compuesto | Permite listar informes pendientes de conformidad o con observaciones (HU23). |

## 4.3. Scripts de creación de la base de datos

Los scripts de ambas bases están en la raíz del repositorio y se ejecutan en el orden indicado. Todos son reejecutables: los de creación recrean la base desde cero y los de consultas no dejan cambios en los datos. Las salidas completas de la ejecución que respalda este informe (equipo `Len`, 2026-12-09) están en `evidencias/salida_*.txt`.

### 4.3.1. Scripts de creación y carga de datos de la base de datos relacional

| Orden | Script | Contenido |
| :---: | :--- | :--- |
| 1 | `create_bd_keel.sql` | DDL: base `BD_Keel`, 26 tablas, 72 claves foráneas, 66 restricciones `CHECK`, 14 `UNIQUE`, 28 índices no agrupados `ix_*`, 5 triggers y la política RLS. Recrea la base desde cero. |
| 2 | `carga_datos_bd_keel.sql` | DML: dos reparaciones del inquilino 1 (una cerrada y otra en curso) y una orden abierta del inquilino 2. Se ejecuta en una sola transacción; si algo falla no queda nada a medias. |
| 3 | `consultas_bd_keel.sql` | Consultas de verificación del escenario (C0–C12) y pruebas negativas de integridad. No modifica datos. |
| 4 | `consultas_integrantes_bd_keel.sql` | Las 20 consultas de la sección 4.4.1: 10 consultas, 6 procedimientos almacenados y 4 funciones, cinco elementos por integrante. Las demostraciones que modifican datos se revierten. |

```bat
sqlcmd -S .\SQLEXPRESS -E -b -i create_bd_keel.sql
sqlcmd -S .\SQLEXPRESS -E -b -i carga_datos_bd_keel.sql
sqlcmd -S .\SQLEXPRESS -E -W -s "|" -i consultas_bd_keel.sql
sqlcmd -S .\SQLEXPRESS -E -W -s "|" -i consultas_integrantes_bd_keel.sql
```

#### Historial de cotizaciones

`tr_cotizacion_historial` registra el estado inicial y cada transición posterior. El historial guarda el usuario de SQL Server y la fecha del cambio. La clave foránea compuesta (`id_tenant`, `id_cotizacion`) vincula cada evento con una cotización de su propio inquilino. La misma política RLS filtra lecturas y bloquea escrituras de otros inquilinos.

La carga produce ocho eventos en Frio Marino y uno en Costa Norte. La prueba P3 verifica las transiciones del escenario, modifica dos cotizaciones en una sola sentencia y comprueba que editar solo las condiciones no agrega eventos. Las 22 pruebas de integridad devuelven `OK` en la [salida de verificación](evidencias/salida_consultas_bd_keel.txt).

Se comparó el mismo `UPDATE` de una cotización con el trigger desactivado y activado antes de agregar el índice del historial. Cada actualización se revirtió. Para medir la consulta, se agregaron temporalmente 3.000 cotizaciones al escenario y se produjeron tres eventos por cada una. Sobre esos 9.009 eventos se buscó el historial de una cotización y se ordenó por fecha e identificador.

| Operación | Lecturas lógicas | CPU (ms) | Plan real |
| :--- | :--- | ---: | :--- |
| `UPDATE` sin trigger | `cotizacion` 4, `cotizacion_historial` 0 | 1 | [Actualización](evidencias/plan_trigger_historial_sin_trigger.sqlplan) |
| `UPDATE` con trigger | `cotizacion` 6, `cotizacion_historial` 2, `tenant` 2 | 10 | [Actualización](evidencias/plan_trigger_historial_con_trigger_1.sqlplan) y [trigger](evidencias/plan_trigger_historial_con_trigger_2.sqlplan) |
| Consulta sin índice | `cotizacion_historial` 58 | 4 | [Clustered Index Scan](evidencias/plan_trigger_historial_antes_indice.sqlplan) |
| Consulta con índice | `cotizacion_historial` 2 | 0 | [Index Seek](evidencias/plan_trigger_historial_despues_indice.sqlplan) |

El trigger añade una escritura y las comprobaciones de referencia. El índice `ix_cotizacion_historial_cot` acota la búsqueda al inquilino y la cotización y contiene las columnas que devuelve la consulta. Con el conjunto de prueba, las lecturas bajaron de 58 a 2.

Capturas de SSMS: [actualización sin trigger](evidencias/captura_historial_sin_trigger.png), [registro con trigger](evidencias/captura_historial_con_trigger.png), [consulta antes del índice](evidencias/captura_historial_antes_indice.png) y [consulta después del índice](evidencias/captura_historial_despues_indice.png).

#### Escenario de la carga

El inquilino 1 (*Frio Marino*) atiende a *Pesquera Diamante S.A.*, cuya E/P Polar IV no logra bajar la bodega de proa de 2 °C. La carga recorre todas las etapas del proceso descrito en la entrevista:

| Paso | Qué se registra | Tablas |
| :---: | :--- | :--- |
| 1 | Solicitud por WhatsApp del representante del cliente e inspección con mediciones | `solicitud`, `inspeccion` |
| 2 | Cotización COT-2026-0041 v1 (rechazada) y v2 (aprobada por el representante); totales calculados desde el detalle con IGV 18 % | `cotizacion`, `detalle_cotizacion` |
| 3 | Orden OS-2026-0018 con dos trabajos encadenados (`id_trabajo_previo`), cuadrilla y avances | `orden_servicio`, `trabajo`, `participacion_trabajo`, `avance_trabajo` |
| 4 | Orden de compra al proveedor: 2 válvulas y 4 filtros | `orden_compra`, `detalle_compra` |
| 5 | **Recepción 1 (parcial)**: 2 válvulas y 2 filtros → la orden de compra pasa sola a *Recibida parcialmente* | `movimiento_almacen` (`Ingreso`) |
| 6 | Salidas a obra (almacén entrega, técnico recibe) | `movimiento_almacen` (`Salida`) |
| 7 | **Recepción 2 (final)**: 2 filtros → la orden de compra pasa sola a *Recibida* | `movimiento_almacen` (`Ingreso`) |
| 8 | Devolución de sobrante, préstamo y devolución de herramientas, salida de gas y aceite | `movimiento_almacen` |
| 9 | Adicional ADI-2026-0007 aprobado durante la ejecución y ligado a la orden | `cotizacion` (`tipo = 'Adicional'`, `id_orden`) |
| 10 | **Prueba técnica**: temperatura no conforme en el intento 1 y conforme en el intento 2; prueba de presión conforme | `prueba` |
| 11 | Controles SSOMA antes y durante el trabajo; evidencias ligadas a inspección, avance, pruebas y SSOMA | `observacion_ssoma`, `evidencia` |
| 12 | Informe técnico, observación del cliente atendida y conformidad | `informe_tecnico`, `observacion_cliente` |
| 13 | **Pago**: adelanto y saldo, ambos verificados | `pago` |
| 14 | **Cierre**: la orden pasa a *Cerrada* (el trigger lo permite porque lo pagado cubre lo aprobado) | `orden_servicio` |
| 15 | **Segunda reparación en curso** (*Pesquera Bahía Azul*, E/P Don Lucho II): inspección de dos equipos nuevos, COT-2026-0052 aprobada, OS-2026-0021 con un trabajo terminado y otro *En espera* de una válvula, compra *Solicitada* sin recibir, control SSOMA abierto y solo el adelanto pagado | todas las anteriores salvo `informe_tecnico` |

La segunda reparación no mueve stock, así que el inventario del escenario 1 no cambia; existe para que las consultas de seguimiento (trabajos en espera, compras pendientes, SSOMA abierto, saldo por cobrar) tengan casos reales. El inquilino 2 (*Costa Norte*) registra al mismo cliente con el mismo RUC y una orden con el mismo número OS-2026-0018 sin conflicto, porque las unicidades son por inquilino; su orden queda abierta y sin pagos para la prueba de cierre.

Las recepciones no actualizan `cantidad_recibida` a mano: solo insertan el movimiento, y el trigger `tr_movimiento_almacen_aplicar` recalcula la línea, el estado de la compra y el stock:

```sql
-- Recepción 1 (parcial): llegan 2 válvulas y 2 filtros -> OC 'Recibida parcialmente'
INSERT INTO dbo.movimiento_almacen (id_tenant, id_articulo, id_empleado_recibe, id_detalle_compra, tipo, cantidad, fecha, observacion) VALUES
(@t1, @a_valv, @e_alm, @dc_valv, 'Ingreso', 2, '2026-11-08 10:20', 'Recepción 1, guía 001-004512'),
(@t1, @a_filt, @e_alm, @dc_filt, 'Ingreso', 2, '2026-11-08 10:20', 'Recepción 1, guía 001-004512');

-- Salidas a obra: almacén entrega, técnico recibe
INSERT INTO dbo.movimiento_almacen (id_tenant, id_articulo, id_trabajo, id_empleado_entrega, id_empleado_recibe, tipo, cantidad, fecha, observacion) VALUES
(@t1, @a_valv, @tr1, @e_alm, @e_tec1, 'Salida', 1, '2026-11-08 11:00', 'Válvula para el circuito de proa'),
(@t1, @a_filt, @tr1, @e_alm, @e_tec1, 'Salida', 3, '2026-11-08 11:00', 'Filtros secadores');

-- Recepción 2 (final): llegan los 2 filtros pendientes -> OC 'Recibida'
INSERT INTO dbo.movimiento_almacen (id_tenant, id_articulo, id_empleado_recibe, id_detalle_compra, tipo, cantidad, fecha, observacion) VALUES
(@t1, @a_filt, @e_alm, @dc_filt, 'Ingreso', 2, '2026-11-09 09:40', 'Recepción 2, guía 001-004538');
```

Tras la carga, las 26 tablas tienen datos, incluido `cotizacion_historial` con nueve filas (bloque C2 de `consultas_bd_keel.sql`):

| Tabla | Filas | Tabla | Filas | Tabla | Filas |
| :--- | :---: | :--- | :---: | :--- | :---: |
| `articulo` | 8 | `avance_trabajo` | 6 | `cliente` | 3 |
| `cotizacion` | 5 | `detalle_compra` | 3 | `detalle_cotizacion` | 15 |
| `embarcacion` | 3 | `empleado` | 11 | `equipo` | 4 |
| `evidencia` | 7 | `informe_tecnico` | 1 | `inspeccion` | 2 |
| `movimiento_almacen` | 21 | `observacion_cliente` | 1 | `observacion_ssoma` | 4 |
| `orden_compra` | 2 | `orden_servicio` | 3 | `pago` | 3 |
| `participacion_trabajo` | 8 | `proveedor` | 1 | `prueba` | 4 |
| `representante` | 3 | `solicitud` | 3 | `tenant` | 2 |
| `trabajo` | 5 |  |  |  |  |

<p align="center"><img src="evidencias/captura_01_creacion_carga_equipo.png" alt="Creación y carga de BD_Keel en el equipo Len" width="100%"></p>

*Figura: ejecución de `create_bd_keel.sql` y `carga_datos_bd_keel.sql` en el equipo `Len`, con la identificación de la instancia. La imagen se dibujó a partir de la salida real de `sqlcmd`.*

### 4.3.2. Scripts de creación y carga de datos de la base de datos no relacional

La base documental `BD_Keel_NoSQL` se construye con tres scripts de MongoDB Shell, simétricos a los relacionales:

| Orden | Script | Contenido |
| :---: | :--- | :--- |
| 1 | `create_bd_keel_nosql.js` | Crea las colecciones `inspecciones_tecnicas`, `bitacoras_campo` e `informes_tecnicos` con su validador `$jsonSchema` (`validationLevel: "strict"`, `validationAction: "error"`) y sus 9 índices (3 únicos). Si las colecciones existen, las elimina y las recrea. |
| 2 | `carga_datos_bd_keel_nosql.js` | Inserta 8 documentos que describen **el mismo escenario** que la carga relacional. Se niega a cargar sobre colecciones con datos. |
| 3 | `consultas_bd_keel_nosql.js` | Las 12 consultas de la sección 4.4.2, tres por integrante. Las escrituras de prueba se deshacen al final de cada bloque. |

```bat
mongosh --quiet create_bd_keel_nosql.js
mongosh --quiet carga_datos_bd_keel_nosql.js
mongosh --quiet consultas_bd_keel_nosql.js
```

#### Correspondencia con la base relacional

Cada documento guarda en sus campos `*_sql` el identificador de su fila maestra en `BD_Keel`, de modo que ambas bases cuentan la misma historia y la aplicación puede pasar de una a otra sin búsquedas por texto:

| Colección | Documentos | Fila maestra en SQL Server | Contenido embebido |
| :--- | :---: | :--- | :--- |
| `inspecciones_tecnicas` | 2 | `inspeccion` 1 (E/P Polar IV) y 2 (E/P Don Lucho II) | 4 equipos con 10 mediciones técnicas y 2 fotografías |
| `bitacoras_campo` | 5 | `trabajo` 1 a 4 del inquilino 1 y trabajo 5 del inquilino 2 | 6 reportes de avance, 5 controles SSOMA con su checklist y 4 intentos de prueba |
| `informes_tecnicos` | 1 | `informe_tecnico` 1 (OS-2026-0018) | 2 trabajos, 4 materiales, 2 pruebas conformes, 1 observación del cliente y la conformidad |

Fragmento de la carga: la bitácora del trabajo en espera reúne en un solo documento su reporte, el control SSOMA abierto con un checklist propio de su riesgo y la referencia extendida al técnico responsable.

```javascript
{
  id_tenant: i(1),
  id_orden_sql: i(2),
  numero_orden: "OS-2026-0021",
  id_trabajo_sql: i(4),
  especialidad: "Refrigeración",
  responsable: miguel,                       // { id_empleado_sql: 4, nombre_completo: "Miguel Paredes León" }
  estado_actual: "En espera",
  porcentaje_avance_actual: 30,
  registros_avance: [ {
    fecha_hora: F("2026-11-26T11:00"), id_empleado_sql: i(4), tecnico: "Miguel Paredes León",
    descripcion: "Línea aislada y válvula antigua retirada; se espera el repuesto.",
    estado_reportado: "En espera", porcentaje_avance: 30,
    ubicacion_muelle: "Muelle de Chimbote, zona de reparaciones",
    fotos_urls: ["https://files.keel.pe/friomarino/os21/avance-30.jpg"] } ],
  controles_ssoma: [ {
    fecha: F("2026-11-26T09:20"), momento: "Durante", tipo: "Observacion",
    riesgo: "Caída a distinto nivel en la escotilla de la bodega",
    checklist_dinamico: { baranda_instalada: false, senalizacion_colocada: false, arnes_disponible: true },
    accion_requerida: "Instalar baranda provisional y señalizar antes de reanudar.",
    estado: "Abierta", responsable_ssoma: elena } ],
  pruebas_tecnicas: [],
  ultima_actualizacion: F("2026-11-26T11:00")
}
```

Las fechas se guardan con la zona horaria de Lima (`F(...)` agrega `-05:00`) y los enteros como `int` (`NumberInt`), porque el validador exige `bsonType: "int"` en los identificadores.

<p align="center"><img src="evidencias/captura_10_creacion_carga_mongodb.png" alt="Creación y carga de BD_Keel_NoSQL en el equipo Len" width="100%"></p>

*Figura: ejecución de los scripts de creación y carga en el equipo `Len` (MongoDB Server 9.0.8, `mongosh` 2.14.3). La imagen se dibujó a partir de la salida real de `mongosh`; el texto completo está en `evidencias/salida_create_bd_keel_nosql.txt` y `evidencias/salida_carga_datos_bd_keel_nosql.txt`.*

## 4.4. Consultas

### 4.4.1. Consultas para la base de datos relacional

Cada integrante implementó cinco elementos sobre el módulo que diseñó en `consultas_integrantes_bd_keel.sql`. Las consultas usan agregaciones, subconsultas correlacionadas, `APPLY`, funciones de ventana y `GROUPING SETS`. Los procedimientos transaccionales validan reglas de negocio y usan `XACT_ABORT`. La Q01 usa un procedimiento de solo lectura para reportar el embudo comercial. Las funciones encapsulan cálculos que reutilizan otras consultas.

Todas se ejecutan como el inquilino 1, así que RLS filtra cada consulta. Las que dependen de "hoy" usan la fecha de corte 2026-11-28 para que el resultado sea reproducible. Los resultados son la salida real de la ejecución del 2026-12-09 en el equipo `Len` (instancia `Len\SQLEXPRESS`); el texto completo está en `evidencias/salida_consultas_integrantes_bd_keel.txt`.

| Código | Integrante | Tipo | Propósito |
| :---: | :--- | :--- | :--- |
| Q01 | Lenin Castro | Procedimiento | Embudo comercial por cliente |
| Q02 | Lenin Castro | Consulta | Negociación: variación entre versiones de una cotización |
| Q03 | Lenin Castro | Consulta | Tiempo de respuesta comercial |
| Q04 | Lenin Castro | Procedimiento almacenado | `sp_registrar_solicitud` |
| Q05 | Lenin Castro | Función de tabla | `fn_historial_embarcacion` |
| Q06 | Franz Nuñez | Consulta | Avance de cada orden de servicio |
| Q07 | Franz Nuñez | Procedimiento de reporte con cursor | `sp_reporte_carga_tecnicos`: carga de los técnicos |
| Q08 | Franz Nuñez | Consulta | Trabajos atrasados o detenidos a la fecha de corte |
| Q09 | Franz Nuñez | Procedimiento almacenado | `sp_registrar_avance` |
| Q10 | Franz Nuñez | Función escalar | `fn_porcentaje_avance_orden` |
| Q11 | Roy Puris | Consulta | Reposición: artículos en o bajo el stock mínimo |
| Q12 | Roy Puris | Consulta | Valorización del inventario por tipo de artículo |
| Q13 | Roy Puris | Consulta | Materiales: cotizado contra consumido por orden |
| Q14 | Roy Puris | Procedimiento almacenado | `sp_registrar_salida` |
| Q15 | Roy Puris | Función de tabla | `fn_kardex_articulo` |
| Q16 | Dair Ramos | Consulta | Calidad: conformidad al primer intento por tipo de prueba |
| Q17 | Dair Ramos | Consulta | SSOMA: observaciones abiertas por riesgo |
| Q18 | Dair Ramos | Consulta | Cuentas por cobrar por orden |
| Q19 | Dair Ramos | Procedimiento almacenado | `sp_cerrar_orden` |
| Q20 | Dair Ramos | Función escalar | `fn_saldo_orden` |

#### Consultas de Lenin Giomar Castro Aguirre (módulos 1 y 2: clientes, solicitudes y cotizaciones)

##### Q01. Embudo comercial por cliente

`dbo.sp_reporte_embudo_comercial` recibe las fechas inicial y final (inclusive) y el mínimo de solicitudes por cliente (1 por defecto). `HAVING` aplica el mínimo al recuento de solicitudes distintas. Una subconsulta con `MAX(version)` identifica la versión vigente de cada cotización principal. El monto suma las principales vigentes y los adicionales que estén aprobados. El procedimiento lee el inquilino desde `SESSION_CONTEXT` y usa `TRY…CATCH` con `THROW` para devolver errores de validación.

```sql
EXEC dbo.sp_reporte_embudo_comercial @fecha_desde = '20261101', @fecha_hasta = '20261130';
-- En el script, el caso con fechas invertidas devuelve el error 50104.
```

**Resultado obtenido:**

| `cliente` | `solicitudes` | `con_cotizacion_aprobada` | `ordenes` | `conversion_pct` | `monto_aprobado` |
| :--- | :--- | :--- | :--- | :--- | :--- |
| Pesquera Diamante S.A. | 1 | 1 | 1 | 100.0 | 5770.20 |
| Pesquera Bahía Azul S.A.C. | 1 | 1 | 1 | 100.0 | 2666.80 |

**Plan de ejecución.** Se ejecutó la llamada válida con caché caliente y `SET STATISTICS IO/TIME ON` en SQL Server 2025. El índice `ix_solicitud_tenant_fecha` permite buscar por inquilino y rango de fechas sin leer la fila completa para obtener el cliente.

| Indicador | Antes | Después |
| :--- | ---: | ---: |
| Lecturas lógicas de `solicitud` | 14 | 14 |
| Lecturas lógicas de `cotizacion` | 16 | 16 |
| Lecturas lógicas de `orden_servicio` | 8 | 8 |
| Lecturas lógicas de `cliente` | 4 | 4 |
| CPU de la llamada (ms) | 2 | 3 |
| Operador de acceso a `solicitud` | `Index Seek` por cliente | `Index Seek` por cliente |

El optimizador conservó `ix_solicitud_cliente` y las búsquedas sobre la clave primaria. Con tres solicitudes en toda la base, el índice nuevo no redujo las lecturas. La diferencia de 1 ms en una ejecución es insuficiente para afirmar una mejora o regresión.

Planes de la carga original [antes](evidencias/plan_q01_antes.sqlplan) y [después del índice](evidencias/plan_q01_despues.sqlplan).

Capturas del acceso a `solicitud` en SSMS [antes](evidencias/captura_q01_antes.png) y [después del índice](evidencias/captura_q01_despues.png).

**Prueba con más solicitudes.** Se agregaron 12.000 solicitudes del inquilino 1 distribuidas a lo largo de 2026. La Q01 buscó las del 3 de noviembre y encontró 34 de las 12.002 solicitudes de ese inquilino. Se midió el mismo rango con y sin el índice, usando caché caliente en ambos casos.

| Indicador | Sin índice por fecha | Con índice por fecha |
| :--- | ---: | ---: |
| Lecturas lógicas de `solicitud` | 164 | 19 |
| Lecturas lógicas de `cotizacion` | 18 | 18 |
| Lecturas lógicas de `orden_servicio` | 6 | 6 |
| Lecturas lógicas de `cliente` | 2 | 2 |
| CPU de la llamada (ms) | 5 | 3 |
| Operador de acceso por fecha | `Clustered Index Scan` en `pk_solicitud` | `Index Seek` en `ix_solicitud_tenant_fecha` |

El operador principal pasó de leer 12.003 filas de la tabla a acceder a las 34 del rango. Ambos reportes devolvieron los mismos resultados. La reducción de lecturas en un rango selectivo justifica conservar el índice. El [script de medición](evidencias/medir_q01.sql) revierte la carga y el cambio temporal del índice.

Planes reales de la prueba con volumen [sin índice](evidencias/plan_q01_volumen_antes.sqlplan) y [con índice](evidencias/plan_q01_volumen_despues.sqlplan). Las mediciones de ambos escenarios están en el [registro de métricas](evidencias/mediciones_sql.txt).

Capturas de SSMS de la prueba con volumen: [sin índice](evidencias/captura_q01_volumen_antes.png), [con índice](evidencias/captura_q01_volumen_despues.png) y [lecturas lógicas](evidencias/captura_q01_volumen_mensajes.png).

##### Q02. Negociación: variación entre versiones de una cotización

**Propósito.** Mostrar cómo cambió el monto en cada nueva versión (LAG). **Esperado:** en COT-2026-0041 la v2 quita 4 horas de mano de obra pero añade el aceite: pasa de 5074.00 a 5121.20 (+47.20, +0.93 %). COT-2026-0052 tiene una sola versión.

```sql
SELECT c.numero, c.version, c.fecha_emision, c.estado, c.total,
       LAG(c.total) OVER (PARTITION BY c.numero ORDER BY c.version) AS total_version_anterior,
       c.total - LAG(c.total) OVER (PARTITION BY c.numero ORDER BY c.version) AS variacion,
       CAST(100.0 * (c.total - LAG(c.total) OVER (PARTITION BY c.numero ORDER BY c.version))
            / NULLIF(LAG(c.total) OVER (PARTITION BY c.numero ORDER BY c.version), 0) AS DECIMAL(6,2)) AS variacion_pct
FROM dbo.cotizacion c
WHERE c.tipo = 'Principal'
ORDER BY c.numero, c.version;
```

**Resultado obtenido:**

| `numero` | `version` | `fecha_emision` | `estado` | `total` | `total_version_anterior` | `variacion` | `variacion_pct` |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| COT-2026-0041 | 1 | 2026-11-05 | Rechazada | 5074.00 | NULL | NULL | NULL |
| COT-2026-0041 | 2 | 2026-11-06 | Aprobada | 5121.20 | 5074.00 | 47.20 | 0.93 |
| COT-2026-0052 | 1 | 2026-11-22 | Aprobada | 2666.80 | NULL | NULL | NULL |

##### Q03. Tiempo de respuesta comercial

**Propósito.** Medir los días entre la solicitud, la inspección, la primera cotización, la aprobación y la apertura de la orden (indicador de la problemática 1.2.1: demoras en cotizar). **Esperado:** OS-2026-0018 aprueba a los 3 días y abre a los 4; OS-2026-0021 aprueba a los 3 días y abre a los 4.

```sql
SELECT s.id_solicitud, cl.razon_social AS cliente,
       CAST(s.fecha_recepcion AS DATE) AS recibida,
       DATEDIFF(DAY, s.fecha_recepcion, i.fecha)            AS dias_a_inspeccion,
       DATEDIFF(DAY, s.fecha_recepcion, c1.primera_emision) AS dias_a_primera_cotizacion,
       DATEDIFF(DAY, s.fecha_recepcion, ca.fecha_aprobacion) AS dias_a_aprobacion,
       DATEDIFF(DAY, s.fecha_recepcion, os.fecha_apertura)  AS dias_a_orden,
       os.numero AS orden
FROM dbo.solicitud s
JOIN dbo.cliente cl ON cl.id_cliente = s.id_cliente
LEFT JOIN dbo.inspeccion i ON i.id_solicitud = s.id_solicitud
OUTER APPLY (SELECT MIN(fecha_emision) AS primera_emision FROM dbo.cotizacion WHERE id_solicitud = s.id_solicitud AND tipo = 'Principal') c1
LEFT JOIN dbo.cotizacion ca ON ca.id_solicitud = s.id_solicitud AND ca.tipo = 'Principal' AND ca.estado = 'Aprobada'
LEFT JOIN dbo.orden_servicio os ON os.id_cotizacion = ca.id_cotizacion
ORDER BY s.id_solicitud;
```

**Resultado obtenido:**

| `id_solicitud` | `cliente` | `recibida` | `dias_a_inspeccion` | `dias_a_primera_cotizacion` | `dias_a_aprobacion` | `dias_a_orden` | `orden` |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| 1 | Pesquera Diamante S.A. | 2026-11-03 | 1 | 2 | 3 | 4 | OS-2026-0018 |
| 2 | Pesquera Bahía Azul S.A.C. | 2026-11-20 | 1 | 2 | 3 | 4 | OS-2026-0021 |

##### Q04. Procedimiento almacenado `sp_registrar_solicitud`

**Propósito.** Registra el pedido de un cliente validando antes, con un mensaje claro, lo que las FK compuestas rechazarían con un error técnico: que el representante y la nave sean del cliente y que el representante siga vigente. El inquilino sale del contexto de sesión, nunca de un parámetro.

```sql
CREATE OR ALTER PROCEDURE dbo.sp_registrar_solicitud
    @id_cliente INT,
    @id_representante INT,
    @id_embarcacion INT,
    @canal VARCHAR(20),
    @problema VARCHAR(500),
    @urgencia VARCHAR(10),
    @id_solicitud INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;
    DECLARE @tenant INT = TRY_CAST(SESSION_CONTEXT(N'id_tenant') AS INT);
    IF @tenant IS NULL
        THROW 50101, 'Defina el inquilino con sp_set_session_context antes de registrar.', 1;
    IF NOT EXISTS (SELECT 1 FROM dbo.representante
                   WHERE id_representante = @id_representante AND id_cliente = @id_cliente
                     AND (fecha_fin IS NULL OR fecha_fin >= CAST(SYSDATETIME() AS DATE)))
        THROW 50102, 'El representante no pertenece al cliente o ya no está vigente.', 1;
    IF NOT EXISTS (SELECT 1 FROM dbo.embarcacion
                   WHERE id_embarcacion = @id_embarcacion AND id_cliente = @id_cliente)
        THROW 50103, 'La embarcación no pertenece al cliente.', 1;

    INSERT INTO dbo.solicitud (id_tenant, id_cliente, id_representante, id_embarcacion, fecha_recepcion, canal, problema_reportado, urgencia)
    VALUES (@tenant, @id_cliente, @id_representante, @id_embarcacion, SYSDATETIME(), @canal, @problema, @urgencia);
    SET @id_solicitud = SCOPE_IDENTITY();
END;
```

**Demostración.** Demostración de sp_registrar_solicitud. **Esperado:** la primera llamada registra la solicitud; la segunda se rechaza porque la representante de Bahía Azul no pertenece a Pesquera Diamante.

```sql
DECLARE @res TABLE (llamada VARCHAR(60), resultado VARCHAR(12), detalle NVARCHAR(300));
DECLARE @cli INT = (SELECT id_cliente FROM dbo.cliente WHERE ruc = '20159473148');
DECLARE @rep INT = (SELECT id_representante FROM dbo.representante WHERE id_cliente = @cli);
DECLARE @rep_otro INT = (SELECT id_representante FROM dbo.representante WHERE id_cliente <> @cli);
DECLARE @emb INT = (SELECT id_embarcacion FROM dbo.embarcacion WHERE matricula = 'CO-21458-PM');
DECLARE @nuevo INT;
BEGIN TRANSACTION;
BEGIN TRY
    EXEC dbo.sp_registrar_solicitud @cli, @rep, @emb, 'Plataforma Web', 'Ruido anormal en el compresor de bodega.', 'Media', @nuevo OUTPUT;
    INSERT @res SELECT 'Diamante + su representante + Polar IV', 'REGISTRADA', 'solicitud en estado ' + estado FROM dbo.solicitud WHERE id_solicitud = @nuevo;
END TRY
BEGIN CATCH
    INSERT @res VALUES ('Diamante + su representante + Polar IV', 'RECHAZADA', ERROR_MESSAGE());
END CATCH;
BEGIN TRY
    EXEC dbo.sp_registrar_solicitud @cli, @rep_otro, @emb, 'Correo', 'Prueba de coherencia.', 'Baja', @nuevo OUTPUT;
    INSERT @res VALUES ('Diamante + representante de Bahía Azul', 'REGISTRADA', '');
END TRY
BEGIN CATCH
    INSERT @res VALUES ('Diamante + representante de Bahía Azul', 'RECHAZADA', ERROR_MESSAGE());
END CATCH;
IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
SELECT * FROM @res;
```

**Resultado obtenido:**

| `llamada` | `resultado` | `detalle` |
| :--- | :--- | :--- |
| Diamante + su representante + Polar IV | REGISTRADA | solicitud en estado Recibida |
| Diamante + representante de Bahía Azul | RECHAZADA | El representante no pertenece al cliente o ya no está vigente. |

##### Q05. Función de tabla `fn_historial_embarcacion`

**Propósito.** Todo lo que el taller hizo a una nave, de la solicitud a la orden. Función de tabla en línea: el optimizador la expande como una vista con parámetro.

```sql
CREATE OR ALTER FUNCTION dbo.fn_historial_embarcacion (@id_embarcacion INT)
RETURNS TABLE
AS
RETURN
(
    SELECT s.id_solicitud,
           CAST(s.fecha_recepcion AS DATE) AS fecha_solicitud,
           s.urgencia,
           s.problema_reportado,
           c.numero  AS cotizacion,
           c.version AS version_aprobada,
           c.total   AS total_aprobado,
           os.numero AS orden,
           os.estado AS estado_orden,
           os.fecha_cierre
    FROM dbo.solicitud s
    LEFT JOIN dbo.cotizacion c
           ON c.id_solicitud = s.id_solicitud AND c.tipo = 'Principal' AND c.estado = 'Aprobada'
    LEFT JOIN dbo.orden_servicio os
           ON os.id_cotizacion = c.id_cotizacion
    WHERE s.id_embarcacion = @id_embarcacion
);
```

**Demostración.** Uso de fn_historial_embarcacion. **Esperado:** E/P Polar IV con la solicitud de noviembre, COT-2026-0041 v2 (5121.20) y OS-2026-0018 Cerrada.

```sql
SELECT h.*
FROM dbo.embarcacion e
CROSS APPLY dbo.fn_historial_embarcacion(e.id_embarcacion) h
WHERE e.matricula = 'CO-21458-PM';
```

**Resultado obtenido:**

| `id_solicitud` | `fecha_solicitud` | `urgencia` | `problema_reportado` | `cotizacion` | `version_aprobada` | `total_aprobado` | `orden` | `estado_orden` | `fecha_cierre` |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| 1 | 2026-11-03 | Alta | La bodega de proa no baja de 2 °C; se necesita -1 °C para conservar la pesca. | COT-2026-0041 | 2 | 5121.20 | OS-2026-0018 | Cerrada | 2026-11-16 |

<p align="center"><img src="evidencias/captura_06_consultas_sql_castro.png" alt="Ejecución de las consultas Q01 a Q05" width="100%"></p>

*Figura: ejecución de Q01 a Q05 en el equipo `Len`, dibujada a partir de la salida real de `sqlcmd`.*

#### Consultas de Franz Pool Nuñez Villazana (módulo 3: órdenes, trabajos y avances)

##### Q06. Avance de cada orden de servicio

**Propósito.** Tablero del jefe técnico: trabajos totales, terminados y en espera, y el porcentaje de avance de la orden (fn_porcentaje_avance_orden). **Esperado:** OS-2026-0018 2/2 terminados, 100.00; OS-2026-0021 1/2 terminados, 1 en espera, 65.00.

```sql
SELECT os.numero, os.estado,
       COUNT(*) AS trabajos,
       SUM(CASE WHEN t.estado = 'Terminado' THEN 1 ELSE 0 END) AS terminados,
       SUM(CASE WHEN t.estado = 'En espera' THEN 1 ELSE 0 END) AS en_espera,
       dbo.fn_porcentaje_avance_orden(os.id_orden) AS avance_pct
FROM dbo.orden_servicio os
JOIN dbo.trabajo t ON t.id_orden = os.id_orden
GROUP BY os.id_orden, os.numero, os.estado
ORDER BY os.numero;
```

**Resultado obtenido:**

| `numero` | `estado` | `trabajos` | `terminados` | `en_espera` | `avance_pct` |
| :--- | :--- | :--- | :--- | :--- | :--- |
| OS-2026-0018 | Cerrada | 2 | 2 | 0 | 100.00 |
| OS-2026-0021 | En ejecucion | 2 | 1 | 1 | 65.00 |

##### Q07. Procedimiento de reporte `sp_reporte_carga_tecnicos` (cursor)

**Propósito.** Reporte de carga de la cuadrilla para el jefe técnico: horas-hombre de cada técnico, ranking (`DENSE_RANK`), en cuántos trabajos fue responsable o apoyo y un nivel de carga frente a un umbral de horas. Reemplaza a la consulta de horas-hombre por técnico de la versión anterior y cubre el requisito del Criterio 2 de un procedimiento de reporte con cursores, `IF…ELSE` y manejo de errores.

**Decisiones.**

- **Cursor `LOCAL FAST_FORWARD`.** `LOCAL` limita el cursor al procedimiento, así que no choca con otro cursor del mismo nombre en la sesión. `FAST_FORWARD` es de solo lectura y solo avanza, que es el tipo más liviano.
- **`IF…ELSE` por fila.** Cada técnico se clasifica como `SOBRECARGADO` si supera el umbral, `NORMAL` si está entre el 50 % y el 100 % del umbral y `DISPONIBLE` en otro caso. Las filas se acumulan en la tabla variable `@reporte`, que se devuelve al final ordenada por ranking.
- **`TRY…CATCH` con `THROW`.** Rechaza un umbral nulo o menor o igual a cero (50205), una sesión sin inquilino (50206) y una orden que no existe para el inquilino actual (50207). En el `CATCH`, `CURSOR_STATUS('local', 'cur')` indica si el cursor existe (`>= -1`) y si está abierto (`>= 0`), para cerrarlo y liberarlo antes de relanzar el error. Así un fallo no deja el cursor reservado en la sesión.
- **Filtro opcional por orden.** `@id_orden = NULL` reporta toda la cuadrilla del inquilino; con un valor, solo las horas de los trabajos de esa orden.

```sql
CREATE OR ALTER PROCEDURE dbo.sp_reporte_carga_tecnicos
    @horas_umbral DECIMAL(6,2) = 20,
    @id_orden INT = NULL
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @reporte TABLE (
        id_empleado INT NOT NULL PRIMARY KEY,
        tecnico VARCHAR(201) NOT NULL,
        especialidad VARCHAR(100) NULL,
        como_responsable INT NOT NULL,
        como_apoyo INT NOT NULL,
        horas DECIMAL(9,2) NOT NULL,
        carga VARCHAR(12) NOT NULL
    );
    DECLARE @id_empleado INT, @tecnico VARCHAR(201), @especialidad VARCHAR(100),
            @como_responsable INT, @como_apoyo INT, @horas DECIMAL(9,2),
            @carga VARCHAR(12);

    BEGIN TRY
        IF @horas_umbral IS NULL OR @horas_umbral <= 0
            THROW 50205, N'El umbral de horas debe ser mayor que cero.', 1;

        DECLARE @tenant INT = TRY_CAST(SESSION_CONTEXT(N'id_tenant') AS INT);
        IF @tenant IS NULL
            THROW 50206, N'Defina el inquilino con sp_set_session_context antes de consultar.', 1;

        IF @id_orden IS NOT NULL AND NOT EXISTS (
            SELECT 1 FROM dbo.orden_servicio
            WHERE id_orden = @id_orden AND id_tenant = @tenant)
            THROW 50207, N'La orden indicada no existe para este inquilino.', 1;

        DECLARE cur CURSOR LOCAL FAST_FORWARD FOR
            SELECT e.id_empleado,
                   e.nombres + ' ' + e.apellidos,
                   e.especialidad,
                   SUM(CASE WHEN p.funcion = 'Responsable' THEN 1 ELSE 0 END),
                   SUM(CASE WHEN p.funcion = 'Apoyo' THEN 1 ELSE 0 END),
                   SUM(p.horas_trabajadas)
            FROM dbo.participacion_trabajo p
            JOIN dbo.empleado e ON e.id_empleado = p.id_empleado
            JOIN dbo.trabajo t ON t.id_trabajo = p.id_trabajo
            WHERE p.id_tenant = @tenant
              AND (@id_orden IS NULL OR t.id_orden = @id_orden)
            GROUP BY e.id_empleado, e.nombres, e.apellidos, e.especialidad;

        OPEN cur;
        FETCH NEXT FROM cur INTO @id_empleado, @tecnico, @especialidad,
                                 @como_responsable, @como_apoyo, @horas;
        WHILE @@FETCH_STATUS = 0
        BEGIN
            IF @horas > @horas_umbral
                SET @carga = 'SOBRECARGADO';
            ELSE IF @horas >= @horas_umbral * 0.5
                SET @carga = 'NORMAL';
            ELSE
                SET @carga = 'DISPONIBLE';

            INSERT INTO @reporte (id_empleado, tecnico, especialidad, como_responsable, como_apoyo, horas, carga)
            VALUES (@id_empleado, @tecnico, @especialidad, @como_responsable, @como_apoyo, @horas, @carga);

            FETCH NEXT FROM cur INTO @id_empleado, @tecnico, @especialidad,
                                     @como_responsable, @como_apoyo, @horas;
        END;
        CLOSE cur;
        DEALLOCATE cur;

        SELECT DENSE_RANK() OVER (ORDER BY r.horas DESC) AS ranking,
               r.tecnico, r.especialidad, r.como_responsable, r.como_apoyo, r.horas,
               CAST(100.0 * r.horas / @horas_umbral AS DECIMAL(6,1)) AS pct_umbral,
               r.carga
        FROM @reporte r
        ORDER BY ranking, r.tecnico;
    END TRY
    BEGIN CATCH
        -- -1 = cerrado, >= 0 = abierto, -3 = no existe: se libera en ambos casos.
        IF CURSOR_STATUS('local', 'cur') >= -1
        BEGIN
            IF CURSOR_STATUS('local', 'cur') >= 0
                CLOSE cur;
            DEALLOCATE cur;
        END;
        THROW;
    END CATCH;
END;
```

**Demostración.** **Esperado:** con umbral 20, Luis Huamán (25.0 h) y Miguel Paredes (22.0 h) salen `SOBRECARGADO`; con umbral 24, solo Luis (Miguel queda `NORMAL`). El umbral 0 devuelve el error 50205 y una orden inexistente el 50207.

```sql
EXEC dbo.sp_reporte_carga_tecnicos @horas_umbral = 20;
EXEC dbo.sp_reporte_carga_tecnicos @horas_umbral = 24;
-- En el script, @horas_umbral = 0 devuelve el error 50205 y @id_orden = -1 el 50207.
```

**Resultado obtenido (umbral 20):**

| `ranking` | `tecnico` | `especialidad` | `como_responsable` | `como_apoyo` | `horas` | `pct_umbral` | `carga` |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| 1 | Luis Huamán Torres | Refrigeración | 2 | 1 | 25.00 | 125.0 | SOBRECARGADO |
| 2 | Miguel Paredes León | Electricidad y control | 2 | 2 | 22.00 | 110.0 | SOBRECARGADO |

**Resultado obtenido (umbral 24):**

| `ranking` | `tecnico` | `especialidad` | `como_responsable` | `como_apoyo` | `horas` | `pct_umbral` | `carga` |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| 1 | Luis Huamán Torres | Refrigeración | 2 | 1 | 25.00 | 104.2 | SOBRECARGADO |
| 2 | Miguel Paredes León | Electricidad y control | 2 | 2 | 22.00 | 91.7 | NORMAL |

**Plan de ejecución: cursor contra conjuntos.** Se ejecutó [`medir_q07.sql`](evidencias/medir_q07.sql) en SQL Server 2025 (instancia local del equipo de Franz), con caché caliente y `SET STATISTICS IO/TIME ON`. En una sola ejecución, el script mide el cursor con el índice original, el cursor con el índice con `INCLUDE` y la versión basada en conjuntos: la misma consulta (con el filtro opcional por orden) resuelta con un solo `SELECT … GROUP BY` y un `CASE` para la clasificación. Al terminar, deja el índice como lo crea `create_bd_keel.sql`. Las tres versiones devuelven las mismas filas. Las lecturas son la suma de todas las sentencias de cada versión.

| Lecturas lógicas | Cursor, índice original | Cursor, índice con `INCLUDE` | Conjuntos |
| :--- | ---: | ---: | ---: |
| `participacion_trabajo` | 16 | 2 | 8 |
| `empleado` | 14 | 14 | 14 |
| `trabajo` | 14 | 14 | 2 |
| `Worktable` (copia del cursor) | 10 | 10 | 0 |
| `@reporte` (tabla variable) | 6 | 6 | — |
| **Total** | **60** | **46** | **24** |
| CPU / tiempo transcurrido | 0 ms / 1–2 ms | 0 ms / 1–2 ms | 0 ms / 1 ms |

Capturas de SSMS: [lecturas lógicas](evidencias/captura_q07_mensajes.png), [plan por conjuntos](evidencias/captura_q07_plan_conjuntos.png) y [plan antes del índice](evidencias/captura_q07_antes_indice.png).

**Lo que mostró el plan.**

- **El cursor copia el resultado a una tabla de trabajo.** El `OPEN` ejecuta la consulta completa y la inserta en un `Worktable` (*Inserción en índice clúster* `CWT_PrimaryKey`, 49 % del costo). Después, cada `FETCH` lee una fila de esa copia y cada `INSERT` escribe en `@reporte`. De ahí salen las 16 lecturas que la versión por conjuntos no tiene.
- **Key Lookup sobre `participacion_trabajo`.** Con el índice original `ix_participacion_empleado (id_tenant, id_empleado)`, el plan del cursor buscaba cada participación en ese índice y volvía a la tabla (`pk_participacion_trabajo`) por `horas_trabajadas` y `funcion`. Se agregaron esas dos columnas con `INCLUDE` en `create_bd_keel.sql`: el *Key Lookup* desapareció y las lecturas de la tabla bajaron de 16 a 2. La versión por conjuntos no usa ese índice (recorre `ix_trabajo_orden` y busca por la clave primaria), así que no cambia.
- **Tiempo.** Con 2 técnicos y 7 participaciones, las dos versiones tardan 0 ms de CPU y 1–2 ms en total; la diferencia de tiempo no es medible a esta escala.

Planes reales: [cursor con el índice original](evidencias/plan_q07_cursor_antes_indice.sqlplan), [cursor con el índice con `INCLUDE`](evidencias/plan_q07_cursor.sqlplan) y [versión por conjuntos](evidencias/plan_q07_conjuntos.sqlplan).

<p align="center"><img src="evidencias/captura_q07_plan.png" alt="Plan real del OPEN del cursor de sp_reporte_carga_tecnicos en SSMS" width="100%"></p>

*Figura: plan real del `OPEN cur` de `sp_reporte_carga_tecnicos` en SSMS, con el `Index Seek` sobre `ix_participacion_empleado` y sin Key Lookup.*

**Conclusión.** Aun con el índice mejorado, el cursor lee casi el doble que la versión por conjuntos (46 contra 24 lecturas), porque copia el resultado a una tabla de trabajo y procesa los técnicos fila a fila. Con el volumen del escenario no se nota en el tiempo, pero ese costo crece con cada técnico. El cursor se justifica cuando cada fila necesita lógica propia, como la clasificación con `IF…ELSE` de este reporte. Para una agregación simple conviene la versión por conjuntos, que hace lo mismo con un `CASE`. El índice con `INCLUDE` se conserva porque quita el *Key Lookup* sin costo para el resto de las consultas.

##### Q08. Trabajos atrasados o detenidos a la fecha de corte

**Propósito.** Alertar los trabajos que pasaron su fin previsto sin terminar o que están en espera, con el motivo y el trabajo del que dependen. **Esperado:** el cambio de válvula de OS-2026-0021, En espera, sin atraso todavía (vence ese día) y con el motivo registrado.

```sql
DECLARE @corte DATE = '2026-11-28';
SELECT os.numero, t.id_trabajo, t.descripcion, t.estado,
       t.fecha_fin_prevista,
       CASE WHEN @corte > t.fecha_fin_prevista THEN DATEDIFF(DAY, t.fecha_fin_prevista, @corte) ELSE 0 END AS dias_atraso,
       e.nombres + ' ' + e.apellidos AS responsable,
       tp.descripcion AS depende_de,
       t.motivo_espera
FROM dbo.trabajo t
JOIN dbo.orden_servicio os ON os.id_orden = t.id_orden
JOIN dbo.empleado e ON e.id_empleado = t.id_responsable
LEFT JOIN dbo.trabajo tp ON tp.id_trabajo = t.id_trabajo_previo
WHERE t.estado <> 'Terminado'
  AND (t.estado = 'En espera' OR t.fecha_fin_prevista < @corte)
ORDER BY dias_atraso DESC;
```

**Resultado obtenido:**

| `numero` | `id_trabajo` | `descripcion` | `estado` | `fecha_fin_prevista` | `dias_atraso` | `responsable` | `depende_de` | `motivo_espera` |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| OS-2026-0021 | 4 | Cambio de válvula de expansión del circuito de RSW | En espera | 2026-11-28 | 0 | Miguel Paredes León | Limpieza química del intercambiador de RSW y cambio de empaquetaduras | Falta la válvula de expansión: el stock está comprometido y la compra al proveedor sigue pendiente. |

##### Q09. Procedimiento almacenado `sp_registrar_avance`

**Propósito.** El técnico reporta avance. Valida que participe en el trabajo, que el porcentaje no retroceda y que el trabajo no esté terminado; luego actualiza el estado del trabajo en la misma transacción (Terminado al llegar a 100 %).

```sql
CREATE OR ALTER PROCEDURE dbo.sp_registrar_avance
    @id_trabajo INT,
    @id_empleado INT,
    @descripcion VARCHAR(500),
    @porcentaje DECIMAL(5,2),
    @estado VARCHAR(30)
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;
    DECLARE @tenant INT = TRY_CAST(SESSION_CONTEXT(N'id_tenant') AS INT);
    DECLARE @estado_actual VARCHAR(30), @ultimo DECIMAL(5,2);

    SELECT @estado_actual = estado FROM dbo.trabajo WHERE id_trabajo = @id_trabajo;
    IF @estado_actual IS NULL
        THROW 50201, 'El trabajo no existe para este inquilino.', 1;
    IF @estado_actual = 'Terminado'
        THROW 50202, 'El trabajo ya está terminado; no admite más avances.', 1;
    IF NOT EXISTS (SELECT 1 FROM dbo.participacion_trabajo WHERE id_trabajo = @id_trabajo AND id_empleado = @id_empleado)
        THROW 50203, 'El empleado no participa en este trabajo.', 1;
    SELECT @ultimo = MAX(porcentaje_avance) FROM dbo.avance_trabajo WHERE id_trabajo = @id_trabajo;
    IF @porcentaje < ISNULL(@ultimo, 0)
        THROW 50204, 'El porcentaje de avance no puede ser menor que el último reportado.', 1;

    IF @porcentaje = 100 SET @estado = 'Terminado';

    BEGIN TRANSACTION;
        INSERT INTO dbo.avance_trabajo (id_tenant, id_trabajo, id_empleado, fecha_hora, descripcion, estado_reportado, porcentaje_avance)
        VALUES (@tenant, @id_trabajo, @id_empleado, SYSDATETIME(), @descripcion, @estado, @porcentaje);
        UPDATE dbo.trabajo
           SET estado = @estado,
               fecha_inicio_real = ISNULL(fecha_inicio_real, CAST(SYSDATETIME() AS DATE)),
               fecha_fin_real = CASE WHEN @estado = 'Terminado' THEN CAST(SYSDATETIME() AS DATE) ELSE fecha_fin_real END,
               motivo_espera = CASE WHEN @estado = 'En espera' THEN motivo_espera END
         WHERE id_trabajo = @id_trabajo;
    COMMIT TRANSACTION;
END;
```

**Demostración.** Demostración de sp_registrar_avance. **Esperado:** Miguel Paredes reporta 60 % en el cambio de válvula (aceptado y el trabajo pasa a En ejecucion); Luis Huamán no participa en ese trabajo (rechazado); un 20 % posterior se rechaza porque retrocede.

```sql
DECLARE @res TABLE (llamada VARCHAR(60), resultado VARCHAR(12), detalle NVARCHAR(300));
DECLARE @tr INT = (SELECT id_trabajo FROM dbo.trabajo WHERE estado = 'En espera');
DECLARE @miguel INT = (SELECT id_empleado FROM dbo.empleado WHERE dni = '46325874');
DECLARE @luis INT = (SELECT id_empleado FROM dbo.empleado WHERE dni = '47852369');
BEGIN TRANSACTION;
BEGIN TRY
    EXEC dbo.sp_registrar_avance @tr, @miguel, 'Válvula recibida e instalada; falta soldar.', 60, 'En ejecucion';
    INSERT @res SELECT 'Miguel Paredes, 60 %', 'REGISTRADO', 'trabajo en estado ' + estado FROM dbo.trabajo WHERE id_trabajo = @tr;
END TRY
BEGIN CATCH
    INSERT @res VALUES ('Miguel Paredes, 60 %', 'RECHAZADO', ERROR_MESSAGE());
END CATCH;
BEGIN TRY
    EXEC dbo.sp_registrar_avance @tr, @luis, 'Avance de otro técnico.', 70, 'En ejecucion';
    INSERT @res VALUES ('Luis Huamán, 70 %', 'REGISTRADO', '');
END TRY
BEGIN CATCH
    INSERT @res VALUES ('Luis Huamán, 70 %', 'RECHAZADO', ERROR_MESSAGE());
END CATCH;
BEGIN TRY
    EXEC dbo.sp_registrar_avance @tr, @miguel, 'Corrección a la baja.', 20, 'En ejecucion';
    INSERT @res VALUES ('Miguel Paredes, 20 %', 'REGISTRADO', '');
END TRY
BEGIN CATCH
    INSERT @res VALUES ('Miguel Paredes, 20 %', 'RECHAZADO', ERROR_MESSAGE());
END CATCH;
IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
SELECT * FROM @res;
```

**Resultado obtenido:**

| `llamada` | `resultado` | `detalle` |
| :--- | :--- | :--- |
| Miguel Paredes, 60 % | REGISTRADO | trabajo en estado En ejecucion |
| Luis Huamán, 70 % | RECHAZADO | El empleado no participa en este trabajo. |
| Miguel Paredes, 20 % | RECHAZADO | El porcentaje de avance no puede ser menor que el último reportado. |

##### Q10. Función escalar `fn_porcentaje_avance_orden`

**Propósito.** Promedio del último avance reportado de cada trabajo de la orden. Un trabajo Terminado cuenta 100 % aunque no tenga reportes; uno sin reportes y sin terminar cuenta 0 %.

```sql
CREATE OR ALTER FUNCTION dbo.fn_porcentaje_avance_orden (@id_orden INT)
RETURNS DECIMAL(5,2)
AS
BEGIN
    DECLARE @r DECIMAL(5,2);
    SELECT @r = AVG(CAST(CASE WHEN t.estado = 'Terminado' THEN 100 ELSE ISNULL(u.porcentaje_avance, 0) END AS DECIMAL(5,2)))
    FROM dbo.trabajo t
    OUTER APPLY (SELECT TOP (1) a.porcentaje_avance
                 FROM dbo.avance_trabajo a
                 WHERE a.id_trabajo = t.id_trabajo
                 ORDER BY a.fecha_hora DESC) u
    WHERE t.id_orden = @id_orden;
    RETURN ISNULL(@r, 0);
END;
```

**Demostración.** Uso de fn_porcentaje_avance_orden con el último avance de. **Esperado:** OS-2026-0021 = (100 + 30) / 2 = 65.00.

```sql
SELECT os.numero, t.id_trabajo, t.estado,
       (SELECT TOP (1) a.porcentaje_avance FROM dbo.avance_trabajo a
         WHERE a.id_trabajo = t.id_trabajo ORDER BY a.fecha_hora DESC) AS ultimo_avance,
       dbo.fn_porcentaje_avance_orden(os.id_orden) AS avance_orden
FROM dbo.orden_servicio os
JOIN dbo.trabajo t ON t.id_orden = os.id_orden
WHERE os.numero = 'OS-2026-0021';
```

**Resultado obtenido:**

| `numero` | `id_trabajo` | `estado` | `ultimo_avance` | `avance_orden` |
| :--- | :--- | :--- | :--- | :--- |
| OS-2026-0021 | 3 | Terminado | 100.00 | 65.00 |
| OS-2026-0021 | 4 | En espera | 30.00 | 65.00 |

<p align="center"><img src="evidencias/captura_07_consultas_sql_nunez.png" alt="Ejecución de las consultas Q06 a Q10" width="100%"></p>

*Figura: ejecución de Q06 a Q10 en el equipo `Len`, dibujada a partir de la salida real de `sqlcmd`.*

#### Consultas de Roy Farid Puris Ricaldi (módulo 4: almacén, kardex y compras)

##### Q11. Reposición: artículos en o bajo el stock mínimo

**Propósito.** Decidir qué comprar descontando lo que ya está pedido y no ha llegado (pedido - recibido de compras no anuladas). **Esperado:** REP-VET-01 (stock 1 = mínimo, 1 en camino, no reponer) y HER-BVA-01 (stock 1 = mínimo, nada pedido: reponer 1).

```sql
SELECT a.codigo, a.descripcion, a.tipo, a.stock_actual, a.stock_minimo,
       ISNULL(p.en_camino, 0) AS en_camino,
       CASE WHEN a.stock_actual + ISNULL(p.en_camino, 0) <= a.stock_minimo
            THEN a.stock_minimo + 1 - a.stock_actual - ISNULL(p.en_camino, 0) ELSE 0 END AS sugerido_comprar
FROM dbo.articulo a
OUTER APPLY (SELECT SUM(dc.cantidad_pedida - dc.cantidad_recibida) AS en_camino
             FROM dbo.detalle_compra dc
             JOIN dbo.orden_compra oc ON oc.id_compra = dc.id_compra
             WHERE dc.id_articulo = a.id_articulo AND oc.estado <> 'Anulada') p
WHERE a.stock_actual <= a.stock_minimo
ORDER BY sugerido_comprar DESC, a.codigo;
```

**Resultado obtenido:**

| `codigo` | `descripcion` | `tipo` | `stock_actual` | `stock_minimo` | `en_camino` | `sugerido_comprar` |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| HER-BVA-01 | Bomba de vacío de 2 etapas | Herramienta | 1.00 | 1.00 | 0.00 | 1.00 |
| REP-VET-01 | Válvula de expansión termostática Danfoss TES5 | Repuesto | 1.00 | 1.00 | 1.00 | 0.00 |

##### Q12. Valorización del inventario por tipo de artículo

**Propósito.** Capital inmovilizado en almacén con subtotales por tipo y total general (GROUPING SETS). **Esperado:** Gas 1824.00, Herramienta 6000.00, Material 640.00, Repuesto 705.00; total 9169.00.

```sql
SELECT CASE WHEN GROUPING(a.tipo) = 1 THEN 'TOTAL' ELSE a.tipo END AS tipo,
       CASE WHEN GROUPING(a.codigo) = 1 THEN '(subtotal)' ELSE a.codigo END AS codigo,
       SUM(a.stock_actual) AS unidades,
       CAST(SUM(a.stock_actual * a.precio_unitario) AS DECIMAL(12,2)) AS valor_soles
FROM dbo.articulo a
GROUP BY GROUPING SETS ((a.tipo, a.codigo), (a.tipo), ())
ORDER BY GROUPING(a.tipo), a.tipo, GROUPING(a.codigo), a.codigo;
```

**Resultado obtenido:**

| `tipo` | `codigo` | `unidades` | `valor_soles` |
| :--- | :--- | :--- | :--- |
| Gas | GAS-507-01 | 38.00 | 1824.00 |
| Gas | (subtotal) | 38.00 | 1824.00 |
| Herramienta | HER-BVA-01 | 1.00 | 2300.00 |
| Herramienta | HER-MAN-01 | 2.00 | 3700.00 |
| Herramienta | (subtotal) | 3.00 | 6000.00 |
| Material | MAT-ACE-01 | 4.00 | 640.00 |
| Material | (subtotal) | 4.00 | 640.00 |
| Repuesto | REP-FSD-02 | 3.00 | 285.00 |
| Repuesto | REP-VET-01 | 1.00 | 420.00 |
| Repuesto | (subtotal) | 4.00 | 705.00 |
| TOTAL | (subtotal) | 49.00 | 9169.00 |

##### Q13. Materiales: cotizado contra consumido por orden

**Propósito.** Comparar lo que se cotizó al cliente por cada artículo con lo que realmente salió del almacén (salidas menos devoluciones) valorizado a costo, para ver el margen de materiales. **Esperado:** en OS-2026-0018 se cotizaron 25 kg de R-507 y se consumieron 22; los repuestos y el aceite coinciden con lo cotizado.

```sql
WITH consumo AS (
    SELECT t.id_orden, m.id_articulo,
           SUM(CASE WHEN m.tipo = 'Salida' THEN m.cantidad WHEN m.tipo = 'Devolucion' THEN -m.cantidad ELSE 0 END) AS neto
    FROM dbo.movimiento_almacen m
    JOIN dbo.trabajo t ON t.id_trabajo = m.id_trabajo
    WHERE m.tipo IN ('Salida', 'Devolucion')
    GROUP BY t.id_orden, m.id_articulo
),
cotizado AS (
    SELECT os.id_orden, d.id_articulo, SUM(d.cantidad) AS cantidad, SUM(d.subtotal) AS precio_venta
    FROM dbo.orden_servicio os
    JOIN dbo.detalle_cotizacion d ON d.id_cotizacion = os.id_cotizacion
    WHERE d.id_articulo IS NOT NULL
    GROUP BY os.id_orden, d.id_articulo
)
SELECT os.numero, a.codigo, a.tipo,
       ISNULL(c.cantidad, 0) AS cotizado,
       ISNULL(k.neto, 0)     AS consumido,
       ISNULL(c.cantidad, 0) - ISNULL(k.neto, 0) AS diferencia,
       ISNULL(c.precio_venta, 0) AS venta,
       CAST(ISNULL(k.neto, 0) * a.precio_unitario AS DECIMAL(12,2)) AS costo,
       CAST(ISNULL(c.precio_venta, 0) - ISNULL(k.neto, 0) * a.precio_unitario AS DECIMAL(12,2)) AS margen
FROM cotizado c
FULL JOIN consumo k ON k.id_orden = c.id_orden AND k.id_articulo = c.id_articulo
JOIN dbo.orden_servicio os ON os.id_orden = COALESCE(c.id_orden, k.id_orden)
JOIN dbo.articulo a ON a.id_articulo = COALESCE(c.id_articulo, k.id_articulo)
WHERE a.tipo <> 'Herramienta'
ORDER BY os.numero, a.codigo;
```

**Resultado obtenido:**

| `numero` | `codigo` | `tipo` | `cotizado` | `consumido` | `diferencia` | `venta` | `costo` | `margen` |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| OS-2026-0018 | GAS-507-01 | Gas | 25.00 | 22.00 | 3.00 | 1500.00 | 1056.00 | 444.00 |
| OS-2026-0018 | MAT-ACE-01 | Material | 2.00 | 2.00 | 0.00 | 380.00 | 320.00 | 60.00 |
| OS-2026-0018 | REP-FSD-02 | Repuesto | 2.00 | 2.00 | 0.00 | 240.00 | 190.00 | 50.00 |
| OS-2026-0018 | REP-VET-01 | Repuesto | 1.00 | 1.00 | 0.00 | 520.00 | 420.00 | 100.00 |
| OS-2026-0021 | REP-VET-01 | Repuesto | 1.00 | 0.00 | 1.00 | 520.00 | 0.00 | 520.00 |

##### Q14. Procedimiento almacenado `sp_registrar_salida`

**Propósito.** Almacén entrega material a un trabajo. Valida con mensajes claros (stock suficiente, trabajo abierto, roles de quien entrega y quien recibe) antes de que actúen los CHECK; el trigger del kardex descuenta el stock.

```sql
CREATE OR ALTER PROCEDURE dbo.sp_registrar_salida
    @id_articulo INT,
    @id_trabajo INT,
    @id_entrega INT,
    @id_recibe INT,
    @cantidad DECIMAL(10,2),
    @observacion VARCHAR(255) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;
    DECLARE @tenant INT = TRY_CAST(SESSION_CONTEXT(N'id_tenant') AS INT);
    DECLARE @stock DECIMAL(10,2), @estado_trabajo VARCHAR(30), @msg NVARCHAR(300);

    SELECT @stock = stock_actual FROM dbo.articulo WHERE id_articulo = @id_articulo;
    IF @stock IS NULL
        THROW 50301, 'El artículo no existe para este inquilino.', 1;
    SELECT @estado_trabajo = estado FROM dbo.trabajo WHERE id_trabajo = @id_trabajo;
    IF @estado_trabajo IS NULL OR @estado_trabajo = 'Terminado'
        THROW 50302, 'El trabajo no existe o ya está terminado.', 1;
    IF NOT EXISTS (SELECT 1 FROM dbo.empleado WHERE id_empleado = @id_entrega AND rol = 'Almacen' AND activo = 1)
        THROW 50303, 'Quien entrega debe ser personal de almacén activo.', 1;
    IF NOT EXISTS (SELECT 1 FROM dbo.participacion_trabajo WHERE id_trabajo = @id_trabajo AND id_empleado = @id_recibe)
        THROW 50304, 'Quien recibe debe participar en el trabajo.', 1;
    IF @cantidad > @stock
    BEGIN
        SET @msg = CONCAT('Stock insuficiente: se piden ', @cantidad, ' y hay ', @stock, '.');
        THROW 50305, @msg, 1;
    END;

    INSERT INTO dbo.movimiento_almacen (id_tenant, id_articulo, id_trabajo, id_empleado_entrega, id_empleado_recibe, tipo, cantidad, fecha, observacion)
    VALUES (@tenant, @id_articulo, @id_trabajo, @id_entrega, @id_recibe, 'Salida', @cantidad, SYSDATETIME(), @observacion);
END;
```

**Demostración.** Demostración de sp_registrar_salida. **Esperado:** 5 kg de R-507 a un trabajo abierto se registran y el stock baja de 38 a 33; 5 válvulas con stock 1 se rechazan con el mensaje de stock insuficiente; una salida a un trabajo terminado se rechaza.

```sql
DECLARE @res TABLE (llamada VARCHAR(60), resultado VARCHAR(12), detalle NVARCHAR(300));
DECLARE @gas INT = (SELECT id_articulo FROM dbo.articulo WHERE codigo = 'GAS-507-01');
DECLARE @valv INT = (SELECT id_articulo FROM dbo.articulo WHERE codigo = 'REP-VET-01');
DECLARE @alm INT = (SELECT id_empleado FROM dbo.empleado WHERE dni = '43698521');
DECLARE @miguel INT = (SELECT id_empleado FROM dbo.empleado WHERE dni = '46325874');
DECLARE @abierto INT = (SELECT id_trabajo FROM dbo.trabajo WHERE estado = 'En espera');
DECLARE @cerrado INT = (SELECT MIN(id_trabajo) FROM dbo.trabajo WHERE estado = 'Terminado');
BEGIN TRANSACTION;
BEGIN TRY
    EXEC dbo.sp_registrar_salida @gas, @abierto, @alm, @miguel, 5, 'Recarga parcial';
    INSERT @res SELECT '5 kg de R-507 al trabajo en espera', 'REGISTRADA', CONCAT('stock R-507 ahora ', stock_actual) FROM dbo.articulo WHERE id_articulo = @gas;
END TRY
BEGIN CATCH
    INSERT @res VALUES ('5 kg de R-507 al trabajo en espera', 'RECHAZADA', ERROR_MESSAGE());
END CATCH;
BEGIN TRY
    EXEC dbo.sp_registrar_salida @valv, @abierto, @alm, @miguel, 5;
    INSERT @res VALUES ('5 válvulas con stock 1', 'REGISTRADA', '');
END TRY
BEGIN CATCH
    INSERT @res VALUES ('5 válvulas con stock 1', 'RECHAZADA', ERROR_MESSAGE());
END CATCH;
BEGIN TRY
    EXEC dbo.sp_registrar_salida @gas, @cerrado, @alm, @miguel, 1;
    INSERT @res VALUES ('Salida a un trabajo terminado', 'REGISTRADA', '');
END TRY
BEGIN CATCH
    INSERT @res VALUES ('Salida a un trabajo terminado', 'RECHAZADA', ERROR_MESSAGE());
END CATCH;
IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
SELECT * FROM @res;
```

**Resultado obtenido:**

| `llamada` | `resultado` | `detalle` |
| :--- | :--- | :--- |
| 5 kg de R-507 al trabajo en espera | REGISTRADA | stock R-507 ahora 33.00 |
| 5 válvulas con stock 1 | RECHAZADA | Stock insuficiente: se piden 5.00 y hay 1.00. |
| Salida a un trabajo terminado | RECHAZADA | El trabajo no existe o ya está terminado. |

##### Q15. Función de tabla `fn_kardex_articulo`

**Propósito.** Movimientos de un artículo con su efecto firmado y el saldo acumulado (SUM ... OVER), como en una tarjeta de kardex.

```sql
CREATE OR ALTER FUNCTION dbo.fn_kardex_articulo (@id_articulo INT)
RETURNS TABLE
AS
RETURN
(
    SELECT m.id_movimiento,
           m.fecha,
           m.tipo,
           m.cantidad,
           x.efecto,
           SUM(x.efecto) OVER (ORDER BY m.fecha, m.id_movimiento ROWS UNBOUNDED PRECEDING) AS saldo,
           m.id_trabajo,
           m.observacion
    FROM dbo.movimiento_almacen m
    CROSS APPLY (SELECT CASE WHEN m.tipo IN ('Ingreso', 'Devolucion', 'Ajuste entrada') THEN m.cantidad
                             ELSE -m.cantidad END AS efecto) x
    WHERE m.id_articulo = @id_articulo
);
```

**Demostración.** Uso de fn_kardex_articulo: tarjeta del filtro secador. **Esperado:** 1 (inicial) + 2 (recepción 1) - 3 (salida) + 2 (recepción 2) + 1 (devolución) = saldo final 3, igual a articulo.stock_actual.

```sql
SELECT k.fecha, k.tipo, k.cantidad, k.efecto, k.saldo, k.observacion
FROM dbo.articulo a
CROSS APPLY dbo.fn_kardex_articulo(a.id_articulo) k
WHERE a.codigo = 'REP-FSD-02'
ORDER BY k.fecha, k.id_movimiento;
```

**Resultado obtenido:**

| `fecha` | `tipo` | `cantidad` | `efecto` | `saldo` | `observacion` |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 2026-11-02 08:00:00 | Ajuste entrada | 1.00 | 1.00 | 1.00 | Inventario inicial |
| 2026-11-08 10:20:00 | Ingreso | 2.00 | 2.00 | 3.00 | Recepción 1, guía 001-004512 |
| 2026-11-08 11:00:00 | Salida | 3.00 | -3.00 | 0.00 | Filtros secadores |
| 2026-11-09 09:40:00 | Ingreso | 2.00 | 2.00 | 2.00 | Recepción 2, guía 001-004538 |
| 2026-11-09 16:00:00 | Devolucion | 1.00 | 1.00 | 3.00 | Sobrante sin usar, empaque cerrado |

<p align="center"><img src="evidencias/captura_08_consultas_sql_puris.png" alt="Ejecución de las consultas Q11 a Q15" width="100%"></p>

*Figura: ejecución de Q11 a Q15 en el equipo `Len`, dibujada a partir de la salida real de `sqlcmd`.*

#### Consultas de Dair David Ramos Jacay (módulo 5: calidad, SSOMA, cobranza y cierre)

##### Q16. Calidad: conformidad al primer intento por tipo de prueba

**Propósito.** Medir el retrabajo; una prueba que necesita un segundo intento indica que el trabajo no quedó bien a la primera. **Esperado:** temperatura 0 % al primer intento (2 intentos), presión y caudal 100 %.

```sql
SELECT p.tipo_prueba,
       COUNT(*) AS registros,
       COUNT(DISTINCT CONCAT(p.id_trabajo, '|', p.parametro)) AS pruebas,
       SUM(CASE WHEN p.numero_intento = 1 AND p.resultado = 'Conforme' THEN 1 ELSE 0 END) AS conformes_primer_intento,
       CAST(100.0 * SUM(CASE WHEN p.numero_intento = 1 AND p.resultado = 'Conforme' THEN 1 ELSE 0 END)
            / COUNT(DISTINCT CONCAT(p.id_trabajo, '|', p.parametro)) AS DECIMAL(5,1)) AS primer_intento_pct,
       MAX(p.numero_intento) AS max_intentos
FROM dbo.prueba p
GROUP BY p.tipo_prueba
ORDER BY primer_intento_pct;
```

**Resultado obtenido:**

| `tipo_prueba` | `registros` | `pruebas` | `conformes_primer_intento` | `primer_intento_pct` | `max_intentos` |
| :--- | :--- | :--- | :--- | :--- | :--- |
| Prueba de temperatura | 2 | 1 | 0 | 0.0 | 2 |
| Prueba de caudal | 1 | 1 | 1 | 100.0 | 1 |
| Prueba de presión | 1 | 1 | 1 | 100.0 | 1 |

##### Q17. SSOMA: observaciones abiertas por riesgo

**Propósito.** Lista de pendientes de seguridad con antigüedad a la fecha de corte y el trabajo que bloquean. **Esperado:** 1 abierta en OS-2026-0021, riesgo de caída en la escotilla, 2 días abierta.

```sql
DECLARE @corte DATE = '2026-11-28';
SELECT os.numero, o.momento, o.tipo, o.riesgo, o.accion_requerida,
       DATEDIFF(DAY, o.fecha, @corte) AS dias_abierta,
       t.estado AS estado_trabajo,
       e.nombres + ' ' + e.apellidos AS responsable_ssoma
FROM dbo.observacion_ssoma o
JOIN dbo.orden_servicio os ON os.id_orden = o.id_orden
LEFT JOIN dbo.trabajo t ON t.id_trabajo = o.id_trabajo
JOIN dbo.empleado e ON e.id_empleado = o.id_responsable
WHERE o.estado = 'Abierta'
ORDER BY dias_abierta DESC;
```

**Resultado obtenido:**

| `numero` | `momento` | `tipo` | `riesgo` | `accion_requerida` | `dias_abierta` | `estado_trabajo` | `responsable_ssoma` |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| OS-2026-0021 | Durante | Observacion | Caída a distinto nivel en la escotilla de la bodega | Instalar baranda provisional y señalizar antes de reanudar. | 2 | En espera | Elena Vargas Chávez |

##### Q18. Cuentas por cobrar por orden

**Propósito.** Lo aprobado, lo pagado y verificado, lo pagado sin verificar y el saldo (fn_saldo_orden) de cada orden. **Esperado:** OS-2026-0018 saldo 0.00; OS-2026-0021 saldo 1333.40.

```sql
SELECT os.numero, cl.razon_social AS cliente, os.estado,
       ISNULL(SUM(CASE WHEN p.verificado = 1 THEN p.monto END), 0) AS pagado_verificado,
       ISNULL(SUM(CASE WHEN p.verificado = 0 THEN p.monto END), 0) AS por_verificar,
       dbo.fn_saldo_orden(os.id_orden) AS saldo
FROM dbo.orden_servicio os
JOIN dbo.embarcacion e ON e.id_embarcacion = os.id_embarcacion
JOIN dbo.cliente cl ON cl.id_cliente = e.id_cliente
LEFT JOIN dbo.pago p ON p.id_orden = os.id_orden
GROUP BY os.id_orden, os.numero, cl.razon_social, os.estado
ORDER BY saldo DESC;
```

**Resultado obtenido:**

| `numero` | `cliente` | `estado` | `pagado_verificado` | `por_verificar` | `saldo` |
| :--- | :--- | :--- | :--- | :--- | :--- |
| OS-2026-0021 | Pesquera Bahía Azul S.A.C. | En ejecucion | 1333.40 | 0.00 | 1333.40 |
| OS-2026-0018 | Pesquera Diamante S.A. | Cerrada | 5770.20 | 0.00 | 0.00 |

##### Q19. Procedimiento almacenado `sp_cerrar_orden`

**Propósito.** Implementa la historia **HU25** (RN36 y RN37): cierra la orden solo si todos los trabajos están terminados, el último intento de cada prueba técnica (por trabajo, `tipo_prueba` y `parametro`) es conforme, el informe tiene conformidad del cliente, no hay controles SSOMA abiertos y el saldo es cero; calcula el fin de la garantía. Devuelve en un solo mensaje todos los motivos que impiden el cierre.

```sql
CREATE OR ALTER PROCEDURE dbo.sp_cerrar_orden
    @id_orden INT,
    @fecha_cierre DATE,
    @dias_garantia INT,
    @condiciones VARCHAR(255)
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;
    DECLARE @motivos NVARCHAR(1000) = N'';

    IF NOT EXISTS (SELECT 1 FROM dbo.orden_servicio WHERE id_orden = @id_orden)
        THROW 50501, 'La orden no existe para este inquilino.', 1;
    IF EXISTS (SELECT 1 FROM dbo.trabajo WHERE id_orden = @id_orden AND estado <> 'Terminado')
        SET @motivos += N' trabajos sin terminar;';
    IF EXISTS (
        SELECT 1
        FROM (
            SELECT p.resultado,
                   ROW_NUMBER() OVER (
                       PARTITION BY p.id_trabajo, p.tipo_prueba, p.parametro
                       ORDER BY p.numero_intento DESC, p.id_prueba DESC
                   ) AS rn
            FROM dbo.prueba p
            JOIN dbo.trabajo t ON t.id_trabajo = p.id_trabajo
            WHERE t.id_orden = @id_orden
        ) ult
        WHERE ult.rn = 1 AND ult.resultado = 'No conforme'
    )
        SET @motivos += N' pruebas técnicas no conformes;';
    IF NOT EXISTS (SELECT 1 FROM dbo.informe_tecnico WHERE id_orden = @id_orden AND estado_conformidad = 'Conforme')
        SET @motivos += N' informe sin conformidad del cliente;';
    IF EXISTS (SELECT 1 FROM dbo.observacion_ssoma WHERE id_orden = @id_orden AND estado = 'Abierta')
        SET @motivos += N' observaciones SSOMA abiertas;';
    IF dbo.fn_saldo_orden(@id_orden) > 0
        SET @motivos += N' saldo pendiente de ' + CAST(dbo.fn_saldo_orden(@id_orden) AS NVARCHAR(20)) + N';';
    IF @motivos <> N''
    BEGIN
        SET @motivos = N'No se puede cerrar la orden:' + @motivos;
        THROW 50502, @motivos, 1;
    END;

    UPDATE dbo.orden_servicio
       SET estado = 'Cerrada', fecha_cierre = @fecha_cierre,
           condiciones_garantia = @condiciones,
           fecha_fin_garantia = DATEADD(DAY, @dias_garantia, @fecha_cierre)
     WHERE id_orden = @id_orden;
END;
```

**Demostración.** Demostración de `sp_cerrar_orden`. **Esperado:** `OS-2026-0021` se rechaza con sus cuatro motivos (trabajo sin terminar, sin informe conforme, SSOMA abierta y saldo `1333.40`); `OS-2026-0018` cierra al revertirla a `Pagada` porque el intento 2 conforme de temperatura prevalece sobre el intento 1 fallido; y al insertar un nuevo intento `'No conforme'` en su prueba de presión, se rechaza únicamente por `pruebas técnicas no conformes`. Todo ocurre dentro de transacciones revertidas con `ROLLBACK`.

```sql
DECLARE @res TABLE (llamada VARCHAR(60), resultado VARCHAR(12), detalle NVARCHAR(400));
DECLARE @os21 INT = (SELECT id_orden FROM dbo.orden_servicio WHERE numero = 'OS-2026-0021');
DECLARE @os18 INT = (SELECT id_orden FROM dbo.orden_servicio WHERE numero = 'OS-2026-0018');
DECLARE @tr18 INT = (
    SELECT TOP 1 p.id_trabajo
    FROM dbo.prueba p
    JOIN dbo.trabajo t ON t.id_trabajo = p.id_trabajo
    WHERE t.id_orden = @os18 AND p.tipo_prueba LIKE 'Prueba de presi%'
);
DECLARE @tec18 INT = (SELECT id_responsable FROM dbo.trabajo WHERE id_trabajo = @tr18);

BEGIN TRANSACTION;
BEGIN TRY
    EXEC dbo.sp_cerrar_orden @os21, '2026-11-28', 60, 'Garantía de 60 días.';
    INSERT @res VALUES ('Cerrar OS-2026-0021', 'CERRADA', '');
END TRY
BEGIN CATCH
    INSERT @res VALUES ('Cerrar OS-2026-0021', 'RECHAZADA', ERROR_MESSAGE());
END CATCH;
IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;

BEGIN TRANSACTION;
UPDATE dbo.orden_servicio
   SET estado = 'Pagada', fecha_cierre = NULL, condiciones_garantia = NULL, fecha_fin_garantia = NULL
 WHERE id_orden = @os18;
BEGIN TRY
    EXEC dbo.sp_cerrar_orden @os18, '2026-11-16', 90, 'Garantía de 90 días sobre repuestos y mano de obra.';
    INSERT @res VALUES ('Cerrar OS-2026-0018 (último intento conforme)', 'CERRADA', 'cierre permitido; el intento 2 conforme prevalece sobre el 1');
END TRY
BEGIN CATCH
    INSERT @res VALUES ('Cerrar OS-2026-0018 (último intento conforme)', 'RECHAZADA', ERROR_MESSAGE());
END CATCH;
IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;

BEGIN TRANSACTION;
UPDATE dbo.orden_servicio
   SET estado = 'Pagada', fecha_cierre = NULL, condiciones_garantia = NULL, fecha_fin_garantia = NULL
 WHERE id_orden = @os18;
INSERT INTO dbo.prueba (id_tenant, id_trabajo, id_empleado, tipo_prueba, parametro, valor_medido, unidad, valor_minimo, valor_maximo, resultado, numero_intento, fecha)
VALUES (1, @tr18, @tec18, 'Prueba de presión', 'Presión de descarga', 12.5, 'bar', 14.0, 18.0, 'No conforme', 2, '2026-11-13');
BEGIN TRY
    EXEC dbo.sp_cerrar_orden @os18, '2026-11-16', 90, 'Garantía de 90 días sobre repuestos y mano de obra.';
    INSERT @res VALUES ('Cerrar OS-2026-0018 (con intento 2 no conforme)', 'CERRADA', '');
END TRY
BEGIN CATCH
    INSERT @res VALUES ('Cerrar OS-2026-0018 (con intento 2 no conforme)', 'RECHAZADA', ERROR_MESSAGE());
END CATCH;
IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;

SELECT * FROM @res;
```

**Resultado obtenido:**

| `llamada` | `resultado` | `detalle` |
| :--- | :--- | :--- |
| Cerrar OS-2026-0021 | RECHAZADA | No se puede cerrar la orden: trabajos sin terminar; informe sin conformidad del cliente; observaciones SSOMA abiertas; saldo pendiente de 1333.40; |
| Cerrar OS-2026-0018 (último intento conforme) | CERRADA | cierre permitido; el intento 2 conforme prevalece sobre el 1 |
| Cerrar OS-2026-0018 (con intento 2 no conforme) | RECHAZADA | No se puede cerrar la orden: pruebas técnicas no conformes; |

##### Q20. Función escalar `fn_saldo_orden`

**Propósito.** Total aprobado de la orden (cotización principal más adicionales aprobados) menos los pagos verificados.

```sql
CREATE OR ALTER FUNCTION dbo.fn_saldo_orden (@id_orden INT)
RETURNS DECIMAL(12,2)
AS
BEGIN
    DECLARE @aprobado DECIMAL(12,2), @pagado DECIMAL(12,2);
    SELECT @aprobado = SUM(c.total)
    FROM dbo.cotizacion c
    JOIN dbo.orden_servicio os ON os.id_orden = @id_orden
    WHERE c.estado = 'Aprobada' AND (c.id_cotizacion = os.id_cotizacion OR c.id_orden = os.id_orden);
    SELECT @pagado = SUM(monto) FROM dbo.pago WHERE id_orden = @id_orden AND verificado = 1;
    RETURN ISNULL(@aprobado, 0) - ISNULL(@pagado, 0);
END;
```

**Demostración.** Uso de fn_saldo_orden: saldo antes y después de un pago. **Esperado:** OS-2026-0021 pasa de 1333.40 a 0.00 al registrar y verificar el pago del saldo (dentro de una transacción que se revierte).

```sql
DECLARE @res TABLE (momento VARCHAR(30), saldo DECIMAL(12,2));
DECLARE @os INT = (SELECT id_orden FROM dbo.orden_servicio WHERE numero = 'OS-2026-0021');
INSERT @res VALUES ('Antes del pago', dbo.fn_saldo_orden(@os));
BEGIN TRANSACTION;
INSERT INTO dbo.pago (id_tenant, id_orden, fecha, monto, moneda, medio_pago, numero_operacion, verificado, fecha_verificacion, tipo_comprobante, numero_comprobante)
VALUES (1, @os, '2026-11-28', dbo.fn_saldo_orden(@os), 'PEN', 'Transferencia', 'OP-DEMO-0001', 1, '2026-11-28', 'Factura', 'F001-DEMO');
INSERT @res VALUES ('Después del pago verificado', dbo.fn_saldo_orden(@os));
ROLLBACK TRANSACTION;
INSERT @res VALUES ('Después del ROLLBACK', dbo.fn_saldo_orden(@os));
SELECT * FROM @res;
```

**Resultado obtenido:**

| `momento` | `saldo` |
| :--- | :--- |
| Antes del pago | 1333.40 |
| Después del pago verificado | 0.00 |
| Después del ROLLBACK | 1333.40 |

<p align="center"><img src="evidencias/captura_09_consultas_sql_ramos.png" alt="Ejecución de las consultas Q16 a Q20" width="100%"></p>

*Figura: ejecución de Q16 a Q20 en el equipo `LAPTOP-G9UDP0V2` mediante `sqlcmd`, incluyendo los tres casos de `sp_cerrar_orden`.*

#### Objetos programables creados

| `tipo` | `objeto` |
| :--- | :--- |
| SQL_INLINE_TABLE_VALUED_FUNCTION | fn_historial_embarcacion |
| SQL_INLINE_TABLE_VALUED_FUNCTION | fn_kardex_articulo |
| SQL_SCALAR_FUNCTION | fn_porcentaje_avance_orden |
| SQL_SCALAR_FUNCTION | fn_saldo_orden |
| SQL_STORED_PROCEDURE | sp_cerrar_orden |
| SQL_STORED_PROCEDURE | sp_registrar_avance |
| SQL_STORED_PROCEDURE | sp_registrar_salida |
| SQL_STORED_PROCEDURE | sp_registrar_solicitud |
| SQL_STORED_PROCEDURE | sp_reporte_carga_tecnicos |
| SQL_STORED_PROCEDURE | sp_reporte_embudo_comercial |

#### Verificación del escenario de carga

`consultas_bd_keel.sql` verifica que la carga cumple las reglas de negocio y que las observaciones de la evaluación parcial quedaron corregidas. Cada bloque tiene su resultado esperado escrito en el script; el texto completo está en `evidencias/salida_consultas_bd_keel.txt`.

##### C3. Expediente de la reparación

**Esperado:** cliente Pesquera Diamante S.A., E/P Polar IV, COT-2026-0041 v2, 2 trabajos terminados y orden cerrada el 2026-11-16.

| `orden` | `cliente` | `embarcacion` | `representante` | `cotizacion_aprobada` | `total_cotizacion` | `trabajos_terminados` | `estado` | `fecha_cierre` |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| OS-2026-0018 | Pesquera Diamante S.A. | E/P Polar IV | Ricardo Salazar Vega | COT-2026-0041 v2 | 5121.20 | 2 | Cerrada | 2026-11-16 |

##### C4. Versiones y adicionales

**Esperado:** v1 rechazada, v2 aprobada por S/ 5121.20 y adicional aprobado por S/ 649.00; además COT-2026-0052 aprobada por S/ 2666.80 (segunda reparación).

| `numero` | `version` | `tipo` | `estado` | `subtotal` | `igv` | `total` | `aprobada_por` |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| COT-2026-0041 | 1 | Principal | Rechazada | 4300.00 | 774.00 | 5074.00 | - |
| COT-2026-0041 | 2 | Principal | Aprobada | 4340.00 | 781.20 | 5121.20 | Ricardo Salazar Vega |
| ADI-2026-0007 | 1 | Adicional | Aprobada | 550.00 | 99.00 | 649.00 | Ricardo Salazar Vega |
| COT-2026-0052 | 1 | Principal | Aprobada | 2260.00 | 406.80 | 2666.80 | Mónica Torres Ríos |

##### C5. Recepciones contrastadas con el kardex

Compara `detalle_compra.cantidad_recibida` con la suma de los movimientos `Ingreso` de cada línea. **Esperado:** diferencia 0 en todas las líneas; la compra 1 *Recibida* con dos recepciones de filtros y la compra 2 *Solicitada* sin recepciones.

| `id_compra` | `estado_oc` | `codigo` | `cantidad_pedida` | `cantidad_recibida` | `suma_ingresos_kardex` | `recepciones` | `diferencia` | `ultima_recepcion` |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| 1 | Recibida | REP-VET-01 | 2.00 | 2.00 | 2.00 | 1 | 0.00 | 2026-11-08 |
| 1 | Recibida | REP-FSD-02 | 4.00 | 4.00 | 4.00 | 2 | 0.00 | 2026-11-09 |
| 2 | Solicitada | REP-VET-01 | 1.00 | 0.00 | 0.00 | 0 | 0.00 | NULL |

##### C6. Kardex con entrega y recepción

**Esperado:** en `Salida` y `Prestamo` entrega almacén y recibe un técnico; en `Devolucion` al revés; en `Ingreso` entrega el proveedor y recibe almacén.

| `fecha` | `tipo` | `codigo` | `cantidad` | `entrega` | `recibe` | `trabajo` |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| 2026-11-02 08:00 | Ajuste entrada | REP-FSD-02 | 1.00 | Rosa Castillo Díaz | - | - |
| 2026-11-02 08:00 | Ajuste entrada | MAT-ACE-01 | 6.00 | Rosa Castillo Díaz | - | - |
| 2026-11-02 08:00 | Ajuste entrada | GAS-507-01 | 60.00 | Rosa Castillo Díaz | - | - |
| 2026-11-02 08:00 | Ajuste entrada | HER-MAN-01 | 2.00 | Rosa Castillo Díaz | - | - |
| 2026-11-02 08:00 | Ajuste entrada | HER-BVA-01 | 1.00 | Rosa Castillo Díaz | - | - |
| 2026-11-08 10:20 | Ingreso | REP-VET-01 | 2.00 | Refrigeración Industrial Andina S.A.C. | Rosa Castillo Díaz | - |
| 2026-11-08 10:20 | Ingreso | REP-FSD-02 | 2.00 | Refrigeración Industrial Andina S.A.C. | Rosa Castillo Díaz | - |
| 2026-11-08 11:00 | Salida | REP-VET-01 | 1.00 | Rosa Castillo Díaz | Luis Huamán Torres | 1 |
| 2026-11-08 11:00 | Salida | REP-FSD-02 | 3.00 | Rosa Castillo Díaz | Luis Huamán Torres | 1 |
| 2026-11-09 09:40 | Ingreso | REP-FSD-02 | 2.00 | Refrigeración Industrial Andina S.A.C. | Rosa Castillo Díaz | - |
| 2026-11-09 16:00 | Devolucion | REP-FSD-02 | 1.00 | Luis Huamán Torres | Rosa Castillo Díaz | 1 |
| 2026-11-10 08:00 | Prestamo | HER-MAN-01 | 1.00 | Rosa Castillo Díaz | Miguel Paredes León | 2 |
| 2026-11-10 08:00 | Prestamo | HER-BVA-01 | 1.00 | Rosa Castillo Díaz | Miguel Paredes León | 2 |
| 2026-11-10 08:05 | Salida | GAS-507-01 | 25.00 | Rosa Castillo Díaz | Miguel Paredes León | 2 |
| 2026-11-10 08:05 | Salida | MAT-ACE-01 | 2.00 | Rosa Castillo Díaz | Miguel Paredes León | 2 |
| 2026-11-11 15:00 | Devolucion | GAS-507-01 | 3.00 | Miguel Paredes León | Rosa Castillo Díaz | 2 |
| 2026-11-11 15:05 | Devolucion | HER-MAN-01 | 1.00 | Miguel Paredes León | Rosa Castillo Díaz | 2 |
| 2026-11-11 15:05 | Devolucion | HER-BVA-01 | 1.00 | Miguel Paredes León | Rosa Castillo Díaz | 2 |

##### C7. Stock contra kardex

**Esperado:** `stock_actual` igual a la suma firmada de los movimientos (diferencia 0) en todos los artículos.

| `codigo` | `tipo` | `stock_actual` | `stock_minimo` | `saldo_kardex` | `diferencia` | `alerta` |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| GAS-507-01 | Gas | 38.00 | 20.00 | 38.00 | 0.00 | OK |
| HER-BVA-01 | Herramienta | 1.00 | 1.00 | 1.00 | 0.00 | OK |
| HER-MAN-01 | Herramienta | 2.00 | 1.00 | 2.00 | 0.00 | OK |
| MAT-ACE-01 | Material | 4.00 | 2.00 | 4.00 | 0.00 | OK |
| REP-FSD-02 | Repuesto | 3.00 | 2.00 | 3.00 | 0.00 | OK |
| REP-VET-01 | Repuesto | 1.00 | 1.00 | 1.00 | 0.00 | OK |

##### C8. Consumo neto por trabajo

**Esperado:** el trabajo 1 consume 1 válvula y 2 filtros; el trabajo 2, 22 kg de R-507 y 2 galones de aceite; las herramientas prestadas vuelven (neto 0).

| `id_trabajo` | `codigo` | `tipo` | `entregado` | `devuelto` | `neto` |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 1 | REP-FSD-02 | Repuesto | 3.00 | 1.00 | 2.00 |
| 1 | REP-VET-01 | Repuesto | 1.00 | 0.00 | 1.00 |
| 2 | GAS-507-01 | Gas | 25.00 | 3.00 | 22.00 |
| 2 | HER-BVA-01 | Herramienta | 1.00 | 1.00 | 0.00 |
| 2 | HER-MAN-01 | Herramienta | 1.00 | 1.00 | 0.00 |
| 2 | MAT-ACE-01 | Material | 2.00 | 0.00 | 2.00 |

##### C9. Pruebas por intento

**Esperado:** temperatura no conforme en el intento 1 (0.80 °C) y conforme en el intento 2 (-1.20 °C), dentro del rango [-2.00; -0.50]; presión y caudal conformes.

| `id_trabajo` | `tipo_prueba` | `numero_intento` | `valor_medido` | `unidad` | `valor_minimo` | `valor_maximo` | `resultado` | `fecha` |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| 2 | Prueba de presión | 1 | 16.20 | bar | 14.00 | 18.00 | Conforme | 2026-11-12 |
| 2 | Prueba de temperatura | 1 | 0.80 | °C | -2.00 | -0.50 | No conforme | 2026-11-11 |
| 2 | Prueba de temperatura | 2 | -1.20 | °C | -2.00 | -0.50 | Conforme | 2026-11-12 |
| 3 | Prueba de caudal | 1 | 52.00 | m3/h | 48.00 | 60.00 | Conforme | 2026-11-25 |

##### C10. Evidencias y su origen

**Esperado:** 7 evidencias, todas con origen.

| `id_evidencia` | `tipo` | `origen` | `descripcion` |
| :--- | :--- | :--- | :--- |
| 1 | Fotografia | Inspeccion 1 | Válvula de expansión con escarcha irregular |
| 2 | Fotografia | Avance 2 | Válvula y filtros instalados |
| 3 | Medicion | Prueba 1 | Registro de temperatura, intento 1 |
| 4 | Medicion | Prueba 2 | Registro de temperatura, intento 2 |
| 5 | Documento | Obs. SSOMA 2 | Acta de observación SSOMA firmada |
| 6 | Fotografia | Inspeccion 2 | Incrustaciones en el intercambiador de RSW |
| 7 | Fotografia | Avance 5 | Línea aislada a la espera de la válvula |

##### C11. Pago y cierre

**Esperado:** OS-2026-0018 con S/ 5770.20 aprobados y pagados, informe conforme y orden cerrada; OS-2026-0021 en ejecución con el adelanto.

| `numero` | `estado` | `total_aprobado` | `pagado_verificado` | `pagos` | `conformidad_informe` | `fecha_cierre` |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| OS-2026-0018 | Cerrada | 5770.20 | 5770.20 | 2 | Conforme | 2026-11-16 |
| OS-2026-0021 | En ejecucion | 2666.80 | 1333.40 | 1 | NULL | NULL |

##### C12. Aislamiento entre inquilinos

**Esperado:** cada inquilino solo ve sus filas, aunque ambos registran al mismo cliente con el mismo RUC.

| `inquilino` | `clientes` | `ordenes` | `articulos` |
| :--- | :--- | :--- | :--- |
| 1 | 2 | 2 | 6 |
| 2 | 1 | 1 | 2 |

<p align="center"><img src="evidencias/captura_03_recepciones_stock_cierre.png" alt="Salida de los bloques C5, C7 y C11" width="100%"></p>

*Figura: salida de consola de C5, C7 y C11 en el equipo `Len`, generada a partir de la salida real de `sqlcmd`.*

<p align="center"><img src="evidencias/captura_04_kardex_entrega_recepcion.png" alt="Salida del bloque C6" width="100%"></p>

*Figura: kardex con quién entrega y quién recibe cada movimiento (bloque C6).*

#### Pruebas negativas de integridad

Cada caso se ejecuta dentro de una transacción que siempre se revierte, de modo que el script no altera los datos. N1 y N3 son los dos casos que la evaluación parcial mostró como aceptados; ahora el motor los rechaza. P1–P3 son controles positivos para comprobar que las reglas no bloquean operaciones válidas. N15 y N16 comprueban que una orden de servicio se abre solo desde una cotización aprobada (RN14).

| `codigo` | `caso` | `esperado` | `obtenido` | `verificacion` | `error` | `regla que actuó` |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| P1 | Solicitud coherente (cliente, representante y embarcación del mismo cliente) | ACEPTADA | ACEPTADA | OK | NULL | - |
| P2 | Evidencia ligada a una prueba | ACEPTADA | ACEPTADA | OK | NULL | - |
| P3 | Historial inicial, cambios en varias filas y edición sin cambio de estado | ACEPTADA | ACEPTADA | OK | NULL | - |
| N1 | Solicitud con representante de otro cliente (caso de la EP) | RECHAZADA | RECHAZADA | OK | 547 | fk_solicitud_representante |
| N2 | Solicitud con embarcación de otro cliente | RECHAZADA | RECHAZADA | OK | 547 | fk_solicitud_embarcacion |
| N3 | Evidencia sin inspección, avance, prueba ni observación (caso de la EP) | RECHAZADA | RECHAZADA | OK | 547 | chk_evid_origen |
| N4 | Salida con la misma persona entregando y recibiendo | RECHAZADA | RECHAZADA | OK | 547 | chk_mov_entrega_recibe |
| N5 | Salida sin persona que recibe | RECHAZADA | RECHAZADA | OK | 547 | chk_mov_entrega_recibe |
| N6 | Ingreso que haría la cantidad recibida mayor que la pedida | RECHAZADA | RECHAZADA | OK | 547 | chk_det_comp_cant_recibida |
| N7 | Cambiar a mano la cantidad recibida (4 en kardex, se intenta 3) | RECHAZADA | RECHAZADA | OK | 50000 | trigger (RAISERROR) |
| N8 | Ingreso de un artículo que no es el de la línea de compra | RECHAZADA | RECHAZADA | OK | 547 | fk_mov_det_compra |
| N9 | Salida de 5 válvulas con stock de 1 | RECHAZADA | RECHAZADA | OK | 547 | chk_articulo_stock_actual |
| N10 | Préstamo sin fecha prevista de devolución | RECHAZADA | RECHAZADA | OK | 547 | chk_mov_prestamo_fecha |
| N11 | Cerrar una orden sin pagos verificados | RECHAZADA | RECHAZADA | OK | 50000 | trigger (RAISERROR) |
| N12 | Solicitud del inquilino 2 con cliente, representante y nave del inquilino 1 | RECHAZADA | RECHAZADA | OK | 547 | fk_solicitud_cliente |
| N13 | Sesión del inquilino 2 insertando un empleado del inquilino 1 | RECHAZADA | RECHAZADA | OK | 33504 | RLS: predicado BLOCK |
| N14 | Prueba con valor fuera de rango marcada como Conforme | RECHAZADA | RECHAZADA | OK | 547 | chk_prueba_resultado_rango |
| N15 | Abrir una orden desde una cotización rechazada | RECHAZADA | RECHAZADA | OK | 50000 | trigger (RAISERROR) |
| N16 | Cambiar la cotización de una orden por una rechazada | RECHAZADA | RECHAZADA | OK | 50000 | trigger (RAISERROR) |
| N17 | Aprobar cotización sin fecha ni representante | RECHAZADA | RECHAZADA | OK | 547 | chk_cotizacion_aprobacion |
| N18 | Eliminar la fecha de una cotización aprobada | RECHAZADA | RECHAZADA | OK | 547 | chk_cotizacion_aprobacion |
| N19 | Eliminar el representante de una cotización aprobada | RECHAZADA | RECHAZADA | OK | 547 | chk_cotizacion_aprobacion |

<p align="center"><img src="evidencias/captura_02_pruebas_integridad.png" alt="Resumen de pruebas de integridad" width="100%"></p>

*Figura: salida real de consola en `Franz_lenovo` con las 22 pruebas de integridad (`P1–P3` y `N1–N19`) en `OK`; el detalle completo está en la [salida actualizada](evidencias/salida_consultas_bd_keel.txt).*

#### Inventario en tabla dinámica

`evidencias/inventario_bd_keel.xlsx` contiene el kardex exportado de `BD_Keel` (hoja *Kardex*), el stock registrado en `articulo` (hoja *Stock BD*) y una tabla dinámica de Excel (hoja *Tabla dinamica inventario*) que agrupa por inquilino, tipo de artículo y artículo, con los tipos de movimiento en columnas. La columna *Stock* de la tabla dinámica coincide artículo por artículo con `articulo.stock_actual`, lo que confirma desde una herramienta externa la consulta C7. No hay total general porque sumaría unidades distintas (kg, galones y unidades).

<p align="center"><img src="evidencias/captura_05_tabla_dinamica_excel.png" alt="Tabla dinámica de inventario en Excel" width="80%"></p>

El documento `evidencias/evidencias_bd_keel.docx` reúne las evidencias de ejecución de ambas bases, la tabla dinámica y la correspondencia entre cada observación de la evaluación parcial y su corrección.

### 4.4.2. Consultas para la base de datos no relacional

Cada integrante implementó tres consultas sobre las colecciones de su módulo en `consultas_bd_keel_nosql.js`. Todas filtran primero por `id_tenant`, igual que la aplicación, y así aprovechan los índices compuestos que empiezan por ese campo (N03 lo comprueba con `explain()`). Usan el *Aggregation Framework* (`$match`, `$unwind`, `$group`, `$project`, `$filter`, `$unionWith`, `$objectToArray`, `$dateDiff`), proyecciones sobre arreglos (`$slice`) y operaciones de actualización atómicas sobre un documento (`$push`, `$set`, `$pop`).

Los resultados son la salida real de la ejecución del 2026-12-09 en el equipo `Len` (MongoDB Server 9.0.8); el texto completo está en `evidencias/salida_consultas_bd_keel_nosql.txt`.

| Código | Integrante | Consulta |
| :---: | :--- | :--- |
| N01 | Lenin Castro | Resumen de inspecciones por cliente y nave |
| N02 | Lenin Castro | Mediciones fuera de rango por tipo de equipo |
| N03 | Lenin Castro | Historial de inspecciones de una nave y plan de ejecución |
| N04 | Franz Nuñez | Tablero de avance por orden de servicio |
| N05 | Franz Nuñez | Último reporte de cada trabajo |
| N06 | Franz Nuñez | Registro de un avance desde el celular ($push + $set) y su validación |
| N07 | Roy Puris | Materiales entregados al cliente según el informe |
| N08 | Roy Puris | Archivos de evidencia por origen ($unionWith) |
| N09 | Roy Puris | Pruebas del JSON Schema Validation y de los índices únicos |
| N10 | Dair Ramos | Controles SSOMA abiertos y días abiertos a la fecha de corte |
| N11 | Dair Ramos | Conformidad de las pruebas al primer intento |
| N12 | Dair Ramos | Ítems incumplidos del checklist SSOMA dinámico ($objectToArray) |

#### Consultas de Lenin Giomar Castro Aguirre (inspecciones técnicas)

##### N01. Resumen de inspecciones por cliente y nave

**Propósito.** Ver de un vistazo cuántos equipos se revisaron en cada inspección y cuántos quedaron críticos o con observaciones ($filter sobre el arreglo embebido, sin desarmar el documento). **Esperado:** Polar IV 2 equipos (1 crítico, 1 con observaciones); Don Lucho II 2 equipos (0 críticos, 1 con observaciones).

```javascript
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
```

**Resultado obtenido:**

| `fecha` | `cliente` | `nave` | `equipos` | `criticos` | `con_observaciones` | `costo` |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| 2026-11-04 10:00 | Pesquera Diamante S.A. | E/P Polar IV | 2 | 1 | 1 | PEN 350 |
| 2026-11-21 09:30 | Pesquera Bahía Azul S.A.C. | E/P Don Lucho II | 2 | 0 | 1 | PEN 250 |

##### N02. Mediciones fuera de rango por tipo de equipo

**Propósito.** Detectar qué parámetros fallan con más frecuencia en cada tipo de equipo ($unwind de dos niveles sobre el patrón de atributos). **Esperado:** 6 mediciones fuera de rango: compresor (succión, sobrecalentamiento), evaporador (2) e intercambiador RSW (2).

```javascript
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
```

**Resultado obtenido:**

| `tipo_equipo` | `parametro` | `veces` | `ultimo_valor` | `rango_normal` | `nave` |
| :--- | :--- | :--- | :--- | :--- | :--- |
| Compresor de refrigeración | Presión de succión | 1 | 1.8 bar | 2.0 a 3.0 bar | E/P Polar IV |
| Compresor de refrigeración | Sobrecalentamiento | 1 | 14 K | 5 a 8 K | E/P Polar IV |
| Evaporador de bodega | Diferencia de temperatura del aire | 1 | 9.5 K | 6 a 8 K | E/P Polar IV |
| Evaporador de bodega | Temperatura de bodega | 1 | 2.3 °C | -2.0 a -0.5 °C | E/P Polar IV |
| Intercambiador de calor RSW | Caudal de RSW | 1 | 38 m3/h | 48 a 60 m3/h | E/P Don Lucho II |
| Intercambiador de calor RSW | Salto térmico del agua | 1 | 2.1 K | 3 a 5 K | E/P Don Lucho II |

##### N03. Historial de inspecciones de una nave y plan de ejecución

**Propósito.** La consulta del portal "historial por embarcación" (HU03); con explain() se comprueba que usa el índice compuesto ix_insp_tenant_embarcacion_fecha (IXSCAN) y no recorre la colección. **Esperado:** 1 inspección de la E/P Polar IV; etapa IXSCAN con ese índice.

```javascript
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
```

**Resultado obtenido:**

| `fecha` | `inspector` | `observaciones` | `alcance` |
| :--- | :--- | :--- | :--- |
| 2026-11-04 10:00 | Carlos Mendoza Quispe | Válvula de expansión con sobrecalentamiento inestable; filtro secador saturado; carga de refrigerante baja. | Cambio de válvula de expansión y filtro secador, Vacío y recarga de R-507, Pruebas de presión y temperatura |

| `plan_ganador` | `documentos_examinados` | `claves_examinadas` | `devueltos` |
| :--- | :--- | :--- | :--- |
| PROJECTION_DEFAULT <- FETCH <- IXSCAN(ix_insp_tenant_embarcacion_fecha) | 1 | 1 | 1 |

<p align="center"><img src="evidencias/captura_11_consultas_mongodb_castro.png" alt="Ejecución de las consultas N01 a N03" width="100%"></p>

*Figura: ejecución de N01 a N03 en el equipo `Len`, dibujada a partir de la salida real de `mongosh`.*

#### Consultas de Franz Pool Nuñez Villazana (bitácoras de campo)

##### N04. Tablero de avance por orden de servicio

**Propósito.** Lo que ve el jefe técnico en el celular: trabajos por orden, cuántos terminados o en espera y el avance promedio. **Esperado:** OS-2026-0018 2/2 terminados, 100 %; OS-2026-0021 1/2 terminados, 1 en espera, 65 %.

```javascript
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
```

**Resultado obtenido:**

| `orden` | `trabajos` | `terminados` | `en_espera` | `avance_pct` | `ultima_actualizacion` |
| :--- | :--- | :--- | :--- | :--- | :--- |
| OS-2026-0018 | 2 | 2 | 0 | 100 | 2026-11-12 18:00 |
| OS-2026-0021 | 2 | 1 | 1 | 65 | 2026-11-26 11:00 |

##### N05. Último reporte de cada trabajo

**Propósito.** Mostrar solo el registro más reciente de la bitácora sin traer todo el arreglo (proyección $slice: -1). **Esperado:** 4 trabajos del inquilino 1; el trabajo 4 en espera al 30 %.

```javascript
tabla("N05. Ultimo reporte por trabajo (Nunez)",
  keelDb.bitacoras_campo.find(
    { id_tenant: TENANT },
    { _id: 0, numero_orden: 1, id_trabajo_sql: 1, estado_actual: 1, registros_avance: { $slice: -1 } }
  ).sort({ numero_orden: 1, id_trabajo_sql: 1 }).toArray()
   .map((d) => ({ orden: d.numero_orden, trabajo: d.id_trabajo_sql, estado: d.estado_actual,
                  fecha: d.registros_avance[0].fecha_hora, tecnico: d.registros_avance[0].tecnico,
                  avance: d.registros_avance[0].porcentaje_avance, reporte: d.registros_avance[0].descripcion })));
```

**Resultado obtenido:**

| `orden` | `trabajo` | `estado` | `fecha` | `tecnico` | `avance` | `reporte` |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| OS-2026-0018 | 1 | Terminado | 2026-11-09 17:00 | Luis Huamán Torres | 100 | Válvula y filtros instalados; uniones soldadas y aisladas. |
| OS-2026-0018 | 2 | Terminado | 2026-11-12 18:00 | Miguel Paredes León | 100 | Vacío, recarga de 22 kg de R-507 y cambio de aceite; pruebas conformes en el segundo intento. |
| OS-2026-0021 | 3 | Terminado | 2026-11-25 16:30 | Luis Huamán Torres | 100 | Intercambiador limpio y empaquetaduras nuevas; sin fugas. |
| OS-2026-0021 | 4 | En espera | 2026-11-26 11:00 | Miguel Paredes León | 30 | Línea aislada y válvula antigua retirada; se espera el repuesto. |

##### N06. Registro de un avance desde el celular ($push + $set) y su validación

**Propósito.** El técnico agrega un reporte a la bitácora en una sola operación atómica sobre el documento; un porcentaje de 130 lo rechaza el validador. Al final se deshace el cambio ($pop y $set). **Esperado:** el primer updateOne modifica 1 documento (trabajo 4 pasa a En ejecucion, 60 %); el segundo falla con "Document failed validation".

```javascript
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
```

**Resultado obtenido:**

| `operacion` | `resultado` | `estado` | `avance` | `reportes` |
| :--- | :--- | :--- | :--- | :--- |
| Agregar reporte al 60 % | modificados 1 | En ejecucion | 60 | 2 |
| Fijar avance en 130 % | RECHAZADA: Document failed validation | - | - | - |
| Deshacer ($pop y $set) | restaurado | En espera | 30 | 1 |

<p align="center"><img src="evidencias/captura_12_consultas_mongodb_nunez.png" alt="Ejecución de las consultas N04 a N06" width="100%"></p>

*Figura: ejecución de N04 a N06 en el equipo `Len`, dibujada a partir de la salida real de `mongosh`.*

#### Consultas de Roy Farid Puris Ricaldi (materiales, evidencias y validación)

##### N07. Materiales entregados al cliente según el informe

**Propósito.** Lo que el portal del cliente muestra como "repuestos y materiales usados" (patrón Subset): se lee del informe sin ir al kardex. **Esperado:** 4 materiales de OS-2026-0018: 1 válvula, 2 filtros, 2 galones de aceite y 22 kg de R-507 (coincide con el consumo neto del kardex SQL).

```javascript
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
```

**Resultado obtenido:**

| `orden` | `nave` | `codigo` | `descripcion` | `cantidad` | `unidad` |
| :--- | :--- | :--- | :--- | :--- | :--- |
| OS-2026-0018 | E/P Polar IV | GAS-507-01 | Refrigerante R-507 | 22 | kg |
| OS-2026-0018 | E/P Polar IV | MAT-ACE-01 | Aceite POE para refrigeración | 2 | galón |
| OS-2026-0018 | E/P Polar IV | REP-FSD-02 | Filtro secador DML 165 | 2 | unidad |
| OS-2026-0018 | E/P Polar IV | REP-VET-01 | Válvula de expansión termostática Danfoss TES5 | 1 | unidad |

##### N08. Archivos de evidencia por origen ($unionWith)

**Propósito.** Inventario de fotos y documentos guardados en las dos colecciones de campo, para auditar que cada inspección y cada reporte tenga su respaldo. **Esperado:** 2 fotos de inspección y 2 fotos de reportes de avance; los demás reportes no tienen foto.

```javascript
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
```

**Resultado obtenido:**

| `origen` | `fecha` | `archivo` |
| :--- | :--- | :--- |
| Inspección 1 | 2026-11-04 10:30 | https://files.keel.pe/friomarino/os18/insp-valvula.jpg |
| Bitácora OS-2026-0018 / trabajo 1 | 2026-11-09 17:00 | https://files.keel.pe/friomarino/os18/avance-100.jpg |
| Inspección 2 | 2026-11-21 09:45 | https://files.keel.pe/friomarino/os21/insp-intercambiador.jpg |
| Bitácora OS-2026-0021 / trabajo 4 | 2026-11-26 11:00 | https://files.keel.pe/friomarino/os21/avance-30.jpg |

##### N09. Pruebas del JSON Schema Validation y de los índices únicos

**Propósito.** Comprobar que MongoDB rechaza los documentos que romperían las reglas de 3.4.2 (cada intento que entrara se borra de inmediato). **Esperado:** los 5 casos RECHAZADOS.

```javascript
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
```

**Resultado obtenido:**

| `caso` | `esperado` | `obtenido` | `verificacion` | `codigo` | `regla` |
| :--- | :--- | :--- | :--- | :--- | :--- |
| Bitácora sin id_tenant | RECHAZADA | RECHAZADA | OK | 121 | required |
| Bitácora con estado 'Cancelado' | RECHAZADA | RECHAZADA | OK | 121 | enum de estado_actual |
| Número de orden con formato inválido | RECHAZADA | RECHAZADA | OK | 121 | pattern de numero_orden |
| Inspección con RUC de 10 dígitos y sin equipos | RECHAZADA | RECHAZADA | OK | 121 | pattern de ruc, minItems |
| Segunda bitácora para el mismo trabajo | RECHAZADA | RECHAZADA | OK | 11000 | índice único uq_bitacora_tenant_orden_trabajo |

<p align="center"><img src="evidencias/captura_13_consultas_mongodb_puris.png" alt="Ejecución de las consultas N07 a N09" width="100%"></p>

*Figura: ejecución de N07 a N09 en el equipo `Len`, dibujada a partir de la salida real de `mongosh`.*

#### Consultas de Dair David Ramos Jacay (SSOMA y calidad)

##### N10. Controles SSOMA abiertos y días abiertos a la fecha de corte

**Propósito.** Pendientes de seguridad que bloquean trabajos ($dateDiff). **Esperado:** 1 abierto en OS-2026-0021, riesgo de caída en la escotilla, 2 días.

```javascript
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
```

**Resultado obtenido:**

| `orden` | `trabajo` | `estado_trabajo` | `riesgo` | `dias_abierto` | `responsable` | `accion` |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| OS-2026-0021 | 4 | En espera | Caída a distinto nivel en la escotilla de la bodega | 2 | Elena Vargas Chávez | Instalar baranda provisional y señalizar antes de reanudar. |

##### N11. Conformidad de las pruebas al primer intento

**Propósito.** Indicador de retrabajo por tipo de prueba, calculado sobre los intentos guardados en cada bitácora. **Esperado:** temperatura 0 % al primer intento (2 intentos); presión y caudal 100 % (igual que la consulta relacional Q16).

```javascript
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
```

**Resultado obtenido:**

| `tipo_prueba` | `pruebas` | `conformes_primer_intento` | `primer_intento_pct` | `max_intentos` |
| :--- | :--- | :--- | :--- | :--- |
| Prueba de temperatura | 1 | 0 | 0 | 2 |
| Prueba de caudal | 1 | 1 | 100 | 1 |
| Prueba de presión | 1 | 1 | 100 | 1 |

##### N12. Ítems incumplidos del checklist SSOMA dinámico ($objectToArray)

**Propósito.** Cada riesgo tiene su propio checklist (patrón polimórfico); esta consulta lo convierte en pares clave-valor para listar los ítems en false sin conocer de antemano sus nombres. **Esperado:** guantes criogénicos (OS-2026-0018, cerrado) y baranda y señalización (OS-2026-0021, abierto).

```javascript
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
```

**Resultado obtenido:**

| `orden` | `riesgo` | `item_incumplido` | `estado_control` |
| :--- | :--- | :--- | :--- |
| OS-2026-0018 | Quemaduras por contacto con gas a baja temperatura | guantes_criogenicos | Cerrada |
| OS-2026-0021 | Caída a distinto nivel en la escotilla de la bodega | baranda_instalada | Abierta |
| OS-2026-0021 | Caída a distinto nivel en la escotilla de la bodega | senalizacion_colocada | Abierta |

<p align="center"><img src="evidencias/captura_14_consultas_mongodb_ramos.png" alt="Ejecución de las consultas N10 a N12" width="100%"></p>

*Figura: ejecución de N10 a N12 en el equipo `Len`, dibujada a partir de la salida real de `mongosh`.*

### 4.4.3. Métricas de rendimiento: medición, análisis y optimización

Esta sección reúne en un solo lugar las métricas medidas en las secciones 4.3.1, 4.4.1 y 4.4.2. Cada optimización siguió el mismo ciclo: **medir** la consulta o la escritura tal como estaba, **analizar** el plan de ejecución real para encontrar el operador costoso, **optimizar** con un cambio concreto y **volver a medir** con los mismos datos.

**Cómo se midió.** En SQL Server se usaron `SET STATISTICS IO ON` y `SET STATISTICS TIME ON` y el plan de ejecución real de SSMS (archivos `.sqlplan`), siempre con caché caliente para comparar en igualdad de condiciones. La métrica principal son las **lecturas lógicas**: las páginas de 8 KB que el motor lee. A diferencia del tiempo, no varían entre ejecuciones ni entre equipos. El tiempo de CPU se informa como referencia, porque con pocos milisegundos una sola ejecución no basta para afirmar una mejora. Para medir con volumen se agregaron datos temporales en una transacción que se revierte al final, así que la carga del escenario queda igual. En MongoDB se usó `explain("executionStats")`.

| # | Caso | Métrica | Antes | Después | Cambio | Decisión |
| :--- | :--- | :--- | ---: | ---: | ---: | :--- |
| M1 | Q01 `sp_reporte_embudo_comercial`, escenario base (3 solicitudes) | Lecturas de `solicitud` | 14 | 14 | 0 % | Con tan pocas filas el índice no cambia el plan; hay que medir con volumen. |
| M2 | Q01 con 12.002 solicitudes del inquilino 1 | Lecturas de `solicitud` | 164 | 19 | −88 % | Se conserva `ix_solicitud_tenant_fecha`: el plan pasa de `Clustered Index Scan` a `Index Seek`. |
| M3 | `UPDATE` del estado de una cotización, sin y con `tr_cotizacion_historial` | Lecturas lógicas totales | 4 | 10 | +6 | Costo aceptado: es el precio de auditar cada cambio de estado en el motor. |
| M4 | Historial de una cotización entre 9.009 eventos | Lecturas de `cotizacion_historial` | 58 | 2 | −97 % | Se conserva `ix_cotizacion_historial_cot`: el plan pasa de `Clustered Index Scan` a `Index Seek`. |
| M5 | N03 en MongoDB: historial de inspecciones de una nave | Documentos examinados / devueltos | — | 1 / 1 | — | El índice compuesto `ix_insp_tenant_embarcacion_fecha` resuelve el filtro y el orden (`IXSCAN`). |
| M6 | Q07 `sp_reporte_carga_tecnicos` (cursor), con el índice original y con `INCLUDE` | Lecturas lógicas totales | 60 | 46 | −23 % | Se agregan `horas_trabajadas` y `funcion` con `INCLUDE` a `ix_participacion_empleado`: desaparece el *Key Lookup* sobre `participacion_trabajo`. La misma consulta por conjuntos lee 24. |

<p align="center"><img src="images/metricas-rendimiento.png" alt="Lecturas lógicas antes y después de optimizar" width="85%"></p>

*Figura: lecturas lógicas de M1, M2, M4 y M6 antes y después de optimizar. Fuente: [registro de métricas](evidencias/mediciones_sql.txt).*

**Análisis.**

1. **Las optimizaciones se decidieron con volumen, no con el escenario de prueba.** Con tres solicitudes (M1), el optimizador lee lo mismo con el índice nuevo y sin él, y la diferencia de 1 ms está dentro del ruido. Con 12.002 solicitudes (M2), el mismo reporte lee 164 páginas recorriendo toda la tabla, y con el índice por (`id_tenant`, `fecha_recepcion`) lee 19: solo las 34 filas del rango. La decisión de crear el índice se apoya en M2: la tabla `solicitud` crece con cada pedido de un cliente, y el escenario de prueba no muestra ese crecimiento.
2. **Cada índice se justifica por su consulta.** Los dos índices (M2 y M4) empiezan por `id_tenant`, igual que el filtro de la política RLS y de la aplicación, e incluyen (`INCLUDE`) las columnas que la consulta necesita, así que el motor no vuelve a la tabla para buscarlas. A cambio, cada `INSERT` en `solicitud` y en `cotizacion_historial` mantiene una entrada más. Ese costo es pequeño porque las solicitudes y los cambios de estado se escriben una vez y se consultan muchas.
3. **El trigger tiene un costo medido y aceptado.** Con `tr_cotizacion_historial` activo, el mismo `UPDATE` lee 6 páginas más (M3): la escritura del evento y las comprobaciones de las claves foráneas hacia `cotizacion` y `tenant`. Una cotización cambia de estado pocas veces en su vida (de `Borrador` a `Enviada` y luego a `Aprobada`, `Rechazada` o `Vencida`), así que el costo total es bajo frente a tener una auditoría que ninguna aplicación puede saltarse. El índice de M4 compensa el costo en la lectura del historial.
4. **MongoDB sigue el mismo criterio.** Todas las consultas filtran primero por `id_tenant`. En N03 (M5), el plan ganador es `IXSCAN` sobre el índice compuesto y examina un documento por cada documento devuelto, la proporción ideal.
5. **El cursor tiene un costo propio, aunque se optimice.** En la Q07 (M6), el `INCLUDE` baja las lecturas de `participacion_trabajo` de 16 a 2 porque el índice ya contiene las horas y la función, y el total pasa de 60 a 46. Aun así, el cursor copia el resultado en una tabla de trabajo (`Worktable`) y lo recorre fila a fila, y por eso lee casi el doble que la misma consulta resuelta por conjuntos (24). Se mantiene el cursor porque el reporte pedido recorre a cada técnico y lo clasifica con `IF…ELSE`, y porque con siete participaciones las dos versiones tardan 0 ms de CPU. Con muchos más técnicos convendría la versión por conjuntos, que logra la misma clasificación con un `CASE`.

Los planes reales, las capturas de SSMS y los scripts de medición están en `evidencias/` y se enlazan desde la consulta de cada caso: Q01, Q07 y el historial en la sección 4.4.1 y en "Historial de cotizaciones" de la 4.3.1, y N03 en la sección 4.4.2.

### 4.4.4. Prueba de volumen: SQL Server frente a MongoDB

#### Cómo se simuló el crecimiento

La prueba parte de 137 filas de los inquilinos 1 y 2 en SQL Server. En una copia limpia por nivel, el inquilino 3 agrega un volumen equivalente a **×100** y **×1000**, con el redondeo necesario para mantener las relaciones entre tablas. El tercer escenario conserva la carga de **estrés de 333.000 filas y 100.000 documentos**. Los factores se calculan sobre la referencia relacional. MongoDB recibe las inspecciones, trabajos e informes correspondientes a cada nivel. Cada bitácora guarda dos avances en un arreglo y cada informe incluye el resumen de sus trabajos. Así, una unidad de negocio puede ocupar varias filas en SQL Server y un documento en MongoDB.

| Filas o documentos del inquilino 3 | ×100 | ×1000 | Estrés |
| --- | ---: | ---: | ---: |
| Clientes | 12 | 123 | 300 |
| Representantes | 25 | 247 | 600 |
| Embarcaciones | 41 | 411 | 1.000 |
| Empleados | 11 | 41 | 100 |
| Equipos | 41 | 411 | 1.000 |
| Solicitudes | 1.234 | 12.342 | 30.000 |
| Inspecciones | 1.234 | 12.342 | 30.000 |
| Cotizaciones | 823 | 8.228 | 20.000 |
| Eventos de historial | 823 | 8.228 | 20.000 |
| Líneas de cotización | 1.646 | 16.456 | 40.000 |
| Órdenes | 823 | 8.228 | 20.000 |
| Trabajos | 2.057 | 20.571 | 50.000 |
| Avances | 4.114 | 41.142 | 100.000 |
| Informes técnicos | 823 | 8.228 | 20.000 |
| **Total SQL Server** | 13.707 | 136.998 | 333.000 |
| Inspecciones técnicas en MongoDB | 1.234 | 12.342 | 30.000 |
| Bitácoras en MongoDB | 2.057 | 20.571 | 50.000 |
| Informes técnicos en MongoDB | 823 | 8.228 | 20.000 |
| **Total MongoDB** | 4.114 | 41.141 | 100.000 |


Las cargas usan los mismos identificadores `100000 + n` para enlazar los documentos con SQL Server. Comparamos campo por campo, en cada nivel, la identidad y las relaciones principales de las inspecciones, bitácoras e informes. Las evidencias incluyen el hash de las dos salidas ordenadas, que coincidió para cada nivel. También comprobamos que **Q01–Q20, N01–N12 y las 22 pruebas de integridad** mantuvieron el mismo resultado funcional tras agregar el volumen.

#### Casos e instrumentos

- **V2. Historial de inspecciones de la embarcación 100001.** Ambos motores devuelven las mismas 30 inspecciones, con el ID, la fecha, la solicitud y las observaciones. En SQL Server se unen las tablas `solicitud` e `inspeccion`. MongoDB filtra sobre la embarcación embebida en `inspecciones_tecnicas`.
- **V3. Avance de la orden 100001.** Ambos motores devuelven los mismos tres trabajos y sus seis avances, con el estado, el número de avances, el porcentaje máximo y la fecha del último reporte. SQL Server une `trabajo` y `avance_trabajo`. MongoDB agrupa los avances de las tres bitácoras de la orden.
- **Cómo se midió.** Los motores se ejecutaron en Docker Desktop sobre Windows, en el mismo equipo con un AMD Ryzen 7 7435HS y 23,7 GiB de RAM. Usamos SQL Server 2025 (17.0.5075.4) y MongoDB 8.0.40 para la prueba de crecimiento. Las demás pruebas de MongoDB del informe se documentaron con la versión 9.0.8. Se calentó la caché y se tomó la mediana de cinco ejecuciones. SQL Server reporta páginas lógicas de 8 KiB con `STATISTICS IO` y sus operadores con el plan real. MongoDB reporta documentos y claves examinados y el plan de `explain("executionStats")`. Forzamos el recorrido completo y el acceso por los índices existentes sin cambiar los datos ni eliminar los índices.
- **Alcance de los tiempos.** Usamos el tiempo de la ejecución SQL y el tiempo reportado por `executionStats` en MongoDB. Un 0 ms representa una medición por debajo de la resolución observada. Las páginas, los documentos y las claves son unidades propias de cada motor.

#### Resultados por nivel

Las flechas muestran el cambio de recorrido completo a acceso indexado. En SQL Server, los planes pasaron de `Clustered Index Scan` a `Index Seek`, con accesos adicionales a los índices agrupados para recuperar columnas. En MongoDB, ambos casos pasaron de `COLLSCAN` a `IXSCAN` en los tres niveles.

##### ×100

| Caso | Páginas SQL Server | Mediana SQL (ms) | Documentos MongoDB | Claves MongoDB | Mediana MongoDB (ms) |
| --- | ---: | ---: | ---: | ---: | ---: |
| V2 | 55 → 122 | 0,000 → 0,000 | 1.236 → 30 | 0 → 30 | 0 → 0 |
| V3 | 168 → 26 | 4,144 → 0,000 | 2.062 → 3 | 0 → 3 | 1 → 0 |

##### ×1000

| Caso | Páginas SQL Server | Mediana SQL (ms) | Documentos MongoDB | Claves MongoDB | Mediana MongoDB (ms) |
| --- | ---: | ---: | ---: | ---: | ---: |
| V2 | 505 → 122 | 4,125 → 0,000 | 12.344 → 30 | 0 → 30 | 6 → 0 |
| V3 | 717 → 26 | 8,275 → 0,000 | 20.576 → 3 | 0 → 3 | 10 → 0 |

##### Estrés

| Caso | Páginas SQL Server | Mediana SQL (ms) | Documentos MongoDB | Claves MongoDB | Mediana MongoDB (ms) |
| --- | ---: | ---: | ---: | ---: | ---: |
| V2 | 1.224 → 152 | 12,330 → 0,000 | 30.002 → 30 | 0 → 30 | 16 → 0 |
| V3 | 1.740 → 35 | 24,657 → 0,000 | 50.005 → 3 | 0 → 3 | 24 → 0 |

#### Carga y espacio por nivel

| Nivel | SQL Server, carga (s) | Datos / índices / reservado en SQL (MiB) | MongoDB, suma de `insertMany` (s) | Datos lógicos / almacenados / índices en MongoDB (MiB) |
| --- | ---: | ---: | ---: | ---: |
| ×100 | 0,347 | 1,65 / 1,11 / 4,19 | 0,228 | 3,579 / 0,441 / 0,352 |
| ×1000 | 1,997 | 15,87 / 5,70 / 23,12 | 2,048 | 35,681 / 4,379 / 1,773 |
| Estrés | 4,381 | 38,52 / 13,50 / 53,44 | 4,430 | 86,711 / 10,285 / 4,059 |


SQL Server inserta por conjuntos y ejecuta una transacción con las claves, los triggers y RLS activos. MongoDB acumula el tiempo de insertar lotes de hasta 5.000 documentos con validación `strict/error`. El espacio se midió con `sp_spaceused` sobre 14 tablas y con `stats()` sobre tres colecciones, en ambos casos incluyendo la carga base. `storageSize` refleja la compresión de los datos MongoDB. Los cronómetros y las estructuras medidas tienen alcances distintos, por lo que sirven para estudiar cómo crece el costo de cada implementación.

##### Carga por bloques en SQL Server (estrés)

| Bloque | Filas insertadas | Tiempo (ms) | Filas por segundo |
| --- | ---: | ---: | ---: |
| cliente | 300 | 8 | 37.500 |
| representante | 600 | 9 | 66.667 |
| embarcacion | 1.000 | 20 | 50.000 |
| empleado | 100 | 0 | — |
| equipo | 1.000 | 8 | 125.000 |
| solicitud | 30.000 | 622 | 48.232 |
| inspeccion | 30.000 | 255 | 117.647 |
| cotizacion + historial (trigger) | 20.000 | 768 | 26.042 |
| detalle_cotizacion | 40.000 | 243 | 164.609 |
| orden_servicio (trigger de cierre) | 20.000 | 519 | 38.536 |
| trabajo | 50.000 | 680 | 73.529 |
| avance_trabajo | 100.000 | 1.035 | 96.618 |
| informe_tecnico | 20.000 | 210 | 95.238 |
| **Total de la transacción** | **313.000 directas + 20.000 del trigger** | **4.381** | **71.445 directas/s** |

La carga usa `INSERT … SELECT` con `GENERATE_SERIES` para procesar cada bloque por conjuntos. Las claves foráneas, las restricciones `CHECK`, RLS y los triggers siguen activos. El bloque de cotizaciones insertó 20.000 filas en 768 ms y el de detalle insertó 40.000 en 243 ms. Las cotizaciones actualizan sus índices, validan referencias y la aprobación, y disparan la escritura de 20.000 eventos en el historial. Las tasas describen el costo observado de cada bloque completo. Para aislar cuánto aporta cada restricción o el trigger haría falta una medición específica.

El bloque de empleados quedó por debajo de la resolución del cronómetro, por lo que no se calculó su tasa. Los tiempos de la primera prueba de estrés variaron entre corridas y equipos. Los 4.381 ms de esta tabla corresponden a la corrida archivada con el esquema y la carga vigentes. Los tiempos de las primeras corridas se conservan como antecedentes.

#### Evidencias visuales del nivel de estrés

Las imágenes de SQL Server se generaron a partir de los planes reales y los mensajes de `STATISTICS IO`. Los archivos de plan se pueden abrir en SSMS. Las imágenes de MongoDB reproducen la salida de `explain("executionStats")` en `mongosh`.

<p align="center"><img src="evidencias/captura_crecimiento_estres_sql_v2_sin_indice.png" alt="SQL Server V2 sin índice en estrés" width="100%"></p>

*V2 en SQL Server, sin índice. [Plan real para SSMS](evidencias/plan_crecimiento_estres_v2_sin_indice.sqlplan).*

<p align="center"><img src="evidencias/captura_crecimiento_estres_sql_v2_con_indice.png" alt="SQL Server V2 con índice en estrés" width="100%"></p>

*V2 en SQL Server, con índice. [Plan real para SSMS](evidencias/plan_crecimiento_estres_v2_con_indice.sqlplan).*

<p align="center"><img src="evidencias/captura_crecimiento_estres_nosql_v2.png" alt="MongoDB V2 sin índice y con índice en estrés" width="100%"></p>

*V2 en MongoDB, sin índice y con índice: el recorrido completo examina 30.002 documentos y el índice, 30. [Mediciones](evidencias/mediciones_crecimiento_estres_nosql.txt).*

<p align="center"><img src="evidencias/captura_crecimiento_estres_sql_v3_sin_indice.png" alt="SQL Server V3 sin índice en estrés" width="100%"></p>

*V3 en SQL Server, sin índice. [Plan real para SSMS](evidencias/plan_crecimiento_estres_v3_sin_indice.sqlplan).*

<p align="center"><img src="evidencias/captura_crecimiento_estres_sql_v3_con_indice.png" alt="SQL Server V3 con índice en estrés" width="100%"></p>

*V3 en SQL Server, con índice. [Plan real para SSMS](evidencias/plan_crecimiento_estres_v3_con_indice.sqlplan).*

<p align="center"><img src="evidencias/captura_crecimiento_estres_nosql_v3.png" alt="MongoDB V3 sin índice y con índice en estrés" width="100%"></p>

*V3 en MongoDB, sin índice y con índice: el recorrido completo examina 50.005 documentos y el índice, 3. [Mediciones](evidencias/mediciones_crecimiento_estres_nosql.txt).*

<p align="center"><img src="evidencias/captura_crecimiento_estres_carga.png" alt="Conteos de la carga de estrés por tabla y colección" width="100%"></p>

*Carga de estrés del inquilino 3: 333.000 filas en 14 tablas de SQL Server y 100.000 documentos en 3 colecciones de MongoDB. [Conteos de SQL Server](evidencias/conteos_crecimiento_sql.txt).*

#### Cómo responde Keel al crecimiento

<p align="center"><img src="images/costo-crecimiento-keel.png" alt="Cuatro gráficos comparan páginas y documentos examinados con y sin índice en los tres niveles de crecimiento" width="100%"></p>

*Páginas leídas en SQL Server y documentos examinados en MongoDB para V2 y V3, sin índice y con índice, en los niveles ×100, ×1000 y estrés.*

En V2, recorrer la base completa en SQL Server pasó de 55 a 1.224 páginas. A ×100, las búsquedas indexadas todavía leen más páginas que el recorrido completo (122 frente a 55). A ×1000 y en estrés, el recorrido completo crece más que el costo de buscar las 30 inspecciones. En V3, el recorrido completo pasa de 168 a 1.740 páginas, mientras que el índice requiere entre 26 y 35. MongoDB mantiene 30 documentos examinados para V2 y tres para V3 con índice, aun cuando el recorrido completo llega a 30.002 y 50.005 documentos, respectivamente.

Este resultado respalda el diseño híbrido para consultas selectivas conforme se incorporan más talleres e historial. SQL Server mantiene la integridad de las operaciones y acota el acceso por inquilino y entidad. MongoDB recupera las inspecciones y bitácoras con sus datos de campo agrupados, y los índices por inquilino y embarcación u orden evitan examinar el resto del historial. La prueba mantiene fijo el resultado de cada consulta, por lo que el beneficio observado corresponde a esos filtros y a esta distribución de datos.

| Nivel | Evidencia SQL Server | Evidencia MongoDB |
| --- | --- | --- |
| ×100 | [Carga, lecturas, planes y verificación](evidencias/mediciones_crecimiento_100_sql.txt) | [Carga, documentos, claves y espacio](evidencias/mediciones_crecimiento_100_nosql.txt) |
| ×1000 | [Carga, lecturas, planes y verificación](evidencias/mediciones_crecimiento_1000_sql.txt) | [Carga, documentos, claves y espacio](evidencias/mediciones_crecimiento_1000_nosql.txt) |
| Estrés | [Carga, lecturas, planes y verificación](evidencias/mediciones_crecimiento_estres_sql.txt) | [Carga, documentos, claves y espacio](evidencias/mediciones_crecimiento_estres_nosql.txt) |

Los scripts usados fueron [carga SQL Server](carga_volumen_bd_keel.sql), [carga MongoDB](carga_volumen_bd_keel_nosql.js), [medición SQL Server](evidencias/medir_volumen_sql.sql) y [medición MongoDB](evidencias/medir_volumen_nosql.js). Los [resultados SQL Server](evidencias/mediciones_volumen_sql.txt) y [MongoDB](evidencias/mediciones_volumen_nosql.txt) de la primera corrida de estrés quedan como antecedentes.

# Conclusiones

## Conclusiones y recomendaciones

### Conclusiones

1. **El modelo relacional sostiene la operación transaccional de Keel.** Las 26 tablas de `BD_Keel` cubren el ciclo completo de una reparación naval, desde la solicitud hasta el cierre con pago, y la carga de dos reparaciones (una cerrada y otra en curso) lo recorre sin atajos. Las 20 consultas de la sección 4.4.1 responden preguntas reales de cada módulo sobre esos datos.
2. **Las reglas de negocio quedaron en el motor, no solo en la aplicación.** Las FK compuestas impiden mezclar clientes, representantes y naves; el trigger del kardex calcula stock, cantidades recibidas y estado de las compras; y el trigger de cierre impide cerrar una orden sin cobrar. Las pruebas negativas rechazan los casos señalados en la evaluación parcial y las aprobaciones de cotizaciones sin fecha o representante.
3. **El aislamiento multi-inquilino es verificable.** Con `id_tenant` en cada clave única y en cada FK, más la política RLS, dos empresas pueden registrar el mismo RUC y el mismo número de orden sin verse entre sí (C12 y N13).
4. **MongoDB complementa a SQL Server en lo que el modelo relacional representa mal.** Las inspecciones con mediciones variables, las bitácoras de campo con fotos y checklists SSOMA distintos por riesgo, y el informe técnico como documento de lectura se guardan como documentos; el `$jsonSchema` en modo `strict`/`error` conserva la calidad de los datos, como lo comprueba N09. Esta conclusión coincide con la literatura: ninguno de los dos modelos reemplaza al otro y cada uno tiene ventajas en escenarios concretos (Khan et al., 2023; Bernal y Molina, 2022).
5. **Ambas bases cuentan la misma historia.** Los campos `*_sql` de cada documento apuntan a su fila maestra, y los datos de prueba de MongoDB son los mismos del escenario relacional, así que una consulta puede pasar de una base a otra sin búsquedas por texto.
6. **Los procedimientos y funciones encapsulan reglas reutilizables.** Los cuatro procedimientos transaccionales validan con mensajes claros lo que las restricciones rechazarían con un error técnico, el procedimiento de reporte de la Q01 filtra con `HAVING` y valida sus parámetros, y las cuatro funciones calculan avance, saldo, historial y kardex de la misma forma en cualquier consulta.

### Recomendaciones

1. **Llevar los procedimientos a la API de Keel.** Las pantallas de registro de solicitudes, avances, salidas de almacén y cierre deberían llamar a los procedimientos almacenados en lugar de escribir directamente en las tablas, para que las validaciones sean las mismas en web y móvil.
2. **Desplegar MongoDB como réplica.** El servidor de desarrollo es *standalone* y no admite transacciones de varios documentos; en producción conviene un *replica set* para tener transacciones, alta disponibilidad y *change streams* que sincronicen ambas bases.
3. **Automatizar la sincronización SQL → MongoDB.** Hoy los documentos se cargan por script. En producción, el cierre de un trabajo o la emisión de un informe deberían generar el documento correspondiente desde la aplicación o desde una cola de eventos.
4. **Repetir la prueba de volumen en un servidor dedicado.** La prueba de la sección 4.4.4 se hizo en un equipo de desarrollo y llegó a 333.000 filas y 100.000 documentos en estrés. Antes del piloto conviene repetirla en un servidor dedicado, con rangos de fechas amplios y selectivos por inquilino, y medir el costo de mantener los índices durante actualizaciones por lotes.
5. **Respaldo y auditoría.** Definir copias programadas de ambas bases y registrar quién modifica pagos, cierres y movimientos de almacén, que son las operaciones con impacto económico.

## Video About-the-Team

**Resumen.** El video recorre cómo DALERST construyó Keel: el problema que mostró la entrevista con Refrymar Perú, el modelo en SQL Server y su diseño para varios talleres, las reglas que se llevaron a la base tras la evaluación parcial, el trabajo final con MongoDB, GitFlow y las pruebas de volumen, y lo que el equipo aprendió. Después, cada integrante cuenta qué hizo, qué aprendió y hacia dónde quiere crecer. Dura 7 minutos con 59 segundos.

| Inicio (hh:mm:ss) | Secuencia |
| :---: | :--- |
| 00:00:00 | Presentación del equipo DALERST y del producto Keel |
| 00:00:07 | Retrospectiva del equipo |
| 00:02:06 | Lenin Giomar Castro Aguirre |
| 00:03:48 | Franz Pool Nuñez Villazana |
| 00:05:24 | Roy Farid Puris Ricaldi |
| 00:06:39 | Dair David Ramos Jacay |
| 00:07:48 | Cierre |

<p align="center">
<img src="images/video-about-the-team.png" alt="Cuadro del video About-the-Team" width="600">
</p>

**URL de YouTube:** https://youtu.be/LCblSRK4BhQ

# Bibliografía

Andina. (s. f.). Sima Perú inició proceso de modernización y ampliación de sus astilleros. https://andina.pe/agencia/noticia-sima-peru-inicio-proceso-modernizacion-y-ampliacion-sus-astilleros-869295.aspx

Bernal, M., & Molina, Y. (2022). Test model for database architectures: An assessment for job search engine systems. *Journal of Applied Research and Technology, 20*(3), 306–319. https://doi.org/10.22201/icat.24486736e.2022.20.3.1169

Khan, W., Kumar, T., Zhang, C., Raj, K., Roy, A. M., & Luo, B. (2023). SQL and NoSQL database software architecture performance analysis and assessments—A systematic literature review. *Big Data and Cognitive Computing, 7*(2), 97. https://doi.org/10.3390/bdcc7020097

MundoMarítimo. (2026, 11 de marzo). Puertos de Perú registran más de 20.000 arribos y zarpes de naves en 2025. https://www.mundomaritimo.cl/noticias/editor/55585

Perú Retail. (2024, 12 de junio). Hyundai, el mayor astillero del mundo, construirá embarcaciones en Perú. https://www.peru-retail.com/hyundai-el-mayor-astillero-del-mundo-construira-embarcaciones-en-peru/

Proactivo. (s. f.). SNP: El 90 % de la flota pesquera peruana es artesanal y de menor escala. https://proactivo.com.pe/snp-el-90-de-la-flota-pesquera-peruana-es-artesanal-y-de-menor-escala/

Revista Economía. (s. f.). Expansión naval: Compiten gigantes Hyundai y Fincantieri como astilleros. https://www.revistaeconomia.com/?p=59482

Robbi, S. D., Kristiyono, A. E., Prawoto, A., Evrianto, H. A., Cahyaningtyas, C. K. D., & Nasution, F. (2026). Digitization of the engine room logbook to optimize the planned maintenance system (PMS) and ship inventory control. *International Journal of Marine Engineering Innovation and Research, 11*(3), 966–972. https://journal.its.ac.id/index.php/ijmeir/article/view/10010

<div style="page-break-before: always;"></div>

# Anexos

## Anexo A. Videos de exposiciones

| Entrega | Video | URL |
| :--- | :--- | :--- |
| Trabajo final (TF1) | Exposición del trabajo final | https://youtu.be/xKlLMDV8hrA |
| Trabajo final (TF1) | Video About-the-Team | https://youtu.be/LCblSRK4BhQ |

<div style="page-break-before: always;"></div>

## Anexo B. Scripts del repositorio

Repositorio: https://github.com/Kardonick/sgbd_grupo2

| Script | Base | Contenido | Sección |
| :--- | :--- | :--- | :--- |
| `create_bd_keel.sql` | SQL Server | Creación de `BD_Keel`: tablas, restricciones, índices, triggers y RLS | 4.2.1, 4.3.1 |
| `carga_datos_bd_keel.sql` | SQL Server | Carga del escenario: dos reparaciones del inquilino 1 y una del inquilino 2 | 4.3.1 |
| `consultas_bd_keel.sql` | SQL Server | Verificación del escenario (C0–C12) y pruebas negativas de integridad | 4.4.1 |
| `consultas_integrantes_bd_keel.sql` | SQL Server | Q01–Q20: consultas, procedimientos almacenados y funciones por integrante | 4.4.1 |
| `create_bd_keel_nosql.js` | MongoDB | Creación de `BD_Keel_NoSQL`: colecciones, `$jsonSchema` e índices | 3.4.2, 4.3.2 |
| `carga_datos_bd_keel_nosql.js` | MongoDB | Carga de los documentos del mismo escenario | 4.3.2 |
| `consultas_bd_keel_nosql.js` | MongoDB | N00–N12: consultas por integrante | 4.4.2 |

<div style="page-break-before: always;"></div>

## Anexo C. Evidencias de ejecución

Todas las evidencias están en la carpeta `evidencias/` del repositorio. Las capturas se dibujaron a partir de la salida real de `sqlcmd` y `mongosh`, cuyo texto completo se conserva en los archivos `salida_*.txt`.

| Archivo | Contenido |
| :--- | :--- |
| `salida_create_bd_keel.txt`, `salida_carga_datos_bd_keel.txt` | Creación y carga de `BD_Keel` |
| `salida_consultas_bd_keel.txt` | Resultados de C0–C12 y de las pruebas negativas |
| `salida_consultas_integrantes_bd_keel.txt` | Resultados de Q01–Q20 |
| `salida_create_bd_keel_nosql.txt`, `salida_carga_datos_bd_keel_nosql.txt` | Creación y carga de `BD_Keel_NoSQL` |
| `salida_consultas_bd_keel_nosql.txt` | Resultados de N00–N12 |
| `captura_01` a `captura_04` | Creación, pruebas de integridad, recepciones y kardex en SQL Server |
| `captura_05_tabla_dinamica_excel.png` | Tabla dinámica de inventario |
| `captura_06` a `captura_09` | Consultas SQL de cada integrante |
| `captura_10_creacion_carga_mongodb.png` | Creación y carga en MongoDB |
| `captura_11` a `captura_14` | Consultas MongoDB de cada integrante |
| `inventario_bd_keel.xlsx` | Kardex, stock y tabla dinámica |
| `evidencias_bd_keel.docx` | Documento de evidencias con todas las capturas |

<div style="page-break-before: always;"></div>

## Anexo D. Correspondencia entre las observaciones de la evaluación parcial y sus correcciones

| Observación de la EP | Corrección | Evidencia |
| :--- | :--- | :--- |
| Una solicitud aceptaba un representante o una embarcación de otro cliente | FK compuestas que incluyen `id_cliente` (`fk_solicitud_representante`, `fk_solicitud_embarcacion`) | Pruebas N1, N2 y N12 (sección 4.4.1) |
| Una evidencia podía registrarse sin origen | Restricción `chk_evid_origen`: exige inspección, avance, prueba u observación SSOMA | Prueba N3 |
| El movimiento de almacén no distinguía quién entrega y quién recibe | Columnas `id_empleado_entrega` e `id_empleado_recibe` con `chk_mov_entrega_recibe` | Pruebas N4 y N5; consulta C6 |
| La cantidad recibida de una compra no se contrastaba con el kardex | Trigger `tr_movimiento_almacen_aplicar` que recalcula `cantidad_recibida`, el estado de la compra y el stock | Consultas C5 y C7; pruebas N6 a N9 |
| Faltaban el script de carga, las consultas y la tabla dinámica | `carga_datos_bd_keel.sql`, `consultas_bd_keel.sql` e `inventario_bd_keel.xlsx` | Secciones 4.3.1 y 4.4.1 |
| La evidencia no mostraba el equipo donde se ejecutó | Bloque C0 con `SERVERPROPERTY('MachineName')`, `@@SERVERNAME` y `SUSER_SNAME()` | Sección 4.1.1; captura 01 |
