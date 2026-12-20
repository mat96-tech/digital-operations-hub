# Digital Operations Hub

[Español](README.md) · [Case study in English](portfolio/case-study-en.md) · [Notion case study](https://app.notion.com/p/43a3ee76c43e81b58fc4c9440586cfcd)

**Independent case study | Business Intelligence, Revenue Operations and digital operations**

Digital Operations Hub is a portfolio demonstrator for a fictional digital consultancy. It connects sales follow-up, project delivery and reporting through a relational SQL Server model, a four-page Power BI report and a local follow-up alert.

## What it demonstrates

- CRM and Revenue Operations concepts using a small HubSpot demonstration sample.
- Relational modeling and analytical queries in SQL Server.
- DAX measures and interactive Power BI report pages.
- A daily, read-only local alert using PowerShell and Windows Task Scheduler.
- Process documentation, metric definitions and human review of exceptions.

## Workflow and scope

1. Record and qualify an enquiry in the CRM.
2. Track the opportunity and its next step.
3. Represent delivery through projects, tasks and documents.
4. Load demonstration data into SQL Server through a controlled process.
5. Review commercial and operational indicators in Power BI.
6. Use the local alert to identify open deals without a next step.

The CRM sample and local SQL scenarios use fictional data. There is no live synchronization between HubSpot and SQL Server. Amounts are reported separately by currency. No client savings or conversion improvements were measured.

## Report views

| View | Focus |
|---|---|
| Overview | Key commercial and operational indicators |
| Revenue Operations | Open deals, pipeline and first-contact time |
| Delivery Operations | Projects, tasks and target dates |
| Document Control | Document status and follow-up |

## Explore the deliverables

- [English case study](portfolio/case-study-en.md)
- [Project architecture](docs/architecture.en.md)
- [Operating procedure](docs/sop-lead-to-delivery.en.md)
- [SQL schema](database/schema.sql), [sample data](database/seed.sql) and [analytical queries](database/queries.sql)
- [Power BI model guide](powerbi/README.en.md) and [DAX measures](powerbi/measures.dax)
- [Local alert guide](automation/local-sql-alert.en.md)
- [Implementation status](docs/implementation-status.en.md) · [Spanish case study](portfolio/case-study-es.md)

The SQL and DAX files are shared across both languages. Some code comments and supporting reference files remain in Spanish.

## Reproduce the demonstration

1. Use a local SQL Server instance and create a dedicated demonstration database named `DigitalOperationsHub`.
2. Run `database/schema.sql`, then `database/seed.sql`, followed by `database/queries.sql` in the demonstration database.
3. Follow the [Power BI model guide](powerbi/README.en.md) to import tables, configure relationships and create measures.
4. Follow the [local alert guide](automation/local-sql-alert.en.md) if you want to run the scheduled alert.

The Power BI report was built and checked in Desktop. The scheduled alert was reported to have run at 09:00, with a successful query and a Windows notification request recorded in the local log. A notification request alone does not prove that a person saw the notification.

## Limitations

This is an independent demonstration, not a production deployment. The report and alert depend on the local environment. The alert identifies exceptions for human follow-up and does not modify CRM or SQL business records.
