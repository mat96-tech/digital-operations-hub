# Integración HubSpot — alcance y reglas

## Estado verificado
El portal privado contiene dos empresas, dos contactos y dos negocios ficticios creados para el caso Digital Operations Hub. Las asociaciones se establecieron al crear los registros. Los negocios permanecen abiertos en el pipeline predeterminado.

El proyecto utiliza los seis IDs externos para reconocer estos registros en el conjunto SQL local. No se ha activado ninguna sincronización automática.

## Mapeo de objetos

| HubSpot | SQL Server | Nota |
|---|---|---|
| COMPANY | core.Company | `ExternalRecordId` conserva el ID externo |
| CONTACT | core.Contact | Vinculado a `CompanyKey` |
| DEAL | sales.Deal | Etapa y pipeline se conservan como valor de origen |
| PROJECT (entidad operativa del caso) | ops.Project | MVP local; no se crea un objeto en HubSpot |

## Límites
- No se modificaron registros de muestra existentes.
- No se modificó el pipeline predeterminado ni sus etapas.
- No se crearon más objetos, propiedades personalizadas, asociaciones ni workflows.
- Los proyectos, documentos, tareas, actividades y el tercer negocio local de prueba son SQL local, no registros de HubSpot.
- No se ha guardado ningún token o secreto de API en GitHub.

## Diseño recomendado para una futura sincronización
1. Usar IDs externos como claves de reconciliación; nunca usar el nombre de empresa como clave primaria.
2. Leer cambios desde HubSpot con credenciales de una aplicación privada gestionada por el usuario.
3. Aplicar upsert controlado con registro de fecha de extracción y resultado.
4. Mantener separación de responsabilidades: HubSpot administra ventas; SQL Server conserva el modelo analítico/operativo.
5. Definir cómo tratar archivados, duplicados, cambios de etapa y errores antes de activar cualquier escritura.
6. Probar en registros de demostración y verificar asociaciones antes de ampliar alcance.

## Punto de autorización
Crear propiedades personalizadas, ampliar los registros, crear objetos Project en HubSpot, modificar el pipeline, añadir asociaciones o activar sincronización requiere una aprobación explícita y específica. La autorización previa cubrió únicamente los seis registros ficticios iniciales.
