# Power BI — especificación del informe

**Estado:** modelo y diseño preparados; archivo PBIX no creado ni probado.

## Conexión
Conectar Power BI Desktop a la base SQL Server local `DigitalOperationsHub`. Importar las tablas:
- `core.Company`
- `core.Contact`
- `sales.Deal`
- `ops.Project`
- `ops.Document`
- `ops.Task`
- `ops.ActivityLog`

Para utilizar las medidas DAX sin cambios, renombrar las tablas importadas como `Company`, `Contact`, `Deal`, `Project`, `Document`, `Task` y `ActivityLog`, o editar las referencias DAX para mantener los nombres con esquema.

## Relaciones
- Company 1:* Contact
- Company 1:* Deal
- Company 1:* Project
- Contact 1:* Deal (relación opcional)
- Deal 1:* Project (relación opcional)
- Project 1:* Document
- Project 1:* Task

Usar claves internas como relaciones. No unir registros por nombres.

## Páginas recomendadas
1. **Overview:** oportunidades abiertas, proyectos activos, tareas vencidas y documentos pendientes.
2. **Revenue Operations:** negocios por etapa y moneda, tiempo de primer contacto, oportunidades sin próximo paso.
3. **Delivery Operations:** proyectos por estado, cumplimiento de fecha objetivo, tiempo de ciclo y tareas abiertas.
4. **Document Control:** documentos por estado, pendientes y observados por proyecto.

## Medidas DAX
Las medidas iniciales están en `measures.dax`. Validarlas en Power BI Desktop después de importar el modelo.

## Reglas de presentación
- Mostrar siempre período y filtros aplicados.
- No sumar monedas distintas.
- Diferenciar datos de HubSpot de datos locales sintéticos.
- No presentar las cifras como resultados de una empresa real.
