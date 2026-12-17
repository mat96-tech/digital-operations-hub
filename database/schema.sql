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

CREATE TABLE core.Company (
    CompanyKey       INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_Company PRIMARY KEY,
    CompanyName      NVARCHAR(160) NOT NULL,
    Industry         NVARCHAR(100) NULL,
    CountryCode      CHAR(2) NULL,
    LeadSource       NVARCHAR(80) NULL,
    CreatedAt        DATETIME2(0) NOT NULL CONSTRAINT DF_Company_CreatedAt DEFAULT SYSUTCDATETIME(),
    IsActive         BIT NOT NULL CONSTRAINT DF_Company_IsActive DEFAULT 1
);
GO

CREATE TABLE core.Contact (
    ContactKey       INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_Contact PRIMARY KEY,
    CompanyKey       INT NOT NULL,
    FullName         NVARCHAR(160) NOT NULL,
    JobTitle         NVARCHAR(120) NULL,
    Email            NVARCHAR(254) NULL,
    CreatedAt        DATETIME2(0) NOT NULL CONSTRAINT DF_Contact_CreatedAt DEFAULT SYSUTCDATETIME(),
    CONSTRAINT FK_Contact_Company FOREIGN KEY (CompanyKey) REFERENCES core.Company(CompanyKey)
);
GO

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
GO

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
GO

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
GO

CREATE TABLE ops.ActivityLog (
    ActivityKey      BIGINT IDENTITY(1,1) NOT NULL CONSTRAINT PK_ActivityLog PRIMARY KEY,
    EntityType       NVARCHAR(40) NOT NULL,
    EntityKey        INT NOT NULL,
    ActivityType     NVARCHAR(80) NOT NULL,
    ActivityAt       DATETIME2(0) NOT NULL CONSTRAINT DF_ActivityLog_ActivityAt DEFAULT SYSUTCDATETIME(),
    Actor            NVARCHAR(120) NULL,
    Details          NVARCHAR(1000) NULL
);
GO

CREATE INDEX IX_Contact_CompanyKey ON core.Contact(CompanyKey);
CREATE INDEX IX_Deal_CompanyKey_Stage ON sales.Deal(CompanyKey, PipelineStage);
CREATE INDEX IX_Project_Status_TargetEndDate ON ops.Project(ProjectStatus, TargetEndDate);
CREATE INDEX IX_Document_Project_Status ON ops.Document(ProjectKey, DocumentStatus);
CREATE INDEX IX_ActivityLog_Entity ON ops.ActivityLog(EntityType, EntityKey, ActivityAt);
GO
