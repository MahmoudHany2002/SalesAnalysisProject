SET NOCOUNT ON;
USE DataWarehouseAnalytics;
GO

SELECT 'USE DataWarehouseAnalytics;'
UNION ALL SELECT 'GO'
UNION ALL SELECT 'IF SCHEMA_ID(N''gold'') IS NULL EXEC(N''CREATE SCHEMA gold'');'
UNION ALL SELECT 'GO'
UNION ALL SELECT 'INSERT INTO gold.dim_customers (customer_key, customer_id, customer_number, first_name, last_name, country, marital_status, gender, birthdate, create_date) VALUES (' +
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
FROM gold.dim_customers
UNION ALL SELECT 'GO'
UNION ALL SELECT 'INSERT INTO gold.dim_products (product_key, product_id, product_number, product_name, category_id, category, subcategory, maintenance, cost, product_line, start_date) VALUES (' +
	COALESCE(CAST(product_key AS varchar(20)), 'NULL') + ', ' +
	COALESCE(CAST(product_id AS varchar(20)), 'NULL') + ', ' +
	COALESCE('N''' + REPLACE(product_number, '''', '''''') + '''', 'NULL') + ', ' +
	COALESCE('N''' + REPLACE(product_name, '''', '''''') + '''', 'NULL') + ', ' +
	COALESCE('N''' + REPLACE(category_id, '''', '''''') + '''', 'NULL') + ', ' +
	COALESCE('N''' + REPLACE(category, '''', '''''') + '''', 'NULL') + ', ' +
	COALESCE('N''' + REPLACE(subcategory, '''', '''''') + '''', 'NULL') + ', ' +
	COALESCE('N''' + REPLACE(maintenance, '''', '''''') + '''', 'NULL') + ', ' +
	COALESCE(CAST(cost AS varchar(20)), 'NULL') + ', ' +
	COALESCE('N''' + REPLACE(product_line, '''', '''''') + '''', 'NULL') + ', ' +
	COALESCE('''' + CONVERT(varchar(10), start_date, 23) + '''', 'NULL') + ');'
FROM gold.dim_products
UNION ALL SELECT 'GO'
UNION ALL SELECT 'INSERT INTO gold.fact_sales (order_number, product_key, customer_key, order_date, shipping_date, due_date, sales_amount, quantity, price) VALUES (' +
	COALESCE('N''' + REPLACE(order_number, '''', '''''') + '''', 'NULL') + ', ' +
	COALESCE(CAST(product_key AS varchar(20)), 'NULL') + ', ' +
	COALESCE(CAST(customer_key AS varchar(20)), 'NULL') + ', ' +
	COALESCE('''' + CONVERT(varchar(10), order_date, 23) + '''', 'NULL') + ', ' +
	COALESCE('''' + CONVERT(varchar(10), shipping_date, 23) + '''', 'NULL') + ', ' +
	COALESCE('''' + CONVERT(varchar(10), due_date, 23) + '''', 'NULL') + ', ' +
	COALESCE(CAST(sales_amount AS varchar(20)), 'NULL') + ', ' +
	COALESCE(CAST(quantity AS varchar(20)), 'NULL') + ', ' +
	COALESCE(CAST(price AS varchar(20)), 'NULL') + ');'
FROM gold.fact_sales;
