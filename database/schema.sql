/*
Digital Operations Hub
SQL Server — esquema inicial (v0.1)

Todos los datos de prueba deben ser sintéticos.
Ejecutar en una base de datos local creada para este proyecto.
*/

IF SCHEMA_ID('core') IS NULL EXEC('CREATE SCHEMA core');
IF SCHEMA_ID('sales') IS NULL EXEC('CREATE SCHEMA sales');
IF SCHEMA_ID('ops') IS NULL EXEC('CREATE SCHEMA ops');
GO

IF OBJECT_ID(N'core.Company', N'U') IS NULL
BEGIN
    CREATE TABLE core.Company (
    CompanyKey       INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_Company PRIMARY KEY,
    CompanyName      NVARCHAR(160) NOT NULL,
    Industry         NVARCHAR(100) NULL,
    CountryCode      CHAR(2) NULL,
    LeadSource       NVARCHAR(80) NULL,
    CreatedAt        DATETIME2(0) NOT NULL CONSTRAINT DF_Company_CreatedAt DEFAULT SYSUTCDATETIME(),
    IsActive         BIT NOT NULL CONSTRAINT DF_Company_IsActive DEFAULT 1
    );
END;
GOO

IF OBJECT_ID(N'core.Contact', N'U') IS NULL
BEGIN
    CREATE TABLE core.Contact (
    ContactKey       INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_Contact PRIMARY KEY,
    CompanyKey       INT NOT NULL,
    FullName         NVARCHAR(160) NOT NULL,
    JobTitle         NVARCHAR(120) NULL,
    Email            NVARCHAR(254) NULL,
    CreatedAt        DATETIME2(0) NOT NULL CONSTRAINT DF_Contact_CreatedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT FK_Contact_Company FOREIGN KEY (CompanyKey) REFERENCES core.Company(CompanyKey)
    );
END;
GOO

IF OBJECT_ID(N'sales.Deal', N'U') IS NULL
BEGIN
    CREATE TABLE sales.Deal (
    DealKey          INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_Deal PRIMARY KEY,
    CompanyKey       INT NOT NULL,
    PrimaryContactKey INT NULL,
    DealName         NVARCHAR(180) NOT NULL,
    PipelineStage    NVARCHAR(60) NOT NULL,
    Amount           DECIMAL(18,2) NULL,
    CurrencyCode     CHAR(3) NULL,
    CreatedDate      DATE NOT NULL,
    ExpectedCloseDate DATE NULL,
    ClosedDate       DATE NULL,
    LossReason       NVARCHAR(250) NULL,
    CONSTRAINT FK_Deal_Company FOREIGN KEY (CompanyKey) REFERENCES core.Company(CompanyKey),
    CONSTRAINT FK_Deal_Contact FOREIGN KEY (PrimaryContactKey) REFERENCES core.Contact(ContactKey),
    CONSTRAINT CK_Deal_Amount CHECK (Amount IS NULL OR Amount >= 0)
    );
END;
GOO

IF OBJECT_ID(N'ops.Project', N'U') IS NULL
BEGIN
    CREATE TABLE ops.Project (
    ProjectKey       INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_Project PRIMARY KEY,
    DealKey          INT NULL,
    CompanyKey       INT NOT NULL,
    ProjectName      NVARCHAR(180) NOT NULL,
    ProjectStatus    NVARCHAR(30) NOT NULL,
    OwnerName        NVARCHAR(120) NULL,
    StartDate        DATE NULL,
    TargetEndDate    DATE NULL,
    ActualEndDate    DATE NULL,
    CreatedAt        DATETIME2(0) NOT NULL CONSTRAINT DF_Project_CreatedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT FK_Project_Deal FOREIGN KEY (DealKey) REFERENCES sales.Deal(DealKey),
    CONSTRAINT FK_Project_Company FOREIGN KEY (CompanyKey) REFERENCES core.Company(CompanyKey),
    CONSTRAINT CK_Project_Status CHECK (ProjectStatus IN
        ('NotStarted', 'InProgress', 'OnHold', 'InReview', 'Completed', 'Cancelled'))
    );
END;
GOO

