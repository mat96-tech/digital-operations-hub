# Automatización local — alerta de negocios sin próximo paso

[English guide](local-sql-alert.en.md)

## Estado

La alerta local está instalada para el usuario de Windows. El usuario informó una ejecución programada a las 09:00 con resultado `0x0`. El registro confirmó una consulta completada y una solicitud de notificación. La visualización del aviso no quedó confirmada.

## Qué hace

- Consulta en modo de solo lectura la base local DigitalOperationsHub.
- Busca negocios abiertos con ClosedDate y NextStepAt vacíos.
- Muestra un aviso agrupado con la cantidad de negocios nuevos que cumplen la regla.
- No repite el aviso para los mismos DealKey durante ese día.
- Guarda bitácoras en %LOCALAPPDATA%\DigitalOperationsHub\Automation\Logs y el estado diario en %LOCALAPPDATA%\DigitalOperationsHub\Automation\alert-state.txt.
- No modifica SQL Server ni HubSpot y no requiere contraseñas, tokens, Power Automate Premium, gateway o conectores locales.

Con los datos de demostración, la primera ejecución debería encontrar un negocio LOCAL_SEED sin próximo paso. Los negocios HUBSPOT de la muestra tienen próximo paso.

## Requisitos

- Windows PowerShell 5.1, incluido en Windows.
- SQL Server local iniciado y base DigitalOperationsHub disponible.
- El usuario de Windows debe poder leer la base.
- La sesión de Windows debe estar iniciada para que aparezca el aviso.

## Instalación sencilla

1. Descargá estos tres archivos de la carpeta automation de esta rama: local-sql-alert.ps1, install-local-sql-alert.ps1 e install-local-sql-alert.cmd.
2. Guardalos juntos en una carpeta estable, por ejemplo Documents\DigitalOperationsHub\automation.
3. Hacé doble clic en install-local-sql-alert.cmd.
4. La ventana informa si se registró la tarea. Por defecto queda programada todos los días a las 09:00, hora de Windows.
5. Para probarla ahora, abrí Inicio, buscá Programador de tareas, entrá a Biblioteca del Programador de tareas, localizá Digital Operations Hub - alerta local y elegí Ejecutar.

El instalador copia el script a %LOCALAPPDATA%\DigitalOperationsHub\Automation y registra la tarea para tu usuario. No cambia la política de ejecución de PowerShell de forma permanente ni requiere una contraseña de SQL. Si el instalador muestra un error, conservá el texto y compartilo para corregirlo.

## Comprobación y registros

Con el seed actual, la primera ejecución debe mostrar un aviso de Windows. Revisá estos archivos si no aparece o si la tarea muestra un error:

- %LOCALAPPDATA%\DigitalOperationsHub\Automation\Logs\run.log
- %LOCALAPPDATA%\DigitalOperationsHub\Automation\Logs\alerts.log
- %LOCALAPPDATA%\DigitalOperationsHub\Automation\alert-state.txt

La computadora debe estar encendida y SQL Server disponible. La tarea se ejecuta con la sesión del usuario actual; la notificación requiere que esa sesión siga iniciada a la hora programada.

## Alcance y cuidado de datos

La consulta solo lee sales.Deal. La bitácora guarda IDs, etapa y origen, sin nombres ni correos. El script no crea tareas CRM, no cambia etapas, no cierra negocios y no llama a la API de HubSpot.
