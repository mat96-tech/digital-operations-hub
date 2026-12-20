# Digital Operations Hub

> Portfolio documentation is available in [English](https://github.com/mat96-tech/digital-operations-hub/blob/codex/local-sql-alert/README.en.md) and [Español](https://github.com/mat96-tech/digital-operations-hub/blob/codex/local-sql-alert/README.md). The complete demonstrator and its files are on the [project branch](https://github.com/mat96-tech/digital-operations-hub/tree/codex/local-sql-alert).

[English documentation](https://github.com/mat96-tech/digital-operations-hub/blob/codex/local-sql-alert/README.en.md) · [Caso de estudio en español](https://github.com/mat96-tech/digital-operations-hub/blob/codex/local-sql-alert/portfolio/case-study-es.md)

**Caso de estudio independiente | Operaciones digitales, RevOps, automatización y BI**

Digital Operations Hub es un proyecto de portfolio que modela cómo una consultora digital ficticia puede ordenar su operación comercial y de entrega: desde la entrada de un potencial cliente hasta el seguimiento del proyecto y el análisis de resultados.

El objetivo es demostrar competencias aplicadas en **CRM y Revenue Operations, gestión de procesos, datos, SQL, automatización y Business Intelligence**, con un alcance acotado y documentación verificable.

> **Naturaleza del proyecto:** caso de estudio personal e independiente. Las organizaciones, contactos, operaciones y métricas de demostración son ficticios o sintéticos. No representa trabajo realizado para un empleador o cliente real ni utiliza información confidencial de experiencias anteriores.

## 1. Problema que aborda

Una consultora pequeña recibe solicitudes de empresas, pero trabaja con información dispersa: contactos sin seguimiento uniforme, documentos en distintos lugares, poca visibilidad sobre el estado de cada oportunidad y reportes manuales.

El proyecto propone un flujo único y trazable:

1. Registrar y calificar oportunidades en HubSpot.
2. Asociar empresas, contactos y negocios.
3. Convertir oportunidades ganadas en proyectos operativos.
4. Registrar documentos, responsables, estados y fechas.
5. Consolidar datos estructurados en SQL Server.
6. Analizar el desempeño mediante Power BI.
7. Incorporar automatizaciones con validación humana en los pasos sensibles.

## 2. Arquitectura funcional

HubSpot aporta una muestra comercial. SQL Server organiza los datos sintéticos de ventas y operaciones mediante claves internas. Power BI utiliza el modelo y las medidas DAX para presentar las cuatro vistas del informe.

Una tarea local de PowerShell consulta los negocios abiertos sin próximo paso y registra el resultado. El seguimiento queda a cargo de una persona. La carga de datos fue controlada y no existe sincronización en vivo entre HubSpot y SQL Server.

## 3. Alcance del MVP

| Módulo | Resultado esperado |
|---|---|
| CRM / RevOps | Empresas, contactos, negocios, etapas y criterios de seguimiento |
| Operaciones | Flujo de proyectos, responsables, documentos y estados |
| Datos | Modelo relacional en SQL Server y conjunto de datos sintético |
| SQL | Consultas para pipeline, tiempos, carga operativa y calidad |
| Automatización | Un flujo demostrable con registro de errores y validación humana |
| BI | Dashboard con KPI comerciales y operativos |
| Documentación | Mapa de proceso, SOP, diccionario de métricas y guía de uso |

El MVP prioriza un flujo completo y demostrable antes que una gran cantidad de funciones.

## 4. Explorar los entregables

- [Caso de estudio en español](https://github.com/mat96-tech/digital-operations-hub/blob/codex/local-sql-alert/portfolio/case-study-es.md) · [English case study](https://github.com/mat96-tech/digital-operations-hub/blob/codex/local-sql-alert/portfolio/case-study-en.md)
- [Arquitectura](https://github.com/mat96-tech/digital-operations-hub/blob/codex/local-sql-alert/docs/architecture.md) · [English architecture](https://github.com/mat96-tech/digital-operations-hub/blob/codex/local-sql-alert/docs/architecture.en.md)
- [Procedimiento operativo](https://github.com/mat96-tech/digital-operations-hub/blob/codex/local-sql-alert/docs/sop-lead-to-delivery.md) · [English procedure](https://github.com/mat96-tech/digital-operations-hub/blob/codex/local-sql-alert/docs/sop-lead-to-delivery.en.md)
- [Esquema SQL](https://github.com/mat96-tech/digital-operations-hub/blob/codex/local-sql-alert/database/schema.sql), [datos de prueba](https://github.com/mat96-tech/digital-operations-hub/blob/codex/local-sql-alert/database/seed.sql) y [consultas](https://github.com/mat96-tech/digital-operations-hub/blob/codex/local-sql-alert/database/queries.sql)
- [Guía Power BI](https://github.com/mat96-tech/digital-operations-hub/blob/codex/local-sql-alert/powerbi/README.md) · [English Power BI guide](https://github.com/mat96-tech/digital-operations-hub/blob/codex/local-sql-alert/powerbi/README.en.md) · [Medidas DAX](https://github.com/mat96-tech/digital-operations-hub/blob/codex/local-sql-alert/powerbi/measures.dax)
- [Guía de alerta local](https://github.com/mat96-tech/digital-operations-hub/blob/codex/local-sql-alert/automation/local-sql-alert.md) · [English alert guide](https://github.com/mat96-tech/digital-operations-hub/blob/codex/local-sql-alert/automation/local-sql-alert.en.md)
- [Estado de implementación](https://github.com/mat96-tech/digital-operations-hub/blob/codex/local-sql-alert/docs/implementation-status.md) · [English status](https://github.com/mat96-tech/digital-operations-hub/blob/codex/local-sql-alert/docs/implementation-status.en.md)

Los archivos SQL y DAX son comunes a ambos idiomas. Algunos comentarios y documentos de apoyo permanecen en español.

## 5. Tecnologías utilizadas

- **HubSpot CRM:** muestra de empresas, contactos y negocios.
- **SQL Server:** almacenamiento relacional y consultas analíticas.
- **Power BI Desktop y DAX:** modelo analítico e informe.
- **PowerShell y Programador de tareas de Windows:** alerta local y registro de ejecución.
- **GitHub:** documentación y control de versiones.

Power Automate se evaluó durante la planificación. La alerta implementada utiliza herramientas locales de Windows.

## 6. Datos y privacidad

- Los archivos de `data/sample/` contienen exclusivamente datos sintéticos.
- No subir contraseñas, tokens, claves API, datos personales reales ni exportaciones privadas de CRM.
- Los valores económicos y fechas sintéticos sirven para probar consultas; no deben copiarse a registros de HubSpot como si fueran datos reales.
- Los identificadores internos de la base SQL no son identificadores de HubSpot.
- Antes de publicar capturas, revisar que no aparezcan datos personales, correos, identificadores sensibles o información de cuentas.

## 7. Puesta en marcha

1. Revisar el modelo de datos en `database/schema.sql`.
2. Ejecutar el script en una instancia local de SQL Server.
3. Ejecutar `database/seed.sql` para cargar el conjunto sintético documentado en `data/sample/README.md`.
4. Ejecutar y adaptar las consultas de `database/queries.sql`.
5. Configurar el CRM de demostración en HubSpot, sin alterar propiedades o pipelines existentes sin una decisión explícita.
6. Construir el informe en Power BI a partir de la base local.
7. Documentar una automatización y probarla con datos ficticios.

## 8. Criterios de aceptación del MVP

- El flujo desde lead hasta entrega está documentado.
- Las entidades principales están relacionadas mediante claves.
- Las consultas SQL devuelven indicadores reproducibles.
- El dashboard muestra métricas con definiciones y filtros claros.
- Existe al menos una automatización probada, con manejo de excepciones.
- Se puede explicar qué parte está implementada y qué parte es una propuesta de diseño.

## 9. Estado

**Demostrador implementado.** El usuario informó la ejecución correcta del esquema, datos y consultas SQL, la validación del informe de Power BI y una ejecución programada a las 09:00 con resultado `0x0`. El registro de la tarea indica una consulta completada y una solicitud de notificación. La recepción visual de ese aviso no quedó confirmada. Consultar el [estado de implementación](https://github.com/mat96-tech/digital-operations-hub/blob/codex/local-sql-alert/docs/implementation-status.md).

## 10. Artefactos

El esquema, los datos sintéticos, las consultas, las medidas DAX, las guías y los casos bilingües están disponibles desde la sección 4. Las pruebas automáticas del repositorio revisan artefactos versionados y no sustituyen las comprobaciones locales de SQL Server y Power BI.

## 11. Caso de portfolio

Los casos en español e inglés están en [portfolio](https://github.com/mat96-tech/digital-operations-hub/blob/codex/local-sql-alert/portfolio/case-study-es.md). Las versiones visuales se encuentran en [Notion en español](https://matiaslebrero.notion.site/Digital-Operations-Hub-Caso-de-estudio-43a3ee76c43e815b8b8ade3489fea3ca) y [Notion in English](https://app.notion.com/p/43a3ee76c43e81b58fc4c9440586cfcd). Los indicadores describen datos de demostración. No se midieron mejoras de un cliente real.

