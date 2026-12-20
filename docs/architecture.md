# Arquitectura de la solución

[Documentación en inglés](architecture.en.md) · [README](../README.md)

## Propósito

Dar a una consultora digital ficticia una visión trazable de oportunidades comerciales, proyectos, documentos y resultados.

## Componentes y responsabilidades

| Componente | Responsabilidad |
|---|---|
| HubSpot CRM | Registros de demostración de empresas, contactos y negocios |
| SQL Server | Modelo relacional y consultas analíticas comerciales y operativas |
| Power BI Desktop | Vistas del informe y medidas DAX |
| PowerShell y Programador de tareas de Windows | Alerta diaria de solo lectura y registro local |
| Revisión humana | Decisiones sobre documentos, próximos pasos y excepciones |

## Flujo lógico

1. Registrar una consulta, empresa y contacto.
2. Calificar la oportunidad y asignar un próximo paso.
3. Seguir el negocio en el CRM.
4. Representar la entrega mediante un proyecto, tareas y documentos.
5. Cargar los registros de demostración en el modelo SQL mediante un proceso controlado.
6. Revisar indicadores en Power BI.
7. Revisar las alertas de negocios abiertos sin próximo paso.

## Datos e integración

Las claves internas de SQL relacionan empresas, contactos, negocios, proyectos, tareas y documentos. Los identificadores externos del CRM se conservan por separado. Los importes se analizan por moneda.

La muestra de HubSpot y los escenarios locales usan datos ficticios. El demostrador no incluye sincronización en vivo entre ambos sistemas. Los escenarios exclusivamente locales se identifican como `LOCAL_SEED`.

## Informe y automatización

El informe contiene las vistas Overview, Revenue Operations, Delivery Operations y Document Control. Las medidas muestran conteos, tiempos e importes separados por moneda.

La tarea local consulta negocios abiertos sin fecha de próximo paso y registra el resultado. El usuario informó una ejecución a las 09:00 con consulta completada y solicitud de notificación en el registro. La revisión sigue a cargo de una persona.

## Límites

El proyecto es un prototipo de portfolio con datos sintéticos. No incluye integración CRM productiva, aprobación automática de documentos o pagos ni mejoras empresariales medidas. Power Automate se evaluó durante la planificación. La alerta implementada utiliza herramientas locales de Windows.

## Material relacionado

[Procedimiento operativo](sop-lead-to-delivery.md) · [Guía de alerta local](../automation/local-sql-alert.md) · [Consultas SQL](../database/queries.sql) · [Medidas DAX](../powerbi/measures.dax)
