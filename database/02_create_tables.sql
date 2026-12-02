USE DataWarehouseAnalytics;
GO

IF OBJECT_ID(N'gold.dim_customers', N'U') IS NULL
BEGIN
	CREATE TABLE gold.dim_customers
	(
		customer_key int NULL,
		customer_id int NULL,
		customer_number nvarchar(50) NULL,
		first_name nvarchar(50) NULL,
		last_name nvarchar(50) NULL,
		country nvarchar(50) NULL,
		marital_status nvarchar(50) NULL,
		gender nvarchar(50) NULL,
		birthdate date NULL,
		create_date date NULL
	);
END;
GO

IF OBJECT_ID(N'gold.dim_products', N'U') IS NULL
BEGIN
	CREATE TABLE gold.dim_products
	(
		product_key int NULL,
		product_id int NULL,
		product_number nvarchar(50) NULL,
		product_name nvarchar(50) NULL,
		category_id nvarchar(50) NULL,
		category nvarchar(50) NULL,
		subcategory nvarchar(50) NULL,
		maintenance nvarchar(50) NULL,
		cost int NULL,
		product_line nvarchar(50) NULL,
		start_date date NULL
	);
END;
GO

IF OBJECT_ID(N'gold.fact_sales', N'U') IS NULL
BEGIN
	CREATE TABLE gold.fact_sales
	(
		order_number nvarchar(50) NULL,
		product_key int NULL,
		customer_key int NULL,
		order_date date NULL,
		shipping_date date NULL,
		due_date date NULL,
		sales_amount int NULL,
		quantity tinyint NULL,
		price int NULL
	);
END;
GO
