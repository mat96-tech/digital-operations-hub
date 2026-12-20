# Digital Operations Hub

**Caso de estudio independiente | Operaciones digitales, RevOps y Business Intelligence**

**Estado:** demostrador implementado con SQL Server, Power BI y una alerta local programada. El informe tiene cuatro páginas.

## Contexto

Una consultora digital pequeña necesita gestionar solicitudes de pymes, oportunidades comerciales y proyectos de transformación. Si la información queda repartida entre correo, documentos y hojas de cálculo, se vuelve más difícil seguir los próximos pasos comerciales, controlar documentación y entender el estado de los proyectos.

## Objetivo

Construir un demostrador que conecte el seguimiento comercial con la gestión de proyectos y el análisis operativo, con un modelo de datos claro, métricas revisables y una alerta local de seguimiento.

## Solución implementada

1. **CRM y Revenue Operations:** muestra de empresas, contactos y negocios en HubSpot.
2. **Gestión operativa:** proyectos, tareas, documentos, responsables y estados en la base local.
3. **Datos:** modelo relacional de SQL Server con claves internas y referencias externas separadas.
4. **Business Intelligence:** informe de Power BI con páginas Overview, Revenue Operations, Delivery Operations y Document Control.
5. **Automatización:** PowerShell y Programador de tareas de Windows para alertar sobre negocios abiertos sin próximo paso, con registro local.

El flujo conceptual va desde la solicitud comercial hasta su seguimiento, ejecución operativa y lectura de indicadores. Para este demostrador, los registros de HubSpot y SQL no se sincronizan en vivo: se utilizaron seis registros ficticios del CRM y datos sintéticos locales para las partes operativas.

La automatización detecta y notifica. No aprueba documentos, crea tareas en HubSpot, cambia etapas ni cierra negocios.

## Tecnologías

- HubSpot CRM
- SQL Server / T-SQL
- Power BI / DAX
- Windows PowerShell 5.1 y Programador de tareas
- GitHub y GitHub Actions

Se evaluó Power Automate, pero la cuenta no tiene disponible el conector prémium/local requerido. Para evitar costos, la alerta se implementó como una alternativa que se ejecuta en la PC y consulta SQL con autenticación de Windows.

## Alcance y validación

- Esquema relacional, seed sintético y consultas analíticas preparados y ejecutados por el usuario en SQL Server; el usuario informó que las consultas finalizaron sin errores.
- Tablas importadas y relaciones configuradas en Power BI.
- El usuario informó que las tarjetas, visualizaciones, medidas y segmentación del informe funcionan.
- La alerta local se instaló en el Programador de tareas. El usuario informó una ejecución programada a las 09:00 con resultado `0x0`. El registro confirmó la consulta y la solicitud de notificación.

## Indicadores definidos

- Oportunidades abiertas por etapa y origen.
- Importe del pipeline separado por moneda.
- Tiempo promedio hasta primer contacto.
- Oportunidades sin próximo paso.
- Proyectos activos y tiempo de ciclo.
- Documentos por estado.
- Tareas vencidas.
- Cumplimiento de fechas objetivo.

## Datos, resultados y límites

El caso usa registros ficticios de HubSpot y datos sintéticos en SQL Server. El informe es una muestra acotada; no constituye una integración en vivo entre ambos sistemas.

El usuario observó valores de demostración, entre ellos un tiempo promedio de primer contacto de 1,15 horas. Esos números describen únicamente el seed y no resultados empresariales reales. No se midieron mejoras operativas, ahorros, aumentos de conversión ni reducciones de tiempos.

La tarea programada consulta SQL a las 09:00 hora local, si la computadora está disponible, la sesión de Windows está iniciada y SQL Server funciona. Si se pierde la hora programada, Windows puede ejecutar la tarea cuando vuelva a estar disponible. El registro confirma la solicitud de notificación. No se confirmó que el aviso fuera visible en esa ejecución.

## Evidencia

- [Repositorio del proyecto](https://github.com/mat96-tech/digital-operations-hub)
- [Arquitectura](../docs/architecture.md)
- [Procedimiento operativo](../docs/sop-lead-to-delivery.md)
- [Modelo SQL](../database/schema.sql)
- [Consultas SQL](../database/queries.sql)
- [Medidas DAX](../powerbi/measures.dax)
- [Guía de automatización local](../automation/local-sql-alert.md)
- [Estado de implementación](../docs/implementation-status.md)

El [caso visual en Notion](https://matiaslebrero.notion.site/Digital-Operations-Hub-Caso-de-estudio-43a3ee76c43e815b8b8ade3489fea3ca) incluye las cuatro vistas del informe y un explorador ilustrativo.

## Competencias demostradas

Documentación y mejora de procesos, CRM y RevOps, modelado relacional, SQL, definición de KPI, diseño de dashboards, automatización local con controles y comunicación explícita de limitaciones.

---

*Proyecto personal independiente. No representa una implementación productiva ni un trabajo realizado para un cliente real.*
