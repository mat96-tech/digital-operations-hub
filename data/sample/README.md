# Datos de demostración

El conjunto de datos inicial está centralizado en `database/seed.sql` para preservar las claves y relaciones entre tablas.

## Reglas
- No incorporar exportaciones reales de HubSpot ni datos de clientes, empleadores o contactos reales.
- No utilizar correos o teléfonos reales.
- Los importes, fechas, sectores y estados de ejemplo son inventados y no representan acuerdos comerciales.
- Los IDs SQL son claves locales. Los IDs externos en las seis filas marcadas como `HUBSPOT` corresponden a los seis registros ficticios ya creados para este proyecto.
- Las filas `LOCAL_SEED` existen exclusivamente en el entorno SQL de demostración y no se han cargado a HubSpot.

## Datos cargados
- 4 empresas
- 4 contactos
- 5 negocios
- 2 proyectos
- 5 documentos
- 5 tareas
- 5 eventos de actividad

Los scripts se pueden ejecutar desde SQL Server Management Studio siguiendo `database/README.md`.

El negocio local de Litoral con etapa `qualifiedtobuy` y `NextStepAt` vacío es un registro de prueba para la especificación de alertas de `automation/flow-spec.md`.
