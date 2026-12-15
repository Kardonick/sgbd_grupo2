# Keel: base de datos para la gestión de reparaciones navales

Proyecto del curso **SW609 Sistemas de Gestión de Base de Datos** (UNI, 2026-2), desarrollado por la startup **DALERST** (Grupo 2).

Keel es una plataforma SaaS multi-inquilino para talleres que reparan y mantienen embarcaciones. Cubre el ciclo completo de una reparación: solicitud del cliente, inspección, cotización, orden de servicio, trabajos y avances, almacén y compras, pruebas técnicas, SSOMA, informe técnico, cobranza y cierre. La solución combina dos bases:

- **SQL Server** (`BD_Keel`): la operación transaccional, con 26 tablas, 72 claves foráneas, triggers y seguridad a nivel de filas (RLS) por inquilino.
- **MongoDB** (`BD_Keel_NoSQL`): inspecciones técnicas, bitácoras de campo e informes técnicos, con validación `$jsonSchema`.

## Informe

El informe completo del trabajo final (TF1) está en [`Informe TP1 - SW609 Sistemas de Gestión de Base de Datos.md`](Informe%20TP1%20-%20SW609%20Sistemas%20de%20Gesti%C3%B3n%20de%20Base%20de%20Datos.md). Las versiones en Word y PDF están en [`informe/`](informe/).

## Estructura del repositorio

| Ruta | Contenido |
| :--- | :--- |
| `create_bd_keel.sql` | Creación de `BD_Keel`: tablas, restricciones, índices, triggers y RLS |
| `carga_datos_bd_keel.sql` | Carga del escenario de prueba (dos reparaciones del inquilino 1 y una del inquilino 2) |
| `carga_volumen_bd_keel.sql` | Opcional, prueba de volumen: crea el inquilino 3 con 333.000 filas (ids fijos 100001 en adelante) y mide el tiempo de carga |
| `consultas_bd_keel.sql` | Verificación del escenario (C0–C12) y pruebas negativas de integridad |
| `consultas_integrantes_bd_keel.sql` | Q01–Q20: consultas, procedimientos almacenados y funciones por integrante |
| `create_bd_keel_nosql.js` | Creación de `BD_Keel_NoSQL`: colecciones, `$jsonSchema` e índices |
| `carga_datos_bd_keel_nosql.js` | Carga de los documentos del mismo escenario |
| `consultas_bd_keel_nosql.js` | N00–N12: consultas MongoDB por integrante |
| `images/` | Diagramas lógico, físico y de documentos, y figuras del informe |
| `diagramas/` | `bd_keel.erd.json`: diagrama físico para la extensión ERD Editor de Visual Studio Code |
| `entrega/` | Archivo .zip de artefactos del TF1 y plantilla del informe de participación (la llena el Team Leader) |
| `informe/` | Informe del trabajo final (TF1) en Word y PDF, generado a partir del Markdown |
| `presentacion/` | Presentación de la exposición final (TF1) en PowerPoint y PDF, con notas del orador |
| `evidencias/` | Salidas reales de ejecución, capturas, Excel con tabla dinámica y documento Word de evidencias |

## Requisitos

- Microsoft SQL Server 2022 o 2025 (Express o Developer) y `sqlcmd`.
- MongoDB Server 8 o superior y MongoDB Shell (`mongosh`).

## Ejecución

```bat
sqlcmd -S .\SQLEXPRESS -E -b -i create_bd_keel.sql
sqlcmd -S .\SQLEXPRESS -E -b -i carga_datos_bd_keel.sql
REM Opcional, prueba de volumen (inquilino 3, 333.000 filas):
sqlcmd -S .\SQLEXPRESS -E -b -i carga_volumen_bd_keel.sql
sqlcmd -S .\SQLEXPRESS -E -W -s "|" -i consultas_bd_keel.sql
sqlcmd -S .\SQLEXPRESS -E -W -s "|" -i consultas_integrantes_bd_keel.sql

mongosh --quiet create_bd_keel_nosql.js
mongosh --quiet carga_datos_bd_keel_nosql.js
mongosh --quiet consultas_bd_keel_nosql.js

# Opcional: carga de 100 000 documentos del inquilino 3
mongosh --quiet carga_volumen_bd_keel_nosql.js
```

Los scripts de creación recrean las bases desde cero y los de consultas no dejan cambios en los datos, así que todo puede ejecutarse varias veces.

## Métricas de rendimiento

