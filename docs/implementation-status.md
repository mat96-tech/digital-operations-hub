# Estado de implementación — Digital Operations Hub

**Última actualización:** 20 de diciembre de 2026

[English status](implementation-status.en.md)  
**Repositorio:** [mat96-tech/digital-operations-hub](https://github.com/mat96-tech/digital-operations-hub)  
**Rama de trabajo:** codex/local-sql-alert  
**Visibilidad:** pública

## Completado en el repositorio

- Modelo SQL Server, esquema repetible, datos sintéticos y consultas analíticas.
- Diccionario de KPI, medidas DAX y especificación de integración.
- Guías operativas y borradores del caso de estudio en español e inglés, actualizados con el estado real y sus limitaciones.
- Alternativa local sin conectores prémium: script de solo lectura, instalador y guía para Windows Task Scheduler, en automation/local-sql-alert.ps1, automation/install-local-sql-alert.ps1, automation/install-local-sql-alert.cmd y automation/local-sql-alert.md.

## Completado en la computadora, según las comprobaciones comunicadas por el usuario

- SQL Server Developer y SSMS instalados; el usuario confirmó conexión al motor local y creación de DigitalOperationsHub.
- Esquema y seed ejecutados. Después de corregir nombres de columnas, el usuario informó que las consultas finalizaron correctamente y mostraron resultados.
- Tablas importadas en Power BI y relaciones configuradas por claves internas.
- Informe guardado con páginas Overview, Revenue Operations, Delivery Operations y Document Control; el usuario informó que las tarjetas, gráficos, segmentación y medidas principales funcionan.
- Medida de tiempo promedio hasta primer contacto informada como 1,15 horas; el porcentaje de cumplimiento se configuró en formato porcentual.
- En HubSpot se comprobaron seis registros ficticios vinculados al caso. El informe usa una muestra acotada y datos sintéticos locales; no hay sincronización automática entre HubSpot y SQL Server.

Esta sección resume las validaciones del usuario; no afirma que esta sesión haya ejecutado SSMS o Power BI localmente.

## Automatización sin Premium

La cuenta de Power Automate muestra que los conectores prémium y locales no están disponibles. Para mantener el costo en cero, la implementación cambia a Windows PowerShell 5.1 y el Programador de tareas:

- Consulta solo sales.Deal en localhost / DigitalOperationsHub, con autenticación integrada de Windows.
- Detecta negocios abiertos sin NextStepAt y muestra un aviso local.
- Deja bitácora local y evita repetir un aviso para el mismo negocio en el mismo día.
- No escribe en SQL Server ni HubSpot, no usa gateway, API, token ni conectores prémium.

**Estado:** el usuario informó una ejecución programada a las 09:00 con resultado `0x0`. El registro compartido indica una consulta completada, un negocio abierto sin próximo paso, una alerta nueva y una solicitud de notificación de Windows. La visualización del aviso no quedó confirmada.

## Cierre del demostrador

- Informe de cuatro páginas presentado en Notion en español e inglés.
- Documentación técnica en ambos idiomas y ejemplos SQL y DAX disponibles en el repositorio.
- La tarea depende del equipo local, SQL Server y la sesión de Windows configurada. La revisión de las excepciones es manual.

El alcance es un proyecto personal con datos sintéticos. No se midieron beneficios comerciales reales.

## Seguridad y alcance

No incluir contraseñas, tokens, credenciales ni datos reales de clientes en GitHub. El script registra solo IDs internos, etapa y origen. La automatización no crea tareas ni cambia etapas o estados de negocio.