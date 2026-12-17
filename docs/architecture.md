# Arquitectura de la solución

## Propósito

Diseñar un flujo operativo sencillo para una consultora digital ficticia que necesita visibilidad sobre sus oportunidades comerciales, proyectos, documentos y resultados.

## Componentes y responsabilidad

| Componente | Responsabilidad | No debe hacer |
|---|---|---|
| HubSpot CRM | Fuente de verdad del proceso comercial | Reemplazar el repositorio documental o la base analítica |
| Power Automate | Orquestar avisos, tareas y pasos repetitivos | Aprobar decisiones de negocio sin intervención |
| Repositorio documental | Mantener archivos asociados a cada proyecto | Ser una base de datos de métricas |
| SQL Server | Consolidar datos estructurados para análisis | Convertirse en un CRM paralelo |
| Power BI | Exponer indicadores y tendencias | Modificar registros operativos |

## Flujo lógico

1. **Captación:** se recibe una consulta y se registra una empresa y un contacto.
2. **Calificación:** se evalúan necesidad, encaje, prioridad y próximo paso.
3. **Oportunidad:** se crea un negocio en HubSpot y se actualiza su etapa.
4. **Inicio del proyecto:** al ganar el negocio, se abre un proyecto operativo con responsable, alcance y fechas.
5. **Documentación:** se registra cada documento requerido, su estado y la validación.
6. **Ejecución:** el equipo actualiza tareas, bloqueos y entregables.
7. **Consolidación:** los datos necesarios se llevan al modelo SQL mediante una carga controlada.
8. **Análisis:** Power BI presenta indicadores comerciales, operativos y de calidad.

## Automatización y control humano

La automatización puede:
- avisar cuando un negocio lleva demasiado tiempo sin actividad;
- crear una tarea al cambiar una oportunidad a una etapa definida;
- notificar que falta documentación;
- clasificar documentos como sugerencia inicial.

La automatización **no** debe confirmar por sí sola la validez de documentación, aprobar pagos, comprometer plazos ni cambiar estados críticos sin reglas y controles acordados. Las clasificaciones asistidas deben quedar sujetas a revisión humana.

## Modelo de integración

Para el MVP, las conexiones entre herramientas se implementarán de forma gradual. Una exportación controlada o una carga CSV puede servir como primer mecanismo de integración, siempre que quede documentada su fecha y origen. No se afirmará que existe sincronización automática hasta que haya sido probada.

## Decisiones de diseño

- Una fuente de verdad por dominio: CRM para ventas, flujo operativo para proyectos, SQL para análisis.
- Identificadores internos estables en SQL, separados de los IDs externos.
- Fechas almacenadas en formato compatible con SQL Server y presentadas en zona horaria local cuando corresponda.
- Datos sintéticos para pruebas y portfolio.
- Trazabilidad de cambios y errores en las automatizaciones.
- Métricas definidas en un único diccionario.

## Diagrama de contexto

```mermaid
flowchart TD
    A[Solicitud de una pyme] --> B[HubSpot CRM]
    B --> C{¿Oportunidad ganada?}
    C -- No --> D[Seguimiento comercial]
    D --> B
    C -- Sí --> E[Proyecto operativo]
    E --> F[Documentos y tareas]
    F --> G[Validación humana]
    G --> H[SQL Server]
    H --> I[Power BI]
    B -. datos comerciales .-> H
    F -. eventos operativos .-> J[Power Automate]
    J -. avisos y tareas .-> B
```

## Fuera de alcance del MVP

- Desarrollo de un CRM propio.
- Integraciones productivas con sistemas de clientes reales.
- Procesamiento automático de documentos legales, fiscales o financieros sin revisión.
- Uso de datos de empleadores o clientes anteriores.
- Automatización de decisiones que requieran juicio profesional.
