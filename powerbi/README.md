# Power BI — modelo e informe

**Estado:** informe de cuatro páginas creado en Power BI Desktop. El usuario informó que las medidas, visualizaciones y segmentación principales funcionan.

[English guide](README.en.md)

## Requisitos previos

1. Crear la base local `DigitalOperationsHub` y ejecutar `database/schema.sql` y `database/seed.sql`.
2. Confirmar que SQL Server devuelve las cantidades esperadas del seed: 4 empresas, 4 contactos, 5 negocios, 2 proyectos, 5 documentos y 5 tareas.
3. Conectar Power BI Desktop a esa instancia de SQL Server. No guardar credenciales en este repositorio.

Para el primer informe, importar estas tablas:

- `core.Company`
- `core.Contact`
- `sales.Deal`
- `ops.Project`
- `ops.Document`
- `ops.Task`
- `ops.ActivityLog`

Renombrar las tablas en el modelo como `Company`, `Contact`, `Deal`, `Project`, `Document`, `Task` y `ActivityLog`, respectivamente, para usar `measures.dax` sin cambiar sus referencias.

## Relaciones del modelo

Usar claves internas y filtro en una sola dirección, desde el lado 1 al lado *.

| Desde (1) | Hacia (*) | Columna de unión | Estado |
|---|---|---|---|
| Company | Contact | `CompanyKey` | Activa |
| Company | Deal | `CompanyKey` | Activa |
| Company | Project | `CompanyKey` | Activa |
| Contact | Deal | `ContactKey` → `PrimaryContactKey` | Inactiva |
| Deal | Project | `DealKey` | Inactiva |
| Project | Document | `ProjectKey` | Activa |
| Project | Task | `ProjectKey` | Activa |

Las relaciones de Contacto–Negocio y Negocio–Proyecto se dejan inactivas porque existen rutas alternativas de filtro a través de Company. No activar ambas rutas sin revisar el cálculo; para informes por contacto o por negocio, agregar medidas explícitas con `USERELATIONSHIP` y validar el resultado. Evitar filtros bidireccionales.

Dejar `ActivityLog` sin relación directa en el MVP: `EntityType` y `EntityKey` forman una referencia polimórfica, no una clave foránea única. No unir registros por nombres ni por IDs externos de HubSpot.

## Especificación de páginas y visualizaciones

| Página | Visual | Campos o medidas |
|---|---|---|
| Overview | Tarjetas KPI | `Open Deals`, `Active Projects`, `Overdue Tasks`, `Outstanding Documents` |
| Overview | Barras de negocios por etapa | Eje: `Deal[PipelineStage]`; valor: `Open Deals`; leyenda: `Deal[SourceSystem]` |
| Overview | Tabla de seguimiento | `DealName`, empresa, etapa, `NextStepAt`, `NextStepDescription`; filtrar negocios abiertos sin próximo paso |
| Revenue Operations | Matriz de pipeline | Filas: `PipelineName`, `PipelineStage`; columnas: `CurrencyCode`; valor: `Open Pipeline Amount (Single Currency)` |
| Revenue Operations | Tarjetas de respuesta | `Average First Contact Hours`, `Open Deals Without Next Step` |
| Delivery Operations | Tarjetas KPI | `Active Projects`, `On-Time Completion %`, `Average Project Cycle Days`, `Open Tasks` |
| Delivery Operations | Tabla de proyectos | `ProjectName`, `CompanyName`, `ProjectStatus`, `OwnerName`, `StartDate`, `TargetEndDate`, `ActualEndDate` |
| Document Control | Tabla de documentos | Empresa, proyecto, `DocumentType`, `DocumentStatus`, `DueDate`, `ReceivedAt`, `ReviewedAt` |

Agregar filtros de `SourceSystem` en las páginas donde se mezclen datos de origen. Para fechas, usar el campo correspondiente a la página; un filtro de período común para Deal, Project y Task requiere una tabla calendario y sus relaciones, que quedan fuera del modelo inicial.

Mostrar siempre el período y los filtros aplicados. Los registros con `SourceSystem = LOCAL_SEED` son escenarios sintéticos locales; no existen en HubSpot. Los registros `HUBSPOT` también pertenecen al caso de demostración.

## Medidas DAX

Las medidas iniciales están en `measures.dax`. Crear una tabla `Measures` para organizarlas. La medida de pipeline muestra importes solo cuando el contexto contiene una moneda. Contrastar conteos y porcentajes con las consultas de `database/queries.sql` antes de considerar validado el dashboard.

## Actualización y publicación

La conexión desde Power BI Desktop a SQL Server local sirve para desarrollar y actualizar el informe en esa computadora. Si luego se publica el modelo semántico en Power BI Service y SQL Server permanece en la red local, se requiere una puerta de enlace de datos local para la actualización del servicio. El nombre de servidor/instancia y el de la base deben coincidir entre Desktop y la conexión de gateway. Consultar la [guía de gateways de Power BI](https://learn.microsoft.com/en-us/power-bi/connect-data/service-gateway-onprem) y la [configuración de una fuente SQL Server](https://learn.microsoft.com/en-us/power-bi/connect-data/service-gateway-enterprise-manage-sql).

Guardar el archivo `.pbix` localmente; no versionarlo en Git. La conexión y la actualización programada no se consideran completadas hasta que se creen y validen en las aplicaciones correspondientes.
