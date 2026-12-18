# Automatización MVP — alerta local de negocios sin próximo paso

**Flujo:** aviso diario de negocios abiertos sin próximo paso.  
**Plataforma elegida:** Windows PowerShell 5.1 + Programador de tareas de Windows.  
**Estado:** script y guía preparados en `automation/local-sql-alert.ps1` y `automation/local-sql-alert.md`; falta instalarlos y validarlos en la PC del usuario.

## Objetivo

Detectar en la base local `DigitalOperationsHub` negocios abiertos cuyo `NextStepAt` esté vacío. Mostrar una notificación de Windows y dejar una bitácora local, sin cambiar el negocio ni contactar HubSpot.

## Ejecución

- El Programador de tareas ejecuta el script una vez al día en horario local.
- El script usa autenticación integrada de Windows para leer `localhost` / `DigitalOperationsHub`.
- La consulta es de solo lectura: filtra `ClosedDate IS NULL` y `NextStepAt IS NULL`.
- Se muestra como máximo una notificación por `DealKey` y fecha local.
- Se registran las ejecuciones, las alertas y los errores en `%LOCALAPPDATA%\DigitalOperationsHub\Automation\Logs`.
- El estado de deduplicación queda en `%LOCALAPPDATA%\DigitalOperationsHub\Automation\alert-state.txt`.

## Controles

- No usa conectores prémium, Power Automate, gateway, API ni credenciales de HubSpot.
- No guarda nombres de contactos, correos ni tokens en la bitácora.
- No crea tareas ni modifica etapas o estados de negocio.
- Si falla la conexión SQL, registra el error y termina con código distinto de cero.
- Para mostrar la notificación, la sesión del usuario debe estar iniciada y SQL Server debe estar funcionando.

## Criterios de aceptación pendientes de validar localmente

1. Con el seed actual, detecta el negocio `LOCAL_SEED` sin próximo paso y muestra una notificación.
2. Una segunda ejecución el mismo día no repite la notificación para el mismo negocio.
3. Una ejecución sin coincidencias finaliza sin error y deja registro.
4. Si SQL Server está detenido o la conexión falla, el error queda en `run.log`.
5. El contenido de la base y los registros de HubSpot permanecen sin cambios.

La primera ejecución se debe realizar manualmente desde el Programador de tareas. El script y la guía están listos, pero todavía no se han ejecutado en la computadora local.
