# Digital Operations Hub

**Caso de estudio independiente | Operaciones digitales, RevOps, automatización y BI**

Digital Operations Hub es un proyecto de portfolio que modela cómo una consultora digital ficticia puede ordenar su operación comercial y de entrega: desde la entrada de un potencial cliente hasta el seguimiento del proyecto y el análisis de resultados.

El objetivo es demostrar competencias aplicadas en **CRM y Revenue Operations, gestión de procesos, datos, SQL, automatización y Business Intelligence**, con un alcance acotado y documentación verificable.

> **Naturaleza del proyecto:** caso de estudio personal e independiente. Las organizaciones, contactos, operaciones y métricas de demostración son ficticios o sintéticos. No representa trabajo realizado para un empleador o cliente real ni utiliza información confidencial de experiencias anteriores.

## 1. Problema que aborda

Una consultora pequeña recibe solicitudes de empresas, pero trabaja con información dispersa: contactos sin seguimiento uniforme, documentos en distintos lugares, poca visibilidad sobre el estado de cada oportunidad y reportes manuales.

El proyecto propone un flujo único y trazable:

1. Registrar y calificar oportunidades en HubSpot.
2. Asociar empresas, contactos y negocios.
3. Convertir oportunidades ganadas en proyectos operativos.
4. Registrar documentos, responsables, estados y fechas.
5. Consolidar datos estructurados en SQL Server.
6. Analizar el desempeño mediante Power BI.
7. Incorporar automatizaciones con validación humana en los pasos sensibles.

## 2. Arquitectura funcional

```text
Captación / formulario
        |
        v
HubSpot CRM
Empresas - Contactos - Negocios
        |
        v
Calificación y seguimiento
        |
        v
Proyecto operativo
        |
        +------> Documentos y checklist
        |             |
        |             v
        |       Clasificación asistida
        |       + validación humana
        |
        v
Base de datos SQL Server
        |
        v
Power BI
Pipeline - Operaciones - SLA - Calidad
```

HubSpot funciona como sistema de registro comercial. SQL Server se utiliza para practicar modelado y consultas analíticas; Power BI, para convertir esos datos en indicadores. La automatización se incorporará de forma incremental. No se presupone que todas las conexiones estén activas desde el inicio.

## 3. Alcance del MVP

| Módulo | Resultado esperado |
|---|---|
| CRM / RevOps | Empresas, contactos, negocios, etapas y criterios de seguimiento |
| Operaciones | Flujo de proyectos, responsables, documentos y estados |
| Datos | Modelo relacional en SQL Server y conjunto de datos sintético |
| SQL | Consultas para pipeline, tiempos, carga operativa y calidad |
| Automatización | Un flujo demostrable con registro de errores y validación humana |
| BI | Dashboard con KPI comerciales y operativos |
| Documentación | Mapa de proceso, SOP, diccionario de métricas y guía de uso |

El MVP prioriza un flujo completo y demostrable antes que una gran cantidad de funciones.

## 4. Estructura del repositorio

```text
digital-operations-hub/
├── README.md
├── .gitignore
├── automation/
│   └── flow-spec.md
├── data/
│   └── sample/
│       └── README.md
├── database/
│   ├── schema.sql
│   ├── seed.sql
│   ├── queries.sql
│   └── README.md
├── docs/
│   ├── architecture.md
│   ├── sop-lead-to-delivery.md
│   ├── hubspot-integration.md
│   ├── implementation-status.md
│   └── testing-checklist.md
├── metrics/
│   └── kpi-dictionary.md
├── powerbi/
│   ├── README.md
│   └── measures.dax
├── tests/
│   └── test_project_assets.py
├── portfolio/
│   ├── case-study-es.md
│   └── case-study-en.md
└── .github/
    └── workflows/
        └── project-validation.yml
```

## 5. Tecnologías previstas

