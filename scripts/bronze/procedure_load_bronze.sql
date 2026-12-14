/*
===============================================================================
Stored Procedure: Load Bronze Layer (Source -> Bronze)
===============================================================================
Script Purpose:
    This stored procedure loads data into the 'bronze' schema from external CSV files. 
    It performs the following actions:
    - Truncates the bronze tables before loading data.
    - Uses the `BULK INSERT` command to load data from csv Files to bronze tables.

Parameters:
    None. 
	  This stored procedure does not accept any parameters or return any values.

Usage Example:
    EXEC bronze.load_bronze;
===============================================================================
*/

CREATE OR ALTER PROCEDURE bronze.load_bronze AS
BEGIN
	DECLARE @start_time DATETIME, @end_time DATETIME, @batch_start_time DATETIME, @batch_end_time DATETIME;
	SET @batch_start_time = GETDATE();
	BEGIN TRY
		PRINT'____________________________________________';
		PRINT'LOADING BRONZE LAYER';
		PRINT'____________________________________________';
	
		PRINT'LOADING TABLES FROM CRM SOURCE';

		SET @start_time = GETDATE();
		print'>>>>>>>> Truncating table bronze.crm_cust_info';
		TRUNCATE TABLE bronze.crm_cust_info;
		PRINT'>>>>>>>> Inserting data into table bronze.crm_cust_info';
		BULK INSERT bronze.crm_cust_info
		FROM 'C:\Users\AbelCWanda\Documents\Courses\Analytics Mentoring 2026\DW-PROJECT\P1_SQL Data Warehouse from Scratch\sqk_dataWarehouse_project\Data-Warehouse-Project-SalesHP\datasets\source_crm\cust_info.csv'
		WITH(
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT'This table get '+CAST(DATEDIFF(second,@start_time,@end_time) AS NVARCHAR)+' seconds to Load';
		
		print'-----------------------------------------------';
		SET @start_time = GETDATE();
		print'>>>>>>>> Truncating table bronze.crm_prd_info';
		TRUNCATE TABLE bronze.crm_prd_info;
		PRINT'>>>>>>>> Inserting data into table bronze.crm_prd_info';
		BULK INSERT bronze.crm_prd_info
		FROM 'C:\Users\AbelCWanda\Documents\Courses\Analytics Mentoring 2026\DW-PROJECT\P1_SQL Data Warehouse from Scratch\sqk_dataWarehouse_project\Data-Warehouse-Project-SalesHP\datasets\source_crm\prd_info.csv'
		WITH(
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK 
		);
		SET @end_time = GETDATE();
		PRINT'This table get '+CAST(DATEDIFF(second,@start_time,@end_time) AS NVARCHAR)+' seconds to Load';

		print'--------------------------------------------------------';
		SET @start_time = GETDATE();
		print'>>>>>>>> Truncating table bronze.crm_sales_details';
		TRUNCATE TABLE bronze.crm_sales_details;
		PRINT'>>>>>>>> Inserting data into table bronze.crm_sales_details';
		BULK INSERT bronze.crm_sales_details
		FROM 'C:\Users\AbelCWanda\Documents\Courses\Analytics Mentoring 2026\DW-PROJECT\P1_SQL Data Warehouse from Scratch\sqk_dataWarehouse_project\Data-Warehouse-Project-SalesHP\datasets\source_crm\sales_details.csv'
		WITH(
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT'This table get '+CAST(DATEDIFF(second,@start_time,@end_time) AS NVARCHAR)+' seconds to Load';

		PRINT'________________________________________________________';
		PRINT'LOADING TABLES FROM ERP SOURCE';

		SET @start_time = GETDATE();
		print'>>>>>>>> Truncating table bronze.erp_cust_az12';
		TRUNCATE TABLE bronze.erp_cust_az12;
		PRINT'>>>>>>>> Inserting data into table bronze.erp_cust_az12';
		BULK INSERT bronze.erp_cust_az12
		FROM 'C:\Users\AbelCWanda\Documents\Courses\Analytics Mentoring 2026\DW-PROJECT\P1_SQL Data Warehouse from Scratch\sqk_dataWarehouse_project\Data-Warehouse-Project-SalesHP\datasets\source_erp\CUST_AZ12.CSV'
		WITH(
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT'This table get '+CAST(DATEDIFF(second,@start_time,@end_time) AS NVARCHAR)+' seconds to Load';

		PRINT'----------------------------------------------------------------';
		SET @start_time = GETDATE();
		print'>>>>>>>> Truncating table bronze.erp_loc_a101';
		TRUNCATE TABLE bronze.erp_loc_a101;
		PRINT'>>>>>>>> Inserting data into table bronze.erp_loc_a101';
		BULK INSERT bronze.erp_loc_a101
		FROM 'C:\Users\AbelCWanda\Documents\Courses\Analytics Mentoring 2026\DW-PROJECT\P1_SQL Data Warehouse from Scratch\sqk_dataWarehouse_project\Data-Warehouse-Project-SalesHP\datasets\source_erp\LOC_A101.csv'
		WITH(
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT'This table get '+CAST(DATEDIFF(second,@start_time,@end_time) AS NVARCHAR)+' seconds to Load';
		PRINT'-------------------------------------------------------';
		
		SET @start_time = GETDATE();
		print'>>>>>>>> Truncating table bronze.erp_px_cat_g1v2';
		TRUNCATE TABLE bronze.erp_px_cat_g1v2;
		PRINT'>>>>>>>> Inserting data into table bronze.erp_px_cat_g1v2';
		BULK INSERT bronze.erp_px_cat_g1v2
		FROM 'C:\Users\AbelCWanda\Documents\Courses\Analytics Mentoring 2026\DW-PROJECT\P1_SQL Data Warehouse from Scratch\sqk_dataWarehouse_project\Data-Warehouse-Project-SalesHP\datasets\source_erp\PX_CAT_G1V2.csv'
		WITH(
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT'This table get '+CAST(DATEDIFF(second,@start_time,@end_time) AS NVARCHAR)+' seconds to Load';
	
		SET @batch_end_time = GETDATE();
		PRINT'------------------------------------------------------------';
		PRINT'THE BRONZE LAYER IS COMPLETLY LOADED';
		PRINT'			-Time duration = '+CAST(DATEDIFF(second,@batch_start_time,@batch_end_time) AS NVARCHAR)+' Seconds';
		PRINT'------------------------------------------------------------';

	END TRY
	BEGIN CATCH
		PRINT'________________________________________________________';
		PRINT 'AN ERROR OCCURED WHEN LOAD BRONZE LAYER';
		PRINT'ERROR MESSAGE: ' + ERROR_MESSAGE();
		PRINT'Number of ERROR MESSAGE: ' + CAST(ERROR_NUMBER() AS NVARCHAR);
		PRINT'STATUS OF ERROR MESSAGE: ' + CAST(ERROR_STATE()  AS NVARCHAR);
		PRINT'________________________________________________________';
	END CATCH
END