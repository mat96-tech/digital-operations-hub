# Power BI model and report

[English README](../README.en.md) · [Spanish Power BI guide](README.md)

## Model

Import the following tables from the local `DigitalOperationsHub` database and use the indicated model names.

| SQL table | Model name |
|---|---|
| core.Company | Company |
| core.Contact | Contact |
| sales.Deal | Deal |
| ops.Project | Project |
| ops.Document | Document |
| ops.Task | Task |
| ops.ActivityLog | ActivityLog |

Use internal keys and single-direction filtering from the one side to the many side.

| One side | Many side | Key | Status |
|---|---|---|---|
| Company | Contact | CompanyKey | Active |
| Company | Deal | CompanyKey | Active |
| Company | Project | CompanyKey | Active |
| Contact | Deal | ContactKey / PrimaryContactKey | Inactive |
| Deal | Project | DealKey | Inactive |
| Project | Document | ProjectKey | Active |
| Project | Task | ProjectKey | Active |

Keep ActivityLog separate in this initial model. Its entity type and key form a polymorphic reference. The inactive relationships avoid competing filter paths through Company.

## Report views

- **Overview** shows key counts and open deals by stage and source.
- **Revenue Operations** shows pipeline by currency, first-contact time and deals without a next step.
- **Delivery Operations** shows project status, tasks, cycle time and on-time completion.
- **Document Control** shows document status and follow-up needs.

Create the measures in [measures.dax](measures.dax) in a Measures table. Compare counts and percentages with [SQL queries](../database/queries.sql). Keep amounts separate by currency and display the relevant filters.

The report was built in Power BI Desktop using the local demonstration database. Local refresh depends on the SQL Server instance being available. Publishing or scheduling refresh in Power BI Service is outside the demonstrated scope.
