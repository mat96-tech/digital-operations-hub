# Digital Operations Hub

**Independent case study | Digital Operations, Revenue Operations and Business Intelligence**

**Status:** implemented SQL Server and Power BI demonstrator with a scheduled local alert and four report pages.

## Context

A small digital consultancy needs to manage SME enquiries, sales opportunities and transformation projects. When information is spread across email, documents and spreadsheets, it becomes harder to track commercial next steps, outstanding documentation and project status.

## Objective

Build a demonstrator that connects commercial follow-up with project management and operational analysis, using a clear data model, reviewable metrics and a local follow-up alert.

## Implemented solution

1. **CRM and Revenue Operations:** a sample of companies, contacts and deals in HubSpot.
2. **Operational management:** projects, tasks, documents, owners and statuses in a local database.
3. **Data:** a SQL Server relational model with separate internal keys and external references.
4. **Business Intelligence:** a Power BI report with Overview, Revenue Operations, Delivery Operations and Document Control pages.
5. **Automation:** PowerShell and Windows Task Scheduler to alert on open deals without a next step, with a local log.

The conceptual workflow moves from a commercial enquiry through follow-up and operational delivery to management reporting. For this demonstrator, HubSpot and SQL records are not synchronized live: six fictional CRM records and synthetic local data were used for the operational components.

The automation detects and notifies. It does not approve documents, create HubSpot tasks, change sales stages or close deals.

## Technology stack

- HubSpot CRM
- SQL Server / T-SQL
- Power BI / DAX
- Windows PowerShell 5.1 and Task Scheduler
- GitHub and GitHub Actions

Power Automate was evaluated, but the account does not include the required premium/local connector. To avoid recurring costs, the alert was implemented as a local computer task that queries SQL with Windows authentication.

## Scope and validation

- The user ran the SQL schema, synthetic seed and analytics queries in SQL Server and reported that the queries completed without errors.
- Tables were imported and relationships configured in Power BI.
- The user reported that the report cards, visuals, measures and slicer work.
- The local alert was installed in Task Scheduler. The user reported a scheduled 09:00 run with result `0x0`. The log recorded a completed query and a notification request.

## Defined metrics

- Open deals by stage and source.
- Pipeline amount kept separate by currency.
- Average time to first contact.
- Deals without a next step.
- Active projects and cycle time.
- Documents by status.
- Overdue tasks.
- On-time completion.

## Data, outcomes and limitations

The case uses fictional HubSpot records and synthetic SQL Server data. The report is a limited sample; it is not a live integration between the two systems.

The user observed demonstration values, including a 1.15-hour average time to first contact. These values describe only the seed data and are not real business outcomes. No operational improvements, savings, conversion increases or time reductions were measured.

The scheduled task queries SQL at 9:00 local time when the computer is available, the Windows session is signed in and SQL Server is running. If a scheduled run is missed, Windows can start it once the computer becomes available. The log confirms the notification request. The user did not confirm seeing the notification during that run.

## Evidence

- [Project repository](https://github.com/mat96-tech/digital-operations-hub)
- [Architecture](../docs/architecture.en.md)
- [Standard operating procedure](../docs/sop-lead-to-delivery.en.md)
- [SQL schema](../database/schema.sql)
- [SQL queries](../database/queries.sql)
- [DAX measures](../powerbi/measures.dax)
- [Local automation guide](../automation/local-sql-alert.en.md)
- [Implementation status](../docs/implementation-status.en.md)

The [visual case study in Notion](https://app.notion.com/p/43a3ee76c43e81b58fc4c9440586cfcd) includes the four report views and an illustrative explorer.

## Demonstrated capabilities

Process documentation and improvement, CRM and RevOps, relational modeling, SQL, KPI definition, dashboard design, controlled local automation and clear communication of limitations.

---

*Independent personal project. This is not a production deployment or work performed for a real client.*
