# Checklist de validación del MVP

## Repositorio
- [x] Workflow de GitHub Actions configurado para validar los artefactos en cada push y pull request.
- [x] Confirmar resultado satisfactorio de la primera ejecución del workflow (7 tests aprobados).
- [x] Repositorio privado y accesible mediante la integración.
- [x] README y estructura inicial versionados.
- [x] Reglas para no versionar secretos ni archivos locales de Power BI.
- [ ] Revisar cambios desde GitHub y confirmar la rama `main`.

## SQL Server
- [ ] Crear la base local `DigitalOperationsHub`.
- [ ] Ejecutar `database/schema.sql`.
- [ ] Ejecutar `database/seed.sql`.
- [ ] Confirmar 4 empresas, 4 contactos, 5 negocios, 2 proyectos, 5 documentos y 5 tareas.
- [ ] Ejecutar `database/queries.sql` y revisar que no haya errores.
- [ ] Validar importes por moneda y fechas de corte.

## HubSpot
- [x] Dos empresas, dos contactos y dos negocios ficticios creados y asociados.
- [x] Se mantienen intactos los registros de muestra y el pipeline predeterminado.
- [ ] Revisar los seis registros en el portal.
- [ ] Aprobar cualquier futura propiedad, objeto, workflow o escritura adicional antes de crearla.

## Power BI
- [ ] Conectar a la base SQL local.
- [ ] Crear relaciones por claves internas.
- [ ] Agregar medidas de `powerbi/measures.dax`.
- [ ] Validar medidas contra las consultas SQL.
- [ ] Guardar el PBIX localmente; no versionarlo en Git.

## Power Automate
- [ ] Elegir y conectar origen autorizado (HubSpot o SQL Server).
- [ ] Crear el flujo siguiendo `automation/flow-spec.md`.
- [ ] Probar que el negocio local de Litoral sin próximo paso genera una alerta y que no se duplica en el mismo día.
- [ ] Verificar que el flujo no actualiza etapas ni cierra negocios.

## Portfolio
- [x] Borradores del caso de estudio en español e inglés preparados, pendientes de evidencia final.
- [ ] Capturar CRM y dashboard con datos sintéticos.
- [ ] Publicar arquitectura, problema, proceso, métricas y limitaciones.
- [ ] Aclarar que es un caso de estudio independiente.
- [ ] Preparar versión en inglés y demo breve.
