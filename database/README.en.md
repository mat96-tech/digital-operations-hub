# SQL Server demonstration database

[English README](../README.en.md) · [Spanish database guide](README.md)

## Files

- [schema.sql](schema.sql) creates the relational schemas, tables, columns and indexes.
- [seed.sql](seed.sql) inserts synthetic demonstration records.
- [queries.sql](queries.sql) contains analytical queries and checks.

## Local demonstration

Create and select a dedicated local database named `DigitalOperationsHub`. Run the schema, seed and queries in that order in SQL Server Management Studio. Use only the demonstration database.

## Data and traceability

Internal SQL keys are separate from external CRM identifiers. The HubSpot sample and local scenarios are fictional. Local-only records are marked `LOCAL_SEED` and are not synchronized to HubSpot. Amounts in different currencies should be reported separately.

`DATETIME2` values are interpreted as UTC. Business dates stored as `DATE` have no time component.
