/*
Digital Operations Hub — seed sintético v0.2

- Los IDs externos de HubSpot pertenecen a los seis registros ficticios ya creados
  en el portal privado para este caso.
- Los registros Marea Retail y Litoral Gestión, y sus proyectos, existen solo
  en este dataset SQL local. No se crean ni sincronizan en HubSpot.
- Re-ejecutable: inserta solo claves que todavía no existen.
*/

SET XACT_ABORT ON;
BEGIN TRANSACTION;

-- Companies
SET IDENTITY_INSERT core.Company ON;
IF NOT EXISTS (SELECT 1 FROM core.Company WHERE CompanyKey = 1)
    INSERT INTO core.Company (CompanyKey, CompanyName, Industry, CountryCode, LeadSource, SourceSystem, ExternalRecordId, CreatedAt)
    VALUES (1, N'Atlas Consultoría Digital', N'Servicios profesionales', 'AR', N'Referido', N'HUBSPOT', N'62907192644', '2026-12-17T20:37:45');
IF NOT EXISTS (SELECT 1 FROM core.Company WHERE CompanyKey = 2)
    INSERT INTO core.Company (CompanyKey, CompanyName, Industry, CountryCode, LeadSource, SourceSystem, ExternalRecordId, CreatedAt)
    VALUES (2, N'Nexo Pyme Servicios', N'Servicios profesionales', 'AR', N'Web', N'HUBSPOT', N'62907009161', '2026-12-17T20:37:46');
IF NOT EXISTS (SELECT 1 FROM core.Company WHERE CompanyKey = 3)
    INSERT INTO core.Company (CompanyKey, CompanyName, Industry, CountryCode, LeadSource, SourceSystem, ExternalRecordId, CreatedAt)
    VALUES (3, N'Marea Retail', N'Comercio minorista', 'AR', N'Evento', N'LOCAL_SEED', NULL, '2026-10-01T12:00:00');
IF NOT EXISTS (SELECT 1 FROM core.Company WHERE CompanyKey = 4)
    INSERT INTO core.Company (CompanyKey, CompanyName, Industry, CountryCode, LeadSource, SourceSystem, ExternalRecordId, CreatedAt)
    VALUES (4, N'Litoral Gestión', N'Servicios administrativos', 'AR', N'Contenido orgánico', N'LOCAL_SEED', NULL, '2026-09-15T12:00:00');
SET IDENTITY_INSERT core.Company OFF;

-- Contacts (no real email addresses are included).
SET IDENTITY_INSERT core.Contact ON;
IF NOT EXISTS (SELECT 1 FROM core.Contact WHERE ContactKey = 1)
    INSERT INTO core.Contact (ContactKey, CompanyKey, FullName, JobTitle, Email, SourceSystem, ExternalRecordId, CreatedAt)
    VALUES (1, 1, N'Laura Méndez', N'Directora de Operaciones', NULL, N'HUBSPOT', N'271089893907', '2026-12-17T20:37:50');
IF NOT EXISTS (SELECT 1 FROM core.Contact WHERE ContactKey = 2)
    INSERT INTO core.Contact (ContactKey, CompanyKey, FullName, JobTitle, Email, SourceSystem, ExternalRecordId, CreatedAt)
    VALUES (2, 2, N'Diego Ferrer', N'Responsable de Transformación Digital', NULL, N'HUBSPOT', N'271089873987', '2026-12-17T20:37:51');
IF NOT EXISTS (SELECT 1 FROM core.Contact WHERE ContactKey = 3)
    INSERT INTO core.Contact (ContactKey, CompanyKey, FullName, JobTitle, Email, SourceSystem, ExternalRecordId, CreatedAt)
    VALUES (3, 3, N'Sofía Ríos', N'Gerenta de Operaciones', NULL, N'LOCAL_SEED', NULL, '2026-10-02T12:00:00');
IF NOT EXISTS (SELECT 1 FROM core.Contact WHERE ContactKey = 4)
    INSERT INTO core.Contact (ContactKey, CompanyKey, FullName, JobTitle, Email, SourceSystem, ExternalRecordId, CreatedAt)
    VALUES (4, 4, N'Tomás Vidal', N'Coordinador Administrativo', NULL, N'LOCAL_SEED', NULL, '2026-09-16T12:00:00');
