/*
Digital Operations Hub — consultas analíticas para SQL Server v0.2
Ejecutar después de schema.sql y seed.sql.
La carga contiene escenarios de HubSpot y registros SQL locales sintéticos.
No sumar valores monetarios entre monedas diferentes.
*/

-- 1. Pipeline comercial por etapa y moneda.
SELECT
    PipelineName,
    PipelineStage,
    COALESCE(CurrencyCode, 'N/D') AS CurrencyCode,
    COUNT(*) AS DealCount,
    SUM(CASE WHEN Amount IS NOT NULL THEN Amount ELSE 0 END) AS PipelineAmount
FROM sales.Deal
WHERE ClosedDate IS NULL
GROUP BY PipelineName, PipelineStage, CurrencyCode
ORDER BY PipelineName, PipelineStage, CurrencyCode;

-- 2. Oportunidades abiertas sin próximo paso registrado.
SELECT
    DealKey, DealName, PipelineStage, LeadCreatedAt,
    NextStepAt, NextStepDescription
FROM sales.Deal
WHERE ClosedDate IS NULL
  AND NextStepAt IS NULL
ORDER BY LeadCreatedAt;

-- 3. Tiempo medio de primer contacto (horas).
SELECT
    COUNT(*) AS DealsWithFirstContact,
    CAST(AVG(CAST(DATEDIFF(MINUTE, LeadCreatedAt, FirstContactAt) AS DECIMAL(18,2))) / 60.0
         AS DECIMAL(10,2)) AS AvgFirstContactHours
FROM sales.Deal
WHERE FirstContactAt IS NOT NULL
  AND FirstContactAt >= LeadCreatedAt;

-- 4. Proyectos por estado.
SELECT ProjectStatus, COUNT(*) AS ProjectCount
FROM ops.Project
GROUP BY ProjectStatus
ORDER BY ProjectCount DESC;

-- 5. Documentos abiertos por proyecto.
SELECT
    p.ProjectCode, p.ProjectName,
    SUM(CASE WHEN d.DocumentStatus IN ('Pending', 'Observed') THEN 1 ELSE 0 END) AS OutstandingDocuments,
    SUM(CASE WHEN d.DocumentStatus = 'Approved' THEN 1 ELSE 0 END) AS ApprovedDocuments,
    COUNT(d.DocumentKey) AS TotalDocuments
FROM ops.Project AS p
LEFT JOIN ops.Document AS d ON d.ProjectKey = p.ProjectKey
GROUP BY p.ProjectCode, p.ProjectName
ORDER BY OutstandingDocuments DESC, p.ProjectCode;

-- 6. Tareas vencidas todavía no completadas ni canceladas.
SELECT
    p.ProjectCode, p.ProjectName, t.TaskName, t.TaskStatus,
    t.AssignedTo, t.DueDate,
    DATEDIFF(DAY, t.DueDate, CAST(SYSUTCDATETIME() AS DATE)) AS DaysOverdue
FROM ops.Task AS t
INNER JOIN ops.Project AS p ON p.ProjectKey = t.ProjectKey
WHERE t.DueDate < CAST(SYSUTCDATETIME() AS DATE)
  AND t.TaskStatus NOT IN ('Completed', 'Cancelled')
ORDER BY t.DueDate;

-- 7. Cumplimiento de fecha objetivo de proyectos completados.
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

-- 8. Tiempo de ciclo de proyectos completados (días calendario).
SELECT
    ProjectCode, ProjectName, StartDate, ActualEndDate,
    DATEDIFF(DAY, StartDate, ActualEndDate) AS CycleTimeDays
FROM ops.Project
WHERE ProjectStatus = 'Completed'
  AND StartDate IS NOT NULL AND ActualEndDate IS NOT NULL
ORDER BY CycleTimeDays DESC;

-- 9. Calidad de datos: registros sin empresa activa asociada.
SELECT 'Contact' AS EntityType, CAST(ct.ContactKey AS NVARCHAR(30)) AS EntityKey,
       ct.FullName AS RecordName
FROM core.Contact AS ct
LEFT JOIN core.Company AS c ON c.CompanyKey = ct.CompanyKey
WHERE c.CompanyKey IS NULL OR c.IsActive = 0
UNION ALL
SELECT 'Deal', CAST(d.DealKey AS NVARCHAR(30)), d.DealName
FROM sales.Deal AS d
LEFT JOIN core.Company AS c ON c.CompanyKey = d.CompanyKey
WHERE c.CompanyKey IS NULL OR c.IsActive = 0;

-- 10. Volumen de actividad por entidad y tipo.
SELECT EntityType, ActivityType, COUNT(*) AS ActivityCount,
       MIN(ActivityAt) AS FirstActivityAt, MAX(ActivityAt) AS LastActivityAt
FROM ops.ActivityLog
GROUP BY EntityType, ActivityType
ORDER BY EntityType, ActivityCount DESC;

-- 11. Resumen operativo para Power BI (una fila por proyecto).
SELECT
    p.ProjectKey, p.ProjectCode, p.ProjectName, p.ProjectStatus,
    c.CompanyName, p.OwnerName, p.StartDate, p.TargetEndDate, p.ActualEndDate,
    COUNT(DISTINCT d.DocumentKey) AS DocumentCount,
    COUNT(DISTINCT CASE WHEN d.DocumentStatus IN ('Pending', 'Observed') THEN d.DocumentKey END) AS OutstandingDocuments,
    COUNT(DISTINCT t.TaskKey) AS TaskCount,
    COUNT(DISTINCT CASE WHEN t.TaskStatus IN ('Pending', 'InProgress', 'Blocked') THEN t.TaskKey END) AS OpenTasks
FROM ops.Project AS p
INNER JOIN core.Company AS c ON c.CompanyKey = p.CompanyKey
LEFT JOIN ops.Document AS d ON d.ProjectKey = p.ProjectKey
LEFT JOIN ops.Task AS t ON t.ProjectKey = p.ProjectKey
GROUP BY
    p.ProjectKey, p.ProjectCode, p.ProjectName, p.ProjectStatus,
    c.CompanyName, p.OwnerName, p.StartDate, p.TargetEndDate, p.ActualEndDate
ORDER BY p.ProjectCode;
