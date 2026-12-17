# Estado de implementación — Digital Operations Hub

**Última actualización:** 17 de diciembre de 2026  
**Repositorio:** [mat96-tech/digital-operations-hub](https://github.com/mat96-tech/digital-operations-hub)  
**Rama:** `main`  
**Visibilidad:** privada

## Completado en GitHub

- Estructura de proyecto, README, arquitectura y SOP.
- Modelo SQL Server: empresas, contactos, negocios, proyectos, documentos, tareas y log de actividad.
- Extensión de esquema con control de existencia para permitir re-ejecución.
- Seed SQL repetible con datos ficticios y claves internas/externas diferenciadas.
- Consultas analíticas de pipeline, primer contacto, tareas vencidas, documentación, cumplimiento de plazos y calidad de datos.
- Diccionario de KPI y medidas DAX iniciales con protección para importes en monedas distintas.
- Diseño de alerta de oportunidades abiertas sin próximo paso.
- Documentación de integración y límites de escritura en HubSpot.
- Pruebas Python de integridad de artefactos y workflow de GitHub Actions.
- Borradores de caso de estudio en español e inglés, con límites y resultados pendientes explícitos.

## HubSpot

Se mantienen los seis registros ficticios creados expresamente para este caso: dos empresas, dos contactos y dos negocios. Los dos negocios siguen en el pipeline predeterminado, en sus etapas iniciales. No se modificaron los registros de muestra preexistentes ni el pipeline.

El seed SQL incorpora esos seis IDs externos y añade registros locales adicionales para probar entrega, tareas, documentos y alertas. Los registros marcados `LOCAL_SEED` no existen en HubSpot y no se sincronizan.

## Evidencia de CI

La ejecución ampliada del workflow **Project asset validation** terminó correctamente con 11 tests aprobados: [ver ejecución de GitHub Actions](https://github.com/mat96-tech/digital-operations-hub/actions/runs/50156144235).

La validación es estática: comprueba que los artefactos estén presentes y que determinadas reglas del proyecto se mantengan. No equivale a ejecutar el SQL contra una instancia real de SQL Server.

## Pendiente de validación en herramientas externas

1. **SQL Server:** ejecutar `database/schema.sql`, `database/seed.sql` y `database/queries.sql` en una base local `DigitalOperationsHub`. El motor SQL no se ha ejecutado desde esta conversación.
2. **Power BI:** conectar la base local, importar tablas, crear relaciones, agregar medidas DAX y guardar el PBIX localmente. El conector de Power BI está pendiente de conexión.
3. **Power Automate:** el flujo está especificado, pero no desplegado. No hay una conexión directa de Power Automate disponible en esta sesión.
4. **Portfolio:** después de validar el dashboard y la automatización, redactar el caso de estudio final en español e inglés y preparar capturas/demo.

## Criterio de seguridad

No compartir contraseñas, tokens de HubSpot, credenciales de Microsoft ni archivos reales de clientes en el chat o en GitHub. Los secretos deben gestionarse desde los mecanismos de credenciales de cada plataforma. Las credenciales no forman parte del alcance del repositorio.