SET IDENTITY_INSERT core.Contact OFF;

-- Deals. HubSpot deals remain open in the CRM. Local operational examples are separate.
SET IDENTITY_INSERT sales.Deal ON;
IF NOT EXISTS (SELECT 1 FROM sales.Deal WHERE DealKey = 1)
    INSERT INTO sales.Deal (DealKey, CompanyKey, PrimaryContactKey, DealName, PipelineName, PipelineStage, Amount, CurrencyCode, CreatedDate, LeadCreatedAt, FirstContactAt, ExpectedCloseDate, ClosedDate, NextStepAt, NextStepDescription, SourceSystem, ExternalRecordId)
    VALUES (1, 1, 1, N'Digitalización del circuito documental – Atlas', N'default', N'qualifiedtobuy', NULL, NULL, '2026-12-17', '2026-12-17T20:37:58', '2026-12-17T21:00:00', '2027-01-20', NULL, '2026-12-19T17:00:00', N'Confirmar alcance y documentación requerida', N'HUBSPOT', N'69990308440');
IF NOT EXISTS (SELECT 1 FROM sales.Deal WHERE DealKey = 2)
    INSERT INTO sales.Deal (DealKey, CompanyKey, PrimaryContactKey, DealName, PipelineName, PipelineStage, Amount, CurrencyCode, CreatedDate, LeadCreatedAt, FirstContactAt, ExpectedCloseDate, ClosedDate, NextStepAt, NextStepDescription, SourceSystem, ExternalRecordId)
    VALUES (2, 2, 2, N'Implementación de CRM y reporting – Nexo', N'default', N'appointmentscheduled', NULL, NULL, '2026-12-17', '2026-12-17T20:37:59', '2026-12-17T21:30:00', '2027-01-25', NULL, '2026-12-22T18:00:00', N'Realizar reunión de descubrimiento', N'HUBSPOT', N'69990120347');
IF NOT EXISTS (SELECT 1 FROM sales.Deal WHERE DealKey = 3)
    INSERT INTO sales.Deal (DealKey, CompanyKey, PrimaryContactKey, DealName, PipelineName, PipelineStage, Amount, CurrencyCode, CreatedDate, LeadCreatedAt, FirstContactAt, ExpectedCloseDate, ClosedDate, NextStepAt, NextStepDescription, SourceSystem, ExternalRecordId)
    VALUES (3, 3, 3, N'Optimización operativa y reporting – Marea', N'demo', N'closedwon', 2500000.00, 'ARS', '2026-10-03', '2026-10-03T10:00:00', '2026-10-03T11:30:00', '2026-10-20', '2026-10-18', NULL, NULL, N'LOCAL_SEED', NULL);
IF NOT EXISTS (SELECT 1 FROM sales.Deal WHERE DealKey = 4)
    INSERT INTO sales.Deal (DealKey, CompanyKey, PrimaryContactKey, DealName, PipelineName, PipelineStage, Amount, CurrencyCode, CreatedDate, LeadCreatedAt, FirstContactAt, ExpectedCloseDate, ClosedDate, NextStepAt, NextStepDescription, SourceSystem, ExternalRecordId)
    VALUES (4, 4, 4, N'Automatización administrativa – Litoral', N'demo', N'closedwon', 3800.00, 'USD', '2026-09-18', '2026-09-18T10:00:00', '2026-09-18T12:00:00', '2026-09-30', '2026-09-28', NULL, NULL, N'LOCAL_SEED', NULL);
IF NOT EXISTS (SELECT 1 FROM sales.Deal WHERE DealKey = 5)
    INSERT INTO sales.Deal (DealKey, CompanyKey, PrimaryContactKey, DealName, PipelineName, PipelineStage, Amount, CurrencyCode, CreatedDate, LeadCreatedAt, FirstContactAt, ExpectedCloseDate, ClosedDate, NextStepAt, NextStepDescription, SourceSystem, ExternalRecordId)
    VALUES (5, 4, 4, N'Automatización administrativa – fase 2 – Litoral', N'demo', N'qualifiedtobuy', NULL, NULL, '2026-12-12', '2026-12-12T10:00:00', '2026-12-12T11:00:00', '2027-01-10', NULL, NULL, NULL, N'LOCAL_SEED', NULL);
