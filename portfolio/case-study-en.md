# Digital Operations Hub

**Independent case study | Digital Operations, Revenue Operations and Business Intelligence**

**Status:** portfolio draft. Design and implementation assets prepared; validation in SQL Server, Power BI and Power Automate is still pending.

## Context

A small digital consultancy needs to manage SME enquiries, sales opportunities and transformation projects. Information can become scattered across email, documents and spreadsheets, limiting visibility into sales follow-up, outstanding documentation and operational performance.

## Objective

Design a demonstrator workflow that connects commercial management with project delivery and performance analysis, improving traceability and access to operational metrics.

## Proposed solution

The case study is structured around five components:

1. **CRM and Revenue Operations:** companies, contacts, deals, stages and next steps in HubSpot.
2. **Operational management:** projects, tasks, documents, owners and statuses.
3. **Data:** a relational SQL Server model with separate internal keys and external references.
4. **Business Intelligence:** commercial and operational metrics in Power BI.
5. **Automation:** alerts for open opportunities without a next step, including human review and error logging.

## Process flow

SME enquiry → CRM registration and qualification → opportunity follow-up → project creation after commercial close → document and task control → SQL consolidation → management dashboard.

Automation is limited to detection and notification. It does not approve documents, change sales stages or close deals on its own.

## Technology stack

- HubSpot CRM
- SQL Server / T-SQL
- Power BI / DAX
- Microsoft Power Automate (design documented; deployment pending)
- GitHub and GitHub Actions

## Assets currently implemented in the repository

- Documented architecture and standard operating procedure.
- Relational schema and SQL seed with synthetic data.
- Queries for pipeline, first response, documents, tasks, schedule compliance and data quality.
- KPI dictionary and initial DAX measures.
- Alert workflow specification.
- Automated repository asset-integrity tests in GitHub Actions.

## Defined metrics

- Open opportunities and pipeline amount by currency.
- Average time to first contact.
- Open opportunities without a next step.
- Active projects and cycle time.
- Outstanding or observed documents.
- Overdue tasks.
- On-time project completion.

## Data and outcomes

The project uses fictional organisations, contacts, deals and metrics only. Two companies, two contacts and two deals were created as demonstration records in a private HubSpot portal. Additional project, document and task records remain in the synthetic SQL environment.

**No real operational improvements or commercial outcomes have been measured.** The dashboard and automation must be executed and validated before quantitative results are presented. No savings, conversion uplift or cycle-time reductions are claimed without evidence.

## Evidence

- [Project repository](https://github.com/mat96-tech/digital-operations-hub)
- [Architecture](../docs/architecture.md)
- [Standard operating procedure](../docs/sop-lead-to-delivery.md)
- [SQL schema](../database/schema.sql)
- [SQL queries](../database/queries.sql)
- [DAX measures](../powerbi/measures.dax)
- [Implementation status](../docs/implementation-status.md)

## Demonstrated capabilities

Process optimisation and documentation, CRM and RevOps, relational data modelling, SQL querying, KPI definition, dashboard design, controlled automation and structured delivery of a scoped digital operations project.

---

*Independent personal project. This is not a production deployment or work performed for a real client.*
