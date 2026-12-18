# Automatización local — alerta de negocios sin próximo paso

## Estado

Alternativa sin conectores prémium preparada en `local-sql-alert.ps1`. Queda instalar el archivo en la PC, ejecutarlo con el usuario de Windows que accede a SQL Server y crear la tarea diaria en el Programador de tareas.

## Qué hace

- Consulta en modo de solo lectura la base local `DigitalOperationsHub`.
- Busca negocios abiertos con `ClosedDate` y `NextStepAt` vacíos.
- Muestra una notificación de Windows por cada negocio nuevo que cumpla la regla.
- Evita repetir la notificación del mismo `DealKey` durante el mismo día.
- Guarda una bitácora de ejecuciones, errores e IDs de negocio bajo `%LOCALAPPDATA%\DigitalOperationsHub\Automation\Logs`.
- Guarda el estado de deduplicación en `%LOCALAPPDATA%\DigitalOperationsHub\Automation\alert-state.txt`.
- No modifica SQL Server ni HubSpot y no necesita contraseñas, tokens, Power Automate Premium ni una puerta de enlace.

El aviso actual incluye todos los orígenes. Con el seed de demostración, la primera ejecución debe detectar un negocio `LOCAL_SEED` sin próximo paso. Los negocios `HUBSPOT` actuales sí tienen próximo paso.

## Requisitos

- Windows PowerShell 5.1.
- El servicio SQL Server local iniciado.
- El usuario de Windows que ejecuta la tarea debe poder leer la base `DigitalOperationsHub`.
- La tarea debe ejecutarse con la sesión del usuario iniciada para mostrar la notificación.

## Instalación

1. Guardá `local-sql-alert.ps1` en una carpeta estable, por ejemplo:
   `C:\Users\matia\Documents\DigitalOperationsHub\automation\local-sql-alert.ps1`
2. Abrí **Programador de tareas** y elegí **Crear tarea básica**.
3. Asignale el nombre **Digital Operations Hub — alerta local**.
4. Elegí un desencadenador **Diariamente** y una hora, por ejemplo 09:00.
5. En **Acción**, elegí **Iniciar un programa**:
   - Programa: `powershell.exe`
   - Argumentos: `-NoProfile -ExecutionPolicy Bypass -File "C:\Users\matia\Documents\DigitalOperationsHub\automation\local-sql-alert.ps1"`
   - Iniciar en: `C:\Users\matia\Documents\DigitalOperationsHub\automation`
6. Abrí las propiedades de la tarea y seleccioná **Ejecutar solo cuando el usuario haya iniciado sesión** para que Windows pueda mostrar la notificación.
7. Guardá la tarea con tu usuario de Windows.

Si la carpeta tiene otra ubicación, reemplazá la ruta en **Argumentos** y **Iniciar en**. No configures una contraseña de SQL: el script usa autenticación integrada de Windows.

## Primera ejecución y control

Ejecutá la tarea una vez desde el Programador de tareas. Con los datos de demostración debe aparecer un aviso. La siguiente ejecución del mismo día no debe repetirlo para el mismo negocio.

Revisá estos archivos si el aviso no aparece o si hay un error:

- `%LOCALAPPDATA%\DigitalOperationsHub\Automation\Logs\run.log`
- `%LOCALAPPDATA%\DigitalOperationsHub\Automation\Logs\alerts.log`
- `%LOCALAPPDATA%\DigitalOperationsHub\Automation\alert-state.txt`

La computadora debe estar encendida, la sesión de Windows iniciada y SQL Server disponible a la hora programada. Si la tarea se ejecuta después de que el usuario cierre sesión, el registro seguirá escribiéndose pero no se verá la notificación.

## Alcance y cuidado de datos

La consulta solo lee `sales.Deal`. La bitácora guarda IDs, etapa y origen, sin nombres de contactos ni correos. El script no crea tareas, no cambia etapas, no cierra negocios y no llama a la API de HubSpot.
