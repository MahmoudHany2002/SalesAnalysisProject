# Sales Analysis & Data Engineering SQL Project

![SQL Server](https://img.shields.io/badge/SQL%20Server-Data%20Warehouse-CC2927?logo=microsoftsqlserver&logoColor=white)
![Focus](https://img.shields.io/badge/Focus-Data%20Analysis%20%7C%20Data%20Engineering-0078D4)
![Status](https://img.shields.io/badge/Status-Learning%20Project-2EA44F)

A practical SQL Server project built while studying **Data Analysis** and **Data Engineering**. It uses a small star-schema-style sales warehouse to practice data exploration, dimensional modeling, joins, aggregations, KPI reporting, and reproducible database setup.

## Business questions answered

- What are the main business KPIs: sales, quantity, orders, products, and customers?
- Which categories and products generate the most revenue?
- How are customers distributed by country and gender?
- Which customers generate the highest revenue?
- Which customers have the fewest orders?
- What is the date coverage of the sales data?

## Key metrics in the training dataset

| Metric | Value |
|---|---:|
| Total sales | 29,356,250 |
| Total quantity | 60,423 |
| Average price | 486.04 |
| Total orders | 27,659 |
| Total products | 295 |
| Total customers | 18,484 |
| Sales coverage | 2010-12-29 to 2014-01-28 |

## Data model

```text
gold.dim_customers  1 ---- *  gold.fact_sales  * ---- 1  gold.dim_products
	   customer_key                  customer_key / product_key
```

## Project contents

- `database/01_create_database.sql` - creates the database and `gold` schema.
- `database/02_create_tables.sql` - creates the three warehouse tables.
- `database/03_export_data.sql` - generates portable INSERT statements from an existing database.
- `database/export_seed_query.sql` - repeatable export query for the complete seed file.
- `database/seed_data.sql` - exported training data for all three tables.
- `docs/data_dictionary.md` - table and column documentation.
- `queries/analysis_queries.sql` - business analysis queries and KPI reports.

## Source database

- `gold.dim_customers`: 18,484 rows
- `gold.dim_products`: 295 rows
- `gold.fact_sales`: 60,398 rows

## How to run

1. Execute `database/01_create_database.sql`.
2. Execute `database/02_create_tables.sql`.
3. Execute `database/seed_data.sql` to load the training data.
4. Execute `queries/analysis_queries.sql` to run the reports.

Run `seed_data.sql` only once per database because it inserts the complete dataset.

## Skills demonstrated

**Data Analysis:** exploratory SQL, KPI design, grouping, ranking, customer segmentation, and revenue analysis.

**Data Engineering:** database initialization, schema creation, dimensional modeling concepts, repeatable data loading, seed scripts, and documentation.

**SQL Server:** `JOIN`, `GROUP BY`, `UNION ALL`, `COUNT(DISTINCT ...)`, `TOP`, `DATEDIFF`, and `INFORMATION_SCHEMA`.

See the full [data dictionary](docs/data_dictionary.md).

## Next improvements

- Add data-quality checks for nulls, duplicates, and orphan keys.
- Add indexes and compare query plans.
- Build a Power BI dashboard from the KPI queries.
- Add an incremental load process and audit columns.

## Author

**Mahmoud Hany** - Data Analysis and Data Engineering learner.

[GitHub profile](https://github.com/MahmoudHany2002)
