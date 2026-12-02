IF DB_ID(N'DataWarehouseAnalytics') IS NULL
BEGIN
	CREATE DATABASE DataWarehouseAnalytics;
END;
GO

USE DataWarehouseAnalytics;
GO

IF SCHEMA_ID(N'gold') IS NULL
BEGIN
	EXEC(N'CREATE SCHEMA gold');
END;
GO
