# Keel: base de datos para la gestión de reparaciones navales

Proyecto del curso **SW609 Sistemas de Gestión de Base de Datos** (UNI, 2026-2), desarrollado por la startup **DALERST** (Grupo 2).

Keel es una plataforma SaaS multi-inquilino para talleres que reparan y mantienen embarcaciones. Cubre el ciclo completo de una reparación: solicitud del cliente, inspección, cotización, orden de servicio, trabajos y avances, almacén y compras, pruebas técnicas, SSOMA, informe técnico, cobranza y cierre. La solución combina dos bases:

- **SQL Server** (`BD_Keel`): la operación transaccional, con 25 tablas, 70 claves foráneas, triggers y seguridad a nivel de filas (RLS) por inquilino.
- **MongoDB** (`BD_Keel_NoSQL`): inspecciones técnicas, bitácoras de campo e informes técnicos, con validación `$jsonSchema`.

## Informe

El informe completo del trabajo final (TF1) está en [`Informe TP1 - SW609 Sistemas de Gestión de Base de Datos.md`](Informe%20TP1%20-%20SW609%20Sistemas%20de%20Gesti%C3%B3n%20de%20Base%20de%20Datos.md). Las versiones en Word y PDF están en [`informe/`](informe/).

## Estructura del repositorio

| Ruta | Contenido |
| :--- | :--- |
| `create_bd_keel.sql` | Creación de `BD_Keel`: tablas, restricciones, índices, triggers y RLS |
| `carga_datos_bd_keel.sql` | Carga del escenario de prueba (dos reparaciones del inquilino 1 y una del inquilino 2) |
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
sqlcmd -S .\SQLEXPRESS -E -W -s "|" -i consultas_bd_keel.sql
sqlcmd -S .\SQLEXPRESS -E -W -s "|" -i consultas_integrantes_bd_keel.sql

mongosh --quiet create_bd_keel_nosql.js
mongosh --quiet carga_datos_bd_keel_nosql.js
mongosh --quiet consultas_bd_keel_nosql.js
```

Los scripts de creación recrean las bases desde cero y los de consultas no dejan cambios en los datos, así que todo puede ejecutarse varias veces.

## Equipo

| Código | Integrante | Módulo |
| :--- | :--- | :--- |
| 20240243J | Castro Aguirre Lenin Giomar (Team Leader) | Clientes, solicitudes y cotizaciones |
| 20244028F | Nuñez Villazana Franz Pool | Órdenes, trabajos y avances |
| 20244011F | Puris Ricaldi Roy Farid | Almacén, kardex y compras |
| 20232156D | Ramos Jacay Dair David | Calidad, SSOMA, cobranza y cierre |

## Flujo de trabajo

El repositorio sigue GitFlow: las funcionalidades se desarrollan en ramas `feature/*` que se integran a `develop`, y `develop` se integra a `main` en cada entrega. Los mensajes de commit siguen [Conventional Commits](https://www.conventionalcommits.org/es/v1.0.0/).
