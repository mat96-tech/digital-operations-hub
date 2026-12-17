# Automatización — especificación del flujo MVP

**Flujo propuesto:** alerta de oportunidad sin próximo paso  
**Plataforma prevista:** Microsoft Power Automate  
**Estado:** diseño documentado; no desplegado.

## Objetivo
Detectar negocios abiertos que no tengan próximo paso registrado y notificar al responsable comercial. Esta automatización reduce omisiones sin cambiar etapas ni cerrar negocios.

## Disparador
Ejecución programada diaria en horario laboral de Argentina.

## Pasos
1. Consultar oportunidades abiertas en HubSpot (o, en el primer MVP, la tabla `sales.Deal` tras la carga controlada).
2. Filtrar registros con `NextStepAt` vacío o vencido.
3. Comprobar que el negocio sigue abierto para evitar notificaciones obsoletas.
4. Crear una tarea o enviar una notificación al responsable.
5. Registrar resultado, fecha, negocio y error técnico en el log de ejecución.
6. No modificar automáticamente la etapa ni cerrar el negocio.

## Reglas de control
- Evitar duplicados: una alerta por negocio y día.
- No incluir datos personales en notificaciones externas innecesarias.
- Si la consulta falla, registrar error y notificar al administrador.
- El usuario responsable valida el próximo paso y actualiza el CRM manualmente.
- Mantener un historial mínimo de ejecución para auditar el flujo.

## Conexiones y permisos necesarios
- Conector autorizado de HubSpot o SQL Server en Power Automate.
- Cuenta Microsoft del usuario.
- Si se utiliza la API de HubSpot, token de Private App almacenado como secreto en el gestor de credenciales de Power Automate, nunca en GitHub ni en archivos del proyecto.
- Permisos mínimos de lectura para HubSpot; escritura solo si más adelante se decide crear tareas automáticamente.

## Criterios de aceptación
- Detecta un negocio sintético sin próximo paso.
- No alerta dos veces por el mismo negocio en el mismo día.
- Si la consulta no devuelve resultados, finaliza sin error.
- Si la conexión falla, deja evidencia del error.
- No cambia datos del CRM.

## Bloqueo actual
No se puede desplegar ni probar sin una conexión autorizada a Power Automate y una conexión de datos elegida. No se han solicitado credenciales ni se ha intentado acceder a una cuenta Microsoft.