IF OBJECT_ID(N'ops.Document', N'U') IS NULL
BEGIN
    CREATE TABLE ops.Document (
    DocumentKey      INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_Document PRIMARY KEY,
    ProjectKey       INT NOT NULL,
    DocumentType     NVARCHAR(80) NOT NULL,
    DocumentStatus   NVARCHAR(30) NOT NULL,
    ReceivedAt       DATETIME2(0) NULL,
    ReviewedAt       DATETIME2(0) NULL,
    ReviewedBy       NVARCHAR(120) NULL,
    Notes            NVARCHAR(500) NULL,
    CONSTRAINT FK_Document_Project FOREIGN KEY (ProjectKey) REFERENCES ops.Project(ProjectKey),
    CONSTRAINT CK_Document_Status CHECK (DocumentStatus IN
        ('Pending', 'Received', 'InReview', 'Observed', 'Approved', 'NotRequired'))
    );
END;
GOO

IF OBJECT_ID(N'ops.ActivityLog', N'U') IS NULL
BEGIN
    CREATE TABLE ops.ActivityLog (
    ActivityKey      BIGINT IDENTITY(1,1) NOT NULL CONSTRAINT PK_ActivityLog PRIMARY KEY,
    EntityType       NVARCHAR(40) NOT NULL,
    EntityKey        INT NOT NULL,
    ActivityType     NVARCHAR(80) NOT NULL,
    ActivityAt       DATETIME2(0) NOT NULL CONSTRAINT DF_ActivityLog_ActivityAt DEFAULT SYSUTCDATETIME(),
    Actor            NVARCHAR(120) NULL,
    Details          NVARCHAR(1000) NULL
    );
END;
GOO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_Contact_CompanyKey' AND object_id = OBJECT_ID('core.Contact'))
    CREATE INDEX IX_Contact_CompanyKey ON core.Contact(CompanyKey);
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_Deal_CompanyKey_Stage' AND object_id = OBJECT_ID('sales.Deal'))
    CREATE INDEX IX_Deal_CompanyKey_Stage ON sales.Deal(CompanyKey, PipelineStage);
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_Project_Status_TargetEndDate' AND object_id = OBJECT_ID('ops.Project'))
    CREATE INDEX IX_Project_Status_TargetEndDate ON ops.Project(ProjectStatus, TargetEndDate);
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_Document_Project_Status' AND object_id = OBJECT_ID('ops.Document'))
    CREATE INDEX IX_Document_Project_Status ON ops.Document(ProjectKey, DocumentStatus);
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_ActivityLog_Entity' AND object_id = OBJECT_ID('ops.ActivityLog'))
    CREATE INDEX IX_ActivityLog_Entity ON ops.ActivityLog(EntityType, EntityKey, ActivityAt);
GO


/*
v0.2 — extensión del esquema para el MVP.
Ejecutar una vez después de la sección de creación inicial de tablas y antes
de database/seed.sql. Se incluyen comprobaciones para volver a ejecutar esta
extensión sin intentar agregar columnas existentes.
*/

IF COL_LENGTH('core.Company', 'SourceSystem') IS NULL
    ALTER TABLE core.Company ADD SourceSystem NVARCHAR(30) NOT NULL
        CONSTRAINT DF_Company_Source DEFAULT 'LOCAL_SEED';
IF COL_LENGTH('core.Company', 'ExternalRecordId') IS NULL
    ALTER TABLE core.Company ADD ExternalRecordId NVARCHAR(100) NULL;
GO

IF COL_LENGTH('core.Contact', 'SourceSystem') IS NULL
    ALTER TABLE core.Contact ADD SourceSystem NVARCHAR(30) NOT NULL
        CONSTRAINT DF_Contact_Source DEFAULT 'LOCAL_SEED';
IF COL_LENGTH('core.Contact', 'ExternalRecordId') IS NULL
    ALTER TABLE core.Contact ADD ExternalRecordId NVARCHAR(100) NULL;
GO

IF COL_LENGTH('sales.Deal', 'PipelineName') IS NULL
    ALTER TABLE sales.Deal ADD PipelineName NVARCHAR(80) NOT NULL
        CONSTRAINT DF_Deal_Pipeline DEFAULT 'default';
IF COL_LENGTH('sales.Deal', 'LeadCreatedAt') IS NULL
BEGIN
    ALTER TABLE sales.Deal ADD LeadCreatedAt DATETIME2(0) NULL;
    UPDATE sales.Deal SET LeadCreatedAt = CAST(CreatedDate AS DATETIME2(0))
    WHERE LeadCreatedAt IS NULL;
    ALTER TABLE sales.Deal ALTER COLUMN LeadCreatedAt DATETIME2(0) NOT NULL;