SET IDENTITY_INSERT sales.Deal OFF;

-- Projects
SET IDENTITY_INSERT ops.Project ON;
IF NOT EXISTS (SELECT 1 FROM ops.Project WHERE ProjectKey = 1)
    INSERT INTO ops.Project (ProjectKey, ProjectCode, DealKey, CompanyKey, ProjectName, ProjectStatus, OwnerName, StartDate, TargetEndDate, ActualEndDate, SourceSystem, CreatedAt)
    VALUES (1, N'PRJ-2026-001', 3, 3, N'Optimización operativa y reporting', N'InProgress', N'Equipo de Operaciones', '2026-10-20', '2027-01-15', NULL, N'LOCAL_SEED', '2026-10-20T12:00:00');
IF NOT EXISTS (SELECT 1 FROM ops.Project WHERE ProjectKey = 2)
    INSERT INTO ops.Project (ProjectKey, ProjectCode, DealKey, CompanyKey, ProjectName, ProjectStatus, OwnerName, StartDate, TargetEndDate, ActualEndDate, SourceSystem, CreatedAt)
    VALUES (2, N'PRJ-2026-002', 4, 4, N'Automatización administrativa', N'Completed', N'Equipo de Transformación', '2026-09-29', '2026-10-31', '2026-10-29', N'LOCAL_SEED', '2026-09-29T12:00:00');
SET IDENTITY_INSERT ops.Project OFF;

-- Documents
SET IDENTITY_INSERT ops.Document ON;
IF NOT EXISTS (SELECT 1 FROM ops.Document WHERE DocumentKey = 1)
    INSERT INTO ops.Document (DocumentKey, ProjectKey, DocumentType, DocumentStatus, DueDate, ReceivedAt, ReviewedAt, ReviewedBy, Notes)
    VALUES (1, 1, N'Formulario de relevamiento', N'Approved', '2026-10-25', '2026-10-22T10:00:00', '2026-10-23T10:00:00', N'Revisor demo', N'Dato sintético');
IF NOT EXISTS (SELECT 1 FROM ops.Document WHERE DocumentKey = 2)
    INSERT INTO ops.Document (DocumentKey, ProjectKey, DocumentType, DocumentStatus, DueDate, ReceivedAt, ReviewedAt, ReviewedBy, Notes)
    VALUES (2, 1, N'Inventario de procesos', N'Observed', '2026-11-05', '2026-11-04T10:00:00', '2026-11-06T10:00:00', N'Revisor demo', N'Requiere aclaración de dos pasos');
IF NOT EXISTS (SELECT 1 FROM ops.Document WHERE DocumentKey = 3)
    INSERT INTO ops.Document (DocumentKey, ProjectKey, DocumentType, DocumentStatus, DueDate, ReceivedAt, ReviewedAt, ReviewedBy, Notes)
    VALUES (3, 1, N'Matriz de indicadores', N'Pending', '2026-12-22', NULL, NULL, NULL, N'Pendiente de recepción');
IF NOT EXISTS (SELECT 1 FROM ops.Document WHERE DocumentKey = 4)
    INSERT INTO ops.Document (DocumentKey, ProjectKey, DocumentType, DocumentStatus, DueDate, ReceivedAt, ReviewedAt, ReviewedBy, Notes)
    VALUES (4, 2, N'Checklist de implementación', N'Approved', '2026-10-05', '2026-10-02T10:00:00', '2026-10-03T10:00:00', N'Revisor demo', N'Dato sintético');
IF NOT EXISTS (SELECT 1 FROM ops.Document WHERE DocumentKey = 5)
    INSERT INTO ops.Document (DocumentKey, ProjectKey, DocumentType, DocumentStatus, DueDate, ReceivedAt, ReviewedAt, ReviewedBy, Notes)
    VALUES (5, 2, N'Acta de aceptación', N'Approved', '2026-10-29', '2026-10-28T10:00:00', '2026-10-29T10:00:00', N'Revisor demo', N'Dato sintético');
SET IDENTITY_INSERT ops.Document OFF;

