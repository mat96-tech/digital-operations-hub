/*
Digital Operations Hub — consultas iniciales para SQL Server.
Ejecutar después de crear el esquema y cargar datos sintéticos.
*/

-- 1. Pipeline comercial por etapa.
SELECT
    PipelineStage,
    COUNT(*) AS DealCount,
    SUM(COALESCE(Amount, 0)) AS PipelineAmount
FROM sales.Deal
GROUP BY PipelineStage
ORDER BY DealCount DESC;

-- 2. Oportunidades abiertas sin fecha estimada de cierre.
SELECT
    DealKey,
    DealName,
    PipelineStage,
    CreatedDate,
    ExpectedCloseDate
FROM sales.Deal
WHERE ClosedDate IS NULL
  AND ExpectedCloseDate IS NULL
ORDER BY CreatedDate;

-- 3. Proyectos activos por estado.
SELECT
    ProjectStatus,
    COUNT(*) AS ProjectCount
FROM ops.Project
WHERE ProjectStatus NOT IN ('Completed', 'Cancelled')
GROUP BY ProjectStatus
ORDER BY ProjectCount DESC;

-- 4. Documentos pendientes u observados por proyecto.
SELECT
    p.ProjectKey,
    p.ProjectName,
    COUNT(*) AS OutstandingDocuments
FROM ops.Project AS p
INNER JOIN ops.Document AS d
    ON d.ProjectKey = p.ProjectKey
WHERE d.DocumentStatus IN ('Pending', 'Observed')
GROUP BY p.ProjectKey, p.ProjectName
ORDER BY OutstandingDocuments DESC;

-- 5. Tiempo de ciclo de los proyectos completados (días calendario).
SELECT
    ProjectKey,
    ProjectName,
    StartDate,
    ActualEndDate,
    DATEDIFF(DAY, StartDate, ActualEndDate) AS CycleTimeDays
FROM ops.Project
WHERE ProjectStatus = 'Completed'
  AND StartDate IS NOT NULL
  AND ActualEndDate IS NOT NULL
ORDER BY CycleTimeDays DESC;

-- 6. Cumplimiento de fecha objetivo.
-- Se excluyen proyectos sin ambas fechas para evitar interpretaciones erróneas.
SELECT
    COUNT(*) AS CompletedProjectsWithDates,
    SUM(CASE WHEN ActualEndDate <= TargetEndDate THEN 1 ELSE 0 END) AS OnTimeProjects,
    CAST(
        100.0 * SUM(CASE WHEN ActualEndDate <= TargetEndDate THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(5,2)
    ) AS OnTimeCompletionPct
FROM ops.Project
WHERE ProjectStatus = 'Completed'
  AND TargetEndDate IS NOT NULL
  AND ActualEndDate IS NOT NULL;

-- 7. Contactos por empresa; útil para detectar empresas sin contacto asociado.
SELECT
    c.CompanyKey,
    c.CompanyName,
    COUNT(ct.ContactKey) AS ContactCount
FROM core.Company AS c
LEFT JOIN core.Contact AS ct
    ON ct.CompanyKey = c.CompanyKey
GROUP BY c.CompanyKey, c.CompanyName
ORDER BY ContactCount, c.CompanyName;