END;
IF COL_LENGTH('sales.Deal', 'FirstContactAt') IS NULL
    ALTER TABLE sales.Deal ADD FirstContactAt DATETIME2(0) NULL;
IF COL_LENGTH('sales.Deal', 'NextStepAt') IS NULL
    ALTER TABLE sales.Deal ADD NextStepAt DATETIME2(0) NULL;
IF COL_LENGTH('sales.Deal', 'NextStepDescription') IS NULL
    ALTER TABLE sales.Deal ADD NextStepDescription NVARCHAR(250) NULL;
IF COL_LENGTH('sales.Deal', 'SourceSystem') IS NULL
    ALTER TABLE sales.Deal ADD SourceSystem NVARCHAR(30) NOT NULL
        CONSTRAINT DF_Deal_Source DEFAULT 'LOCAL_SEED';
IF COL_LENGTH('sales.Deal', 'ExternalRecordId') IS NULL
    ALTER TABLE sales.Deal ADD ExternalRecordId NVARCHAR(100) NULL;
GO

IF COL_LENGTH('ops.Project', 'ProjectCode') IS NULL
BEGIN
    ALTER TABLE ops.Project ADD ProjectCode NVARCHAR(30) NULL;
    UPDATE ops.Project SET ProjectCode = CONCAT('PRJ-', ProjectKey)
    WHERE ProjectCode IS NULL;
    ALTER TABLE ops.Project ALTER COLUMN ProjectCode NVARCHAR(30) NOT NULL;
END;
IF COL_LENGTH('ops.Project', 'SourceSystem') IS NULL
    ALTER TABLE ops.Project ADD SourceSystem NVARCHAR(30) NOT NULL
        CONSTRAINT DF_Project_Source DEFAULT 'LOCAL_SEED';
IF COL_LENGTH('ops.Project', 'ExternalRecordId') IS NULL
    ALTER TABLE ops.Project ADD ExternalRecordId NVARCHAR(100) NULL;
GO

IF COL_LENGTH('ops.Document', 'DueDate') IS NULL
    ALTER TABLE ops.Document ADD DueDate DATE NULL;
GO

IF OBJECT_ID(N'ops.Task', N'U') IS NULL
BEGIN
    CREATE TABLE ops.Task (
        TaskKey          INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_Task PRIMARY KEY,
        ProjectKey       INT NOT NULL,
        TaskName         NVARCHAR(180) NOT NULL,
        TaskStatus       NVARCHAR(30) NOT NULL,
        AssignedTo       NVARCHAR(120) NULL,
        DueDate          DATE NULL,
        CompletedAt      DATETIME2(0) NULL,
        CONSTRAINT FK_Task_Project FOREIGN KEY (ProjectKey) REFERENCES ops.Project(ProjectKey),
        CONSTRAINT CK_Task_Status CHECK (TaskStatus IN
            ('Pending', 'InProgress', 'Blocked', 'Completed', 'Cancelled'))
    );
END;
GO

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'UX_Company_Source_External' AND object_id = OBJECT_ID('core.Company'))
    CREATE UNIQUE INDEX UX_Company_Source_External ON core.Company(SourceSystem, ExternalRecordId)
    WHERE ExternalRecordId IS NOT NULL;
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'UX_Contact_Source_External' AND object_id = OBJECT_ID('core.Contact'))
    CREATE UNIQUE INDEX UX_Contact_Source_External ON core.Contact(SourceSystem, ExternalRecordId)
    WHERE ExternalRecordId IS NOT NULL;
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'UX_Deal_Source_External' AND object_id = OBJECT_ID('sales.Deal'))
    CREATE UNIQUE INDEX UX_Deal_Source_External ON sales.Deal(SourceSystem, ExternalRecordId)
    WHERE ExternalRecordId IS NOT NULL;
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'UX_Project_ProjectCode' AND object_id = OBJECT_ID('ops.Project'))
    CREATE UNIQUE INDEX UX_Project_ProjectCode ON ops.Project(ProjectCode);
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_Task_Project_Status_DueDate' AND object_id = OBJECT_ID('ops.Task'))
    CREATE INDEX IX_Task_Project_Status_DueDate ON ops.Task(ProjectKey, TaskStatus, DueDate);
GO