-- Tasks
SET IDENTITY_INSERT ops.Task ON;
IF NOT EXISTS (SELECT 1 FROM ops.Task WHERE TaskKey = 1)
    INSERT INTO ops.Task (TaskKey, ProjectKey, TaskName, TaskStatus, AssignedTo, DueDate, CompletedAt)
    VALUES (1, 1, N'Documentar proceso actual', N'Completed', N'Analista de Procesos', '2026-11-10', '2026-11-09T16:00:00');
IF NOT EXISTS (SELECT 1 FROM ops.Task WHERE TaskKey = 2)
    INSERT INTO ops.Task (TaskKey, ProjectKey, TaskName, TaskStatus, AssignedTo, DueDate, CompletedAt)
    VALUES (2, 1, N'Validar inventario de procesos', N'Blocked', N'Responsable del Cliente', '2026-11-15', NULL);
IF NOT EXISTS (SELECT 1 FROM ops.Task WHERE TaskKey = 3)
    INSERT INTO ops.Task (TaskKey, ProjectKey, TaskName, TaskStatus, AssignedTo, DueDate, CompletedAt)
    VALUES (3, 1, N'Definir tablero de indicadores', N'InProgress', N'Analista BI', '2027-01-05', NULL);
IF NOT EXISTS (SELECT 1 FROM ops.Task WHERE TaskKey = 4)
    INSERT INTO ops.Task (TaskKey, ProjectKey, TaskName, TaskStatus, AssignedTo, DueDate, CompletedAt)
    VALUES (4, 2, N'Configurar flujo de aprobaciones', N'Completed', N'Consultor de Automatización', '2026-10-15', '2026-10-14T16:00:00');
IF NOT EXISTS (SELECT 1 FROM ops.Task WHERE TaskKey = 5)
    INSERT INTO ops.Task (TaskKey, ProjectKey, TaskName, TaskStatus, AssignedTo, DueDate, CompletedAt)
    VALUES (5, 2, N'Entregar documentación final', N'Completed', N'Coordinador', '2026-10-29', '2026-10-29T15:00:00');
SET IDENTITY_INSERT ops.Task OFF;

-- Activity log
SET IDENTITY_INSERT ops.ActivityLog ON;
IF NOT EXISTS (SELECT 1 FROM ops.ActivityLog WHERE ActivityKey = 1)
    INSERT INTO ops.ActivityLog (ActivityKey, EntityType, EntityKey, ActivityType, ActivityAt, Actor, Details)
    VALUES (1, N'DEAL', 1, N'LeadCreated', '2026-12-17T20:37:58', N'Sistema demo', N'Registro ficticio de HubSpot');
IF NOT EXISTS (SELECT 1 FROM ops.ActivityLog WHERE ActivityKey = 2)
    INSERT INTO ops.ActivityLog (ActivityKey, EntityType, EntityKey, ActivityType, ActivityAt, Actor, Details)
    VALUES (2, N'DEAL', 2, N'LeadCreated', '2026-12-17T20:37:59', N'Sistema demo', N'Registro ficticio de HubSpot');
IF NOT EXISTS (SELECT 1 FROM ops.ActivityLog WHERE ActivityKey = 3)
    INSERT INTO ops.ActivityLog (ActivityKey, EntityType, EntityKey, ActivityType, ActivityAt, Actor, Details)
    VALUES (3, N'PROJECT', 1, N'ProjectStarted', '2026-10-20T12:00:00', N'Operaciones', N'Inicio de caso sintético');
IF NOT EXISTS (SELECT 1 FROM ops.ActivityLog WHERE ActivityKey = 4)
    INSERT INTO ops.ActivityLog (ActivityKey, EntityType, EntityKey, ActivityType, ActivityAt, Actor, Details)
    VALUES (4, N'DOCUMENT', 2, N'DocumentObserved', '2026-11-06T10:00:00', N'Revisor demo', N'Documentación con observaciones');
IF NOT EXISTS (SELECT 1 FROM ops.ActivityLog WHERE ActivityKey = 5)
    INSERT INTO ops.ActivityLog (ActivityKey, EntityType, EntityKey, ActivityType, ActivityAt, Actor, Details)
    VALUES (5, N'PROJECT', 2, N'ProjectCompleted', '2026-10-29T16:00:00', N'Operaciones', N'Cierre de caso sintético');
SET IDENTITY_INSERT ops.ActivityLog OFF;

COMMIT TRANSACTION;
