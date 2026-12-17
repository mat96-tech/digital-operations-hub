# Base de datos — SQL Server

## Archivos
- `schema.sql`: crea los esquemas y tablas; incluye comprobaciones de existencia para tablas, columnas e índices; puede volver a ejecutarse sobre la misma base.
- `seed.sql`: inserta datos sintéticos con claves conocidas; solo inserta claves ausentes.
- `queries.sql`: consultas de control y KPI iniciales.

## Ejecución en SQL Server Management Studio
1. Crear una base de datos local llamada `DigitalOperationsHub`.
2. Seleccionar esa base.
3. Ejecutar `schema.sql`.
4. Ejecutar `seed.sql`.
5. Ejecutar las consultas de `queries.sql`.

No ejecutar estos scripts en una base productiva ni en bases de empleadores/clientes.

## Datos y trazabilidad
- Atlas, Nexo, Laura, Diego y los dos negocios relacionados corresponden a los seis registros ficticios creados previamente en el portal privado de HubSpot. Sus IDs externos se conservan en `ExternalRecordId` para una futura reconciliación.
- Marea Retail, Litoral Gestión, sus oportunidades (incluida una abierta sin próximo paso) y los proyectos asociados son datos locales de demostración. No existen en HubSpot ni se sincronizan.
- Los importes de Marea y Litoral son inventados. Están expresados en ARS y USD respectivamente: los informes deben agrupar por moneda y no sumarlos.
- No hay correos, teléfonos, adjuntos ni datos personales reales en el conjunto.

## Reinicio de laboratorio
Para reiniciar el entorno, hacerlo únicamente sobre la base local de este proyecto. No se incluye un script de borrado automático para evitar eliminar datos por error.


## Convención de fechas
Los campos `DATETIME2` del modelo se interpretan como UTC. Power BI debe convertirlos a la zona de presentación requerida. Los campos `DATE` son fechas de negocio sin componente horario.
