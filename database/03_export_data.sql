USE DataWarehouseAnalytics;
GO

-- Use SSMS Generate Scripts for a complete export of all three tables.
-- The following example generates INSERT statements for dim_customers.
-- Save the result as database/seed_data.sql only for a private or anonymized repository.

SELECT 'INSERT INTO gold.dim_customers (customer_key, customer_id, customer_number, first_name, last_name, country, marital_status, gender, birthdate, create_date) VALUES (' +
	   COALESCE(CAST(customer_key AS varchar(20)), 'NULL') + ', ' +
	   COALESCE(CAST(customer_id AS varchar(20)), 'NULL') + ', ' +
	   COALESCE('N''' + REPLACE(customer_number, '''', '''''') + '''', 'NULL') + ', ' +
	   COALESCE('N''' + REPLACE(first_name, '''', '''''') + '''', 'NULL') + ', ' +
	   COALESCE('N''' + REPLACE(last_name, '''', '''''') + '''', 'NULL') + ', ' +
	   COALESCE('N''' + REPLACE(country, '''', '''''') + '''', 'NULL') + ', ' +
	   COALESCE('N''' + REPLACE(marital_status, '''', '''''') + '''', 'NULL') + ', ' +
	   COALESCE('N''' + REPLACE(gender, '''', '''''') + '''', 'NULL') + ', ' +
	   COALESCE('''' + CONVERT(varchar(10), birthdate, 23) + '''', 'NULL') + ', ' +
	   COALESCE('''' + CONVERT(varchar(10), create_date, 23) + '''', 'NULL') + ');'
FROM gold.dim_customers;
