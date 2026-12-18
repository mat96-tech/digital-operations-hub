# Checklist de cierre — Digital Operations Hub

Las casillas de SQL Server y Power BI reflejan lo que el usuario informó y mostró durante la configuración. No son una ejecución independiente desde esta sesión.

## Repositorio
- [x] Estructura, README, arquitectura y SOP versionados.
- [x] Esquema SQL, seed sintético, consultas y medidas DAX preparados.
- [x] Borradores del caso de estudio en español e inglés actualizados con el alcance real y la alternativa local.
- [x] Alternativa local sin Premium y su instalador en un paso documentados en automation/.
- [ ] Revisar la rama codex/local-sql-alert y decidir cuándo incorporarla a main.

## SQL Server local — reportado como completado
- [x] Instalar SQL Server Developer y SSMS.
- [x] Conectar al motor local y crear la base DigitalOperationsHub.
- [x] Ejecutar esquema y seed.
- [x] Corregir nombres de columnas en consultas y volver a ejecutarlas.
- [x] Ver resultados de las consultas sin errores.

## HubSpot — datos de demostración
- [x] Crear y asociar seis registros ficticios previstos para el caso.
- [x] Mantener intactos los registros de muestra preexistentes y el pipeline predeterminado.
- [x] Limitar el informe a una muestra; no hay sincronización en vivo entre HubSpot y SQL Server.

## Power BI — reportado como completado
- [x] Conectar a la base SQL local e importar las tablas.
- [x] Configurar relaciones por claves internas.
- [x] Crear medidas y visuales para Overview, Revenue Operations, Delivery Operations y Document Control.
- [x] Comprobar las tarjetas, gráficos y segmentación con los datos disponibles.
- [x] Guardar el archivo localmente.
- [ ] Revisar nombres/unidades y capturar evidencia final para el caso de estudio.

## Automatización local sin Premium
- [x] Preparar consulta SQL de solo lectura para negocios abiertos sin próximo paso.
- [x] Preparar aviso de Windows y registro local, sin tokens ni escritura en CRM.
- [ ] Descargar juntos local-sql-alert.ps1, install-local-sql-alert.ps1 e install-local-sql-alert.cmd.
- [ ] Ejecutar el instalador en la PC del usuario.
- [ ] Iniciar la tarea una vez y comprobar la notificación y los archivos de registro.
- [ ] Comprobar que el mismo negocio no genere avisos repetidos el mismo día.
- [ ] Revisar el comportamiento cuando SQL Server no esté disponible.

## Cierre y portfolio
- [ ] Guardar capturas finales del CRM, el informe y el aviso usando datos sintéticos.
- [ ] Añadir la evidencia de la ejecución local al caso de estudio.
- [ ] Preparar una demo breve en inglés y español.
- [ ] No publicar datos reales ni credenciales.