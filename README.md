# Sales Analysis Project

SQL Server analysis project for the `DataWarehouseAnalytics` database.

## Project contents

- `database/01_create_database.sql` - creates the database and `gold` schema.
- `database/02_create_tables.sql` - creates the three warehouse tables.
- `database/03_export_data.sql` - generates portable INSERT statements from an existing database.
- `database/seed_data.sql` - exported training data for all three tables.
- `queries/analysis_queries.sql` - business analysis queries and KPI reports.

## Source database

- `gold.dim_customers`: 18,484 rows
- `gold.dim_products`: 295 rows
- `gold.fact_sales`: 60,398 rows

## Run the project

1. Execute `database/01_create_database.sql` in SSMS.
2. Execute `database/02_create_tables.sql`.
3. To preserve the source data, generate a seed script using `database/03_export_data.sql` or SSMS Generate Scripts.
4. Execute `database/seed_data.sql` to load the training data.
5. Execute `queries/analysis_queries.sql`.

This repository is a training project and includes the exported database data in `database/seed_data.sql`.
