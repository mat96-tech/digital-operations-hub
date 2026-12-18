# Digital Operations Hub

**Independent case study | Digital Operations, Revenue Operations and Business Intelligence**

**Status:** SQL Server and Power BI prototype implemented. Local automation is prepared and awaiting validation on the computer. Final visual evidence is pending.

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
- The local alert script, installer and guide are prepared. The task was installed on the computer and run manually; confirmation that the alert appeared and will recur daily is still pending.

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

The scheduled task queries SQL at 9:00 local time when the computer is available, the Windows session is signed in and SQL Server is running. If a scheduled run is missed, Windows can start it once the computer becomes available. The notification and daily execution still need confirmation on the computer.

## Evidence

- [Project repository](https://github.com/mat96-tech/digital-operations-hub)
- [Architecture](../docs/architecture.md)
- [Standard operating procedure](../docs/sop-lead-to-delivery.md)
- [SQL schema](../database/schema.sql)
- [SQL queries](../database/queries.sql)
- [DAX measures](../powerbi/measures.dax)
- [Local automation guide](../automation/local-sql-alert.md)
- [Implementation status](../docs/implementation-status.md)

Final screenshots of the report and local alert are still needed to close the portfolio draft.

## Demonstrated capabilities

Process documentation and improvement, CRM and RevOps, relational modeling, SQL, KPI definition, dashboard design, controlled local automation and clear communication of limitations.

---

*Independent personal project. This is not a production deployment or work performed for a real client.*
