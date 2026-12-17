# SOP — Del lead a la entrega

**Código:** SOP-OPS-001  
**Versión:** 0.1  
**Estado:** Borrador para el caso de estudio  
**Ámbito:** proceso comercial y operativo de una consultora digital ficticia.

## 1. Objetivo

Estandarizar el registro, evaluación y seguimiento de oportunidades y su eventual conversión en proyectos, reduciendo pérdidas de información y mejorando la trazabilidad.

## 2. Roles

| Rol | Responsabilidad |
|---|---|
| Responsable comercial | Registrar y calificar la oportunidad; mantener el próximo paso |
| Responsable de operaciones | Revisar capacidad, alcance y documentación de inicio |
| Responsable del proyecto | Actualizar tareas, riesgos, hitos y entregables |
| Revisor | Validar documentación y criterios de cierre |

En una organización pequeña, una misma persona puede cubrir más de un rol. Las responsabilidades deben seguir diferenciadas en el registro.

## 3. Procedimiento

### Etapa A — Registro del lead

1. Crear o localizar la empresa en el CRM.
2. Crear o localizar el contacto principal.
3. Asociar el contacto con la empresa.
4. Registrar origen, necesidad declarada y fecha de entrada.
5. Evitar crear duplicados: buscar por dominio, nombre normalizado y correo antes de crear.

**Control:** no avanzar sin empresa, contacto o canal de contacto identificable.

### Etapa B — Calificación

1. Describir el problema en términos concretos.
2. Registrar servicio solicitado y resultado esperado.
3. Evaluar encaje, prioridad y capacidad preliminar.
4. Definir responsable y próximo paso con fecha.
5. Actualizar la etapa del negocio.

**Control:** toda oportunidad abierta debe tener responsable y próximo paso.

### Etapa C — Propuesta y decisión

1. Confirmar alcance y supuestos.
2. Preparar propuesta.
3. Registrar fecha de envío y fecha de seguimiento.
4. Documentar objeciones o bloqueos.
5. Al cerrar, registrar el resultado y motivo de pérdida cuando corresponda.

**Control:** no marcar una oportunidad como ganada sin aceptación explícita y alcance acordado.

### Etapa D — Alta del proyecto

1. Crear un identificador interno de proyecto.
2. Asociar empresa, negocio y responsable.
3. Registrar alcance, entregables, fecha objetivo y estado inicial.
4. Crear checklist documental y tareas iniciales.
5. Comunicar el canal y la cadencia de seguimiento.

**Control:** el proyecto debe tener responsable, alcance, estado y fecha objetivo.

### Etapa E — Gestión documental

1. Registrar cada documento esperado.
2. Asociarlo al proyecto y asignar un tipo documental.
3. Marcar estado: pendiente, recibido, en revisión, observado o aprobado.
4. Registrar quién revisó y cuándo.
5. Ante una observación, describir qué debe corregirse y asignar un próximo paso.

**Control:** una sugerencia automatizada de clasificación no equivale a aprobación.

### Etapa F — Seguimiento y cierre

1. Actualizar tareas y bloqueos.
2. Registrar cambios relevantes de alcance y fecha.
3. Verificar que los entregables estén completos.
4. Confirmar aceptación o cierre.
5. Registrar fecha real de finalización y lecciones aprendidas.

**Control:** no cerrar un proyecto con documentos críticos pendientes o bloqueos sin resolver, salvo excepción documentada.

## 4. Estados operativos propuestos

- **Proyecto:** No iniciado, En curso, En espera, En revisión, Completado, Cancelado.
- **Documento:** Pendiente, Recibido, En revisión, Observado, Aprobado, No requerido.
- **Tarea:** Pendiente, En curso, Bloqueada, Completada.

Los estados son una propuesta de diseño para el caso de estudio; deben adaptarse a la realidad de cualquier operación antes de adoptarse.

## 5. Indicadores de control

- Oportunidades abiertas sin próximo paso.
- Tiempo entre recepción y primer contacto.
- Conversión de oportunidad a ganada.
- Proyectos activos y bloqueados.
- Documentos pendientes por proyecto.
- Cumplimiento de fecha objetivo.
- Tiempo de ciclo desde inicio hasta cierre.

Las fórmulas y limitaciones se documentan en `metrics/kpi-dictionary.md`.

## 6. Excepciones

Registrar una excepción cuando:
- falte información indispensable;
- se modifique el alcance;
- el proyecto quede bloqueado;
- se incumpla una fecha;
- una automatización falle;
- se detecte un posible duplicado o dato inconsistente.

Toda excepción debe tener descripción, responsable, fecha de detección y resolución o próximo paso.

## 7. Evidencia mínima

Para demostrar el proceso en el portfolio se conservarán capturas anonimizadas o sintéticas, un ejemplo de registro CRM, consultas SQL, dashboard y evidencia de una automatización probada. No se publicarán datos reales de terceros.
