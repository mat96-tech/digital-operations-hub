# Diccionario de KPI

**Versión:** 0.2  
**Estado:** definiciones propuestas para el MVP.

Los indicadores se calcularán sobre datos sintéticos y se validarán antes de incorporarlos al dashboard. Cada KPI debe mostrar período, filtros, unidad y tamaño de la muestra.

| KPI | Definición | Fórmula de referencia | Precaución |
|---|---|---|---|
| Oportunidades abiertas | Negocios que todavía no fueron cerrados | Conteo de negocios con estado abierto | Acordar qué etapas se consideran abiertas |
| Valor del pipeline | Suma del importe de oportunidades abiertas | Suma de Amount para negocios abiertos | No sumar monedas distintas sin conversión |
| Tasa de conversión a ganada | Proporción de negocios cerrados que se ganaron | Ganados / (Ganados + Perdidos) × 100 | Definir cohorte por fecha de creación o cierre |
| Leads sin próximo paso | Oportunidades abiertas sin actividad futura definida | Conteo de abiertos con NextStepAt vacío | Requiere capturar fecha/tipo de próxima actividad |
| Tiempo de primer contacto | Tiempo entre entrada del lead y primer contacto | Promedio de FirstContactAt − LeadCreatedAt | Requiere marcas temporales en UTC y excluir valores negativos o ausentes |
| Proyectos activos | Proyectos no completados ni cancelados | Conteo por estado operativo | Mostrar también proyectos en espera |
| Documentación pendiente | Documentos pendientes u observados | Conteo por proyecto o total | Diferenciar pendientes de no requeridos |
| Cumplimiento de plazo | Porcentaje de proyectos completados en o antes de la fecha objetivo | Completados en plazo / completados con fechas válidas × 100 | Excluir registros sin fechas y mostrar el denominador |
| Tiempo de ciclo | Días entre inicio y finalización | Fecha real fin − fecha inicio | Definir días calendario o hábiles |
| Calidad de datos | Registros que cumplen campos obligatorios | Registros válidos / registros evaluados × 100 | Publicar reglas de validación |

## Reglas de cálculo

1. Definir explícitamente qué estados representan abierto, ganado, perdido, activo o completado.
2. Evitar mezclar monedas; mostrar moneda o normalizar con una tasa y fecha de referencia documentadas.
3. No imputar fechas ausentes sin identificarlas como estimadas.
4. Separar métricas de stock (por ejemplo, proyectos activos al cierre del período) de métricas de flujo (por ejemplo, negocios ganados durante el período).
5. Siempre mostrar el período de análisis y el volumen de registros.
6. No presentar datos sintéticos como resultados reales de negocio.

## Visuales sugeridos para Power BI

- Tarjetas: oportunidades abiertas, pipeline, proyectos activos y cumplimiento de plazo.
- Barras: negocios por etapa y proyectos por estado.
- Tabla: oportunidades sin próximo paso y documentos pendientes.
- Línea: evolución mensual de leads, negocios ganados y proyectos completados.
- Segmentadores: período, origen del lead, etapa, responsable y tipo de servicio.

Los gráficos se definirán una vez que exista suficiente dato de prueba y se hayan validado las consultas SQL.


## Implementación v0.2

Las marcas temporales operativas se almacenan como UTC en SQL Server. Los IDs internos de SQL se mantienen separados de los IDs externos de HubSpot mediante `SourceSystem` y `ExternalRecordId`.

El seed contiene:
- 2 empresas, 2 contactos y 2 negocios procedentes de los seis registros ficticios creados en HubSpot.
- 2 empresas, 2 contactos, 2 negocios, 2 proyectos y sus tareas/documentos adicionales, solo para pruebas locales.
- Importes en ARS y USD que deben tratarse en grupos separados.

En el dashboard, el valor del pipeline debe segmentarse por moneda. No crear una tarjeta que sume el total de ambas monedas.