- **HubSpot CRM:** gestión de empresas, contactos y negocios.
- **SQL Server:** almacenamiento relacional y consultas.
- **Power BI Desktop:** modelo analítico y visualización.
- **Power Automate:** automatización de tareas y notificaciones.
- **GitHub:** control de versiones y documentación.

Las herramientas se incorporarán solo cuando aporten evidencia concreta al caso. No se requiere desarrollar una aplicación web propia.

## 6. Datos y privacidad

- Los archivos de `data/sample/` contienen exclusivamente datos sintéticos.
- No subir contraseñas, tokens, claves API, datos personales reales ni exportaciones privadas de CRM.
- Los valores económicos y fechas sintéticos sirven para probar consultas; no deben copiarse a registros de HubSpot como si fueran datos reales.
- Los identificadores internos de la base SQL no son identificadores de HubSpot.
- Antes de publicar capturas, revisar que no aparezcan datos personales, correos, identificadores sensibles o información de cuentas.

## 7. Puesta en marcha

1. Revisar el modelo de datos en `database/schema.sql`.
2. Ejecutar el script en una instancia local de SQL Server.
3. Ejecutar `database/seed.sql` para cargar el conjunto sintético documentado en `data/sample/README.md`.
4. Ejecutar y adaptar las consultas de `database/queries.sql`.
5. Configurar el CRM de demostración en HubSpot, sin alterar propiedades o pipelines existentes sin una decisión explícita.
6. Construir el informe en Power BI a partir de la base local.
7. Documentar una automatización y probarla con datos ficticios.

## 8. Criterios de aceptación del MVP

- El flujo desde lead hasta entrega está documentado.
- Las entidades principales están relacionadas mediante claves.
- Las consultas SQL devuelven indicadores reproducibles.
- El dashboard muestra métricas con definiciones y filtros claros.
- Existe al menos una automatización probada, con manejo de excepciones.
- Se puede explicar qué parte está implementada y qué parte es una propuesta de diseño.

## 9. Estado

**Fase actual: diseño y artefactos de implementación preparados.** El esquema y seed SQL, consultas, especificación de automatización, medidas DAX y documentación están versionados. La ejecución real en SQL Server, la creación del PBIX y el despliegue de Power Automate siguen pendientes de intervención en las aplicaciones de escritorio/cuentas conectadas.

---

*Proyecto de portfolio personal. Datos de demostración ficticios.*


## 10. Artefactos preparados

- `database/schema.sql` y `database/seed.sql`: estructura relacional y datos de laboratorio.
- `database/queries.sql`: consultas de pipeline, control documental, tareas, ciclo y calidad.
- `powerbi/measures.dax`: medidas iniciales para el informe.
- `automation/flow-spec.md`: diseño de alerta de oportunidades sin próximo paso.
- `docs/hubspot-integration.md`: mapeo y límites de integración con el CRM.
- `docs/testing-checklist.md`: pasos de validación y criterios de aceptación.
- `docs/implementation-status.md`: estado actual, evidencia y tareas bloqueadas.
- `portfolio/case-study-es.md` y `portfolio/case-study-en.md`: borradores bilingües para el portfolio, sin resultados no medidos.
- `.github/workflows/project-validation.yml` y `tests/test_project_assets.py`: validación automática de los artefactos versionados.

Los seis registros de HubSpot son los únicos registros CRM creados para el caso hasta ahora. Los escenarios adicionales de Marea Retail y Litoral Gestión existen exclusivamente en el seed SQL.


El workflow de validación ejecuta pruebas estáticas en cada push y pull request. No sustituye la ejecución de los scripts en SQL Server ni la validación del PBIX y del flujo de Power Automate.

## 11. Caso de portfolio

Los borradores en español e inglés están en `portfolio/`. Deben actualizarse después de ejecutar SQL Server, validar el dashboard y desplegar el flujo de automatización. No atribuyen resultados comerciales u operativos que todavía no hayan sido medidos.