Cada optimización siguió el ciclo **medir → analizar el plan real → optimizar → volver a medir**, con `SET STATISTICS IO/TIME` y el plan de ejecución real de SSMS en SQL Server, y `explain("executionStats")` en MongoDB. La métrica principal son las lecturas lógicas (páginas de 8 KB), que no cambian entre ejecuciones ni entre equipos.

<p align="center"><img src="images/metricas-rendimiento.png" alt="Lecturas lógicas antes y después de optimizar" width="85%"></p>

| Caso | Antes | Después | Cambio | Optimización y análisis |
| :--- | ---: | ---: | ---: | :--- |
| Q01 `sp_reporte_embudo_comercial`, escenario base (3 solicitudes) | 14 | 14 | 0 % | Con tan pocas filas el índice no cambia el plan: hay que medir con volumen. |
| Q01 con 12.002 solicitudes (lecturas de `solicitud`) | 164 | 19 | **−88 %** | `ix_solicitud_tenant_fecha`: de `Clustered Index Scan` a `Index Seek` sobre las 34 filas del rango. |
| `UPDATE` de una cotización sin y con `tr_cotizacion_historial` | 4 | 10 | +6 | Costo aceptado: auditar cada cambio de estado en el motor. Una cotización cambia de estado pocas veces. |
| Historial de una cotización entre 9.009 eventos | 58 | 2 | **−97 %** | `ix_cotizacion_historial_cot`: de `Clustered Index Scan` a `Index Seek`. |
| N03 MongoDB, historial de inspecciones de una nave | — | 1 / 1 | — | `IXSCAN` sobre `ix_insp_tenant_embarcacion_fecha`: un documento examinado por cada documento devuelto. |
| Q07 `sp_reporte_carga_tecnicos` (cursor), índice original frente a `INCLUDE` | 60 | 46 | **−23 %** | El `INCLUDE` quita el *Key Lookup* sobre `participacion_trabajo`. La misma consulta por conjuntos lee 24, porque no copia el resultado a una tabla de trabajo. |

El análisis completo está en la sección 4.4.3 del informe. Las mediciones están en [`evidencias/mediciones_sql.txt`](evidencias/mediciones_sql.txt), y los planes (`.sqlplan`), capturas y scripts de medición (`medir_*.sql`), en [`evidencias/`](evidencias/). Los datos de volumen se agregan en una transacción que se revierte, así que la carga del escenario no cambia.

### Prueba de volumen: SQL Server frente a MongoDB

Los scripts opcionales `carga_volumen_bd_keel.sql` y `carga_volumen_bd_keel_nosql.js` cargan el inquilino 3 con **333.000 filas** en SQL Server y **100.000 documentos** en MongoDB. Las dos bases se midieron en el mismo equipo, con los mismos datos y la mediana de cinco ejecuciones:

| Caso | Motor | Sin índice | Con índice | Operador |
| --- | --- | ---: | ---: | --- |
| V2 · historial de la embarcación 100001 | SQL Server | 1.224 lecturas | 212 lecturas | Clustered Index Scan → Index Seek |
| | MongoDB | 30.002 documentos | 30 documentos | COLLSCAN → IXSCAN |
| V3 · avance de la orden 100001 | SQL Server | 1.723 lecturas | 35 lecturas | Clustered Index Scan → Index Seek |
| | MongoDB | 50.005 documentos | 3 documentos | COLLSCAN → IXSCAN |

La carga tardó 5,0 s en SQL Server y 6,7 s en MongoDB. En espacio, SQL Server reservó 54,5 MiB y MongoDB ocupó 10,3 MiB en disco gracias a la compresión. El análisis está en la sección 4.4.4 del informe; las mediciones, en [`evidencias/mediciones_volumen_sql.txt`](evidencias/mediciones_volumen_sql.txt) y [`evidencias/mediciones_volumen_nosql.txt`](evidencias/mediciones_volumen_nosql.txt).

## Equipo

| Código | Integrante | Módulo |
| :--- | :--- | :--- |
| 20240243J | Castro Aguirre Lenin Giomar (Team Leader) | Clientes, solicitudes y cotizaciones |
| 20244028F | Nuñez Villazana Franz Pool | Órdenes, trabajos y avances |
| 20244011F | Puris Ricaldi Roy Farid | Almacén, kardex y compras |
| 20232156D | Ramos Jacay Dair David | Calidad, SSOMA, cobranza y cierre |

## Flujo de trabajo

El repositorio sigue GitFlow: las funcionalidades se desarrollan en ramas `feature/*` que se integran a `develop`, y `develop` se integra a `main` en cada entrega. Los mensajes de commit siguen [Conventional Commits](https://www.conventionalcommits.org/es/v1.0.0/).
