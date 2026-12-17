# Digital Operations Hub

**Caso de estudio independiente | Operaciones digitales, RevOps y Business Intelligence**

**Estado:** borrador de portfolio. Diseño y artefactos preparados; validación en SQL Server, Power BI y Power Automate pendiente.

## Contexto

Una consultora digital pequeña necesita gestionar solicitudes de pymes, oportunidades comerciales y proyectos de transformación. La información puede quedar distribuida entre correos, documentos y hojas de cálculo, con visibilidad limitada sobre el seguimiento comercial, la documentación pendiente y el rendimiento operativo.

## Objetivo

Diseñar un flujo demostrativo que conecte la gestión comercial con la ejecución de proyectos y el análisis de resultados, mejorando la trazabilidad y la disponibilidad de indicadores.

## Solución propuesta

El caso se organiza en cinco componentes:

1. **CRM y Revenue Operations:** empresas, contactos, negocios, etapas y próximos pasos en HubSpot.
2. **Gestión operativa:** proyectos, tareas, documentos, responsables y estados.
3. **Datos:** modelo relacional en SQL Server con identificadores internos y referencias externas separadas.
4. **Business Intelligence:** indicadores comerciales y operativos en Power BI.
5. **Automatización:** alerta de oportunidades abiertas sin próximo paso, con revisión humana y registro de errores.

## Flujo de proceso

Solicitud de una pyme → registro y calificación en CRM → seguimiento de oportunidad → alta del proyecto tras el cierre comercial → control de documentos y tareas → consolidación SQL → dashboard de gestión.

La automatización se limita a detectar y notificar. No aprueba documentación, no modifica etapas comerciales y no cierra negocios por sí sola.

## Tecnologías

- HubSpot CRM
- SQL Server / T-SQL
- Power BI / DAX
- Microsoft Power Automate (diseño documentado, despliegue pendiente)
- GitHub y GitHub Actions

## Alcance implementado en el repositorio

- Arquitectura y procedimiento operativo documentados.
- Esquema relacional y seed SQL con datos sintéticos.
- Consultas de pipeline, primer contacto, documentos, tareas, cumplimiento de fechas y calidad de datos.
- Diccionario de KPI y medidas DAX iniciales.
- Diseño de flujo de alertas.
- Pruebas automáticas de integridad de artefactos en GitHub Actions.

## Indicadores definidos

- Oportunidades abiertas y valor del pipeline por moneda.
- Tiempo medio de primer contacto.
- Oportunidades sin próximo paso.
- Proyectos activos y tiempo de ciclo.
- Documentos pendientes u observados.
- Tareas vencidas.
- Cumplimiento de fechas objetivo.

## Datos y resultados

Se utilizan exclusivamente organizaciones, contactos, operaciones y métricas ficticios. Dos empresas, dos contactos y dos negocios fueron creados como registros de demostración en el portal privado de HubSpot. Los datos adicionales de proyectos, documentos y tareas permanecen en el entorno SQL sintético.

**No se han medido mejoras operativas ni resultados comerciales reales.** El dashboard y la automatización deben ejecutarse y validarse antes de presentar resultados cuantitativos. No se atribuyen ahorros, aumentos de conversión ni reducciones de tiempos sin evidencia.

## Evidencia

- [Repositorio del proyecto](https://github.com/mat96-tech/digital-operations-hub)
- [Arquitectura](../docs/architecture.md)
- [Procedimiento operativo](../docs/sop-lead-to-delivery.md)
- [Modelo SQL](../database/schema.sql)
- [Consultas SQL](../database/queries.sql)
- [Medidas DAX](../powerbi/measures.dax)
- [Estado de implementación](../docs/implementation-status.md)

## Competencias demostradas

Optimización y documentación de procesos, CRM y RevOps, modelado de datos relacional, consultas SQL, definición de KPI, diseño de dashboards, automatización con controles y gestión de un proyecto digital de alcance acotado.

---

*Proyecto personal independiente. No representa una implementación productiva ni experiencia laboral para un cliente real.*
