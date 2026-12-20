# Solution architecture

[English README](../README.en.md) · [Spanish architecture](architecture.md)

## Purpose

Provide a fictional digital consultancy with a traceable view of sales opportunities, delivery work and documentation.

## Components and responsibilities

| Component | Role |
|---|---|
| HubSpot CRM | Demonstration records for companies, contacts and deals |
| SQL Server | Relational model and analytical queries for commercial and operational data |
| Power BI Desktop | Report views and DAX measures |
| PowerShell and Windows Task Scheduler | Daily read-only follow-up alert and local logging |
| Human review | Decisions on documents, next steps and exceptions |

## Logical flow

1. Record an enquiry, company and contact.
2. Qualify the opportunity and assign a next step.
3. Track the deal in the CRM.
4. Represent delivery with a project, tasks and documents.
5. Load the relevant demonstration records into the SQL model.
6. Review indicators in Power BI.
7. Review alerts for open deals without a next step.

## Data model and integration

SQL uses internal keys for relationships among companies, contacts, deals, projects, tasks and documents. External CRM identifiers are kept separately. Monetary values are analyzed by currency.

The HubSpot sample and the local SQL scenarios were prepared in a controlled way. The demonstrator has no live synchronization between the two systems. Local-only scenarios are identified as `LOCAL_SEED` in the report.

## Reporting and automation

The Power BI report contains Overview, Revenue Operations, Delivery Operations and Document Control views. Measures provide counts, timing indicators and currency-aware pipeline values.

The local task queries open deals without a next-step date and records the outcome. It does not change business records. The task was reported to have run at 09:00, with a successful query and notification request recorded in the log. Human review remains necessary.

## Boundaries

This is a portfolio prototype using synthetic data. It does not include a production CRM integration, automated approval of documents or payments, or measured business improvements. Power Automate was considered during planning. The implemented alert uses local Windows tools.

## Related material

[Operating procedure](sop-lead-to-delivery.en.md) · [Local alert guide](../automation/local-sql-alert.en.md) · [SQL queries](../database/queries.sql) · [DAX measures](../powerbi/measures.dax)
