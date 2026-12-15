/*
===============================================================================
Stored Procedure: Load Silver Layer (Bronze -> Silver)
===============================================================================
Script Purpose:
    This stored procedure performs the ETL (Extract, Transform, Load) process to 
    populate the 'silver' schema tables from the 'bronze' schema.
	Actions Performed:
		- Truncates Silver tables.
		- Inserts transformed and cleansed data from Bronze into Silver tables.
		
Parameters:
    None. 
	  This stored procedure does not accept any parameters or return any values.

Usage Example:
    EXEC Silver.load_silver;
===============================================================================
*/ 
EXEC silver.load_silver;

CREATE OR ALTER PROCEDURE silver.load_silver AS
BEGIN
	DECLARE @start_time DATETIME, @end_time DATETIME, @batch_start_time DATETIME, @batch_end_time DATETIME;
	
	BEGIN TRY
		SET @batch_start_time = GETDATE();
		print'--------------------------------------------------------------';
		print'LOADING DATA INTO SILVER LAYER';
		print'--------------------------------------------------------------';

		print'>>>> CRM Source System';

		SET @start_time = GETDATE();
		print'>>> Truncting table: silver.crm_cust_info';
		truncate table silver.crm_cust_info;
		print'>>> loading table: silver.crm_cust_info';
		insert into silver.crm_cust_info(
			cst_id					,
			cst_key					,
			cst_firstname			,
			cst_lastname			,
			cst_marital_status		,
			cst_gender				,
			cst_create_date			
		)
		select 
			cst_id,
			cst_key,
			trim(cst_firstname)						as 'cst_firstname',
			trim(cst_lasnmae)						as 'cst_lastname',
			case
				when upper(trim(cst_material_status)) = 'S' then 'Single'
				when upper(trim(cst_material_status)) = 'M' then 'Married'
				else 'N/A'
			end as 'cst_marital_status',
			case
				when upper(trim(cst_gndr)) = 'F' then 'Female'
				when upper(trim(cst_gndr)) = 'M' then 'Male'
				else 'N/A'
			end as 'cst_gender',
			cst_create_date
		from(
			select 
				c.*,
				ROW_NUMBER() over (partition by c.cst_id order by c.cst_create_date desc)	as flag_last
			from bronze.crm_cust_info c
			where c.cst_id is not null
		) t where flag_last = 1;

		SET @end_time = GETDATE();
		PRINT'This table get '+CAST(DATEDIFF(second,@start_time,@end_time) AS NVARCHAR)+' seconds to Load';
		
		--2 
		SET @start_time = GETDATE();
		print'>>> Truncting table: silver.crm_prd_info';
		truncate table silver.crm_prd_info;
		print'>>> loading table: silver.crm_prd_info';
		INSERT INTO silver.crm_prd_info(
			prd_id					,
			cat_id                  ,
			prd_key					,
			prd_nm					,
			prd_cost				,
			prd_line				,
			prd_start_dt			,
			prd_end_dt				
		)
		select
			prd_id					,
			REPLACE(SUBSTRING(prd_key,1,5),'-','_')	as cat_id,		-- extract category id
			SUBSTRING(prd_key,7,LEN(prd_key))		as prd_key,		-- extrct product id 
			trim(prd_nm)							as prd_name,
			ISNULL(prd_cost,0)						as prd_cost,
			case upper(trim(prd_line))
				 when 'M' THEN 'Mountain'
				 when 'R' THEN 'Road'
				 when 'S' THEN 'Other Sales'
				 when 'T' THEN 'Touring'
				 else 'N/A'
			end as prd_line,
			cast(prd_start_dt as date)				as prd_start_dt,
			CAST(
				LEAD(prd_start_dt) over (partition by prd_key order by prd_start_dt) - 1 as date
				) as prd_end_dt	-- calculate end date as one day before the next start date	
		from bronze.crm_prd_info;

		SET @end_time = GETDATE();
		PRINT'This table get '+CAST(DATEDIFF(second,@start_time,@end_time) AS NVARCHAR)+' seconds to Load';
		
		--3
		SET @start_time = GETDATE();
		print'>>> Truncting table: silver.crm_sales_details';
		truncate table silver.crm_sales_details;
		print'>>> loading table: silver.crm_sales_details';
		insert into silver.crm_sales_details(
			sls_ord_num  ,
			sls_prd_key  ,
			sls_cust_id  ,
			sls_order_dt ,
			sls_ship_dt  ,
			sls_due_dt   ,
			sls_sales    ,
			sls_quantity ,
			sls_price    
		)
		select 
			sls_ord_num		,
			sls_prd_key		, 
			sls_cust_id		,
			CASE 
				WHEN sls_order_dt = 0 OR LEN(sls_order_dt) != 8 THEN NULL
				ELSE CAST(CAST(sls_order_dt AS VARCHAR) AS DATE)
			END AS sls_order_dt,
			CASE 
				WHEN sls_ship_dt = 0 OR LEN(sls_ship_dt) != 8 THEN NULL
				ELSE CAST(CAST(sls_ship_dt AS VARCHAR) AS DATE)
			END AS sls_ship_dt,
			CASE 
				WHEN sls_due_dt = 0 OR LEN(sls_due_dt) != 8 THEN NULL
				ELSE CAST(CAST(sls_due_dt AS VARCHAR) AS DATE)
			END AS sls_due_dt,
			case 
				when sls_sales != sls_quantity *  abs(sls_price) or sls_sales is null or  sls_sales <= 0
				then sls_quantity * abs(sls_price)
				else sls_sales
			end as sls_sales,
			case 
				when sls_quantity is null or  sls_quantity <= 0
				then sls_sales / nullif(sls_price, 0)
				else sls_quantity
			end as sls_quantity,
			case 
				when sls_price is null or  sls_price <= 0
				then sls_sales / nullif(sls_quantity, 0)
				else sls_price
			end as sls_price		
		from bronze.crm_sales_details;

		SET @end_time = GETDATE();
		PRINT'This table get '+CAST(DATEDIFF(second,@start_time,@end_time) AS NVARCHAR)+' seconds to Load';

		print'--------------------------------------------------------------';
		print'LOADING DATA INTO SILVER LAYER';
		print'>>>> ERP Source System';

		-- ERP
		--1 
		SET @start_time = GETDATE();
		print'>>> Truncting table: silver.erp_cust_az12';
		truncate table silver.erp_cust_az12;
		print'>>> loading table: silver.erp_cust_az12';
		INSERT INTO silver.erp_cust_az12(cid,bdate,gen)
		select 
			case
				when cid like 'NAS%' THEN SUBSTRING(cid,4,LEN(cid)) -- Remove NAS Prefix because of the related table is not like this
				else cid
			end as cid,
			case 
				when bdate < '1900-01-01' or bdate > GETDATE() then null -- remove invalid bdate according to the business 
				else bdate
			end as bdate,
			case 
				when upper(trim(gen)) in ('F','FEMALE') THEN 'Female' -- normalize gender 
				when upper(trim(gen)) in ('F','MALE')   THEN 'Male'
				else 'N/A' 
			end as gen 
		from bronze.erp_cust_az12;

		SET @end_time = GETDATE();
		PRINT'This table get '+CAST(DATEDIFF(second,@start_time,@end_time) AS NVARCHAR)+' seconds to Load';

		--2
		SET @start_time = GETDATE();
		print'>>> Truncting table: silver.erp_loc_a101';
		truncate table silver.erp_loc_a101;
		print'>>> loading table: silver.erp_loc_a101';
		insert into silver.erp_loc_a101(cid,cntry)
		select distinct 
			REPLACE(cid,'-','') as cid,
			case 
				when UPPER(TRIM(cntry)) = 'DE'				then 'Germany' -- data normalization and error handling
				when UPPER(TRIM(cntry)) IN ('US','USA')		then 'United States'
				when TRIM(cntry) = '' or cntry is null		then 'N/A'
				else TRIM(cntry)
			end as cntry 
		from bronze.erp_loc_a101;
		SET @end_time = GETDATE();
		PRINT'This table get '+CAST(DATEDIFF(second,@start_time,@end_time) AS NVARCHAR)+' seconds to Load';

		--3
		SET @start_time = GETDATE();
		print'>>> Truncting table: silver.erp_px_cat_g1v2';
		truncate table silver.erp_px_cat_g1v2;
		print'>>> loading table: silver.erp_px_cat_g1v2';
		insert into silver.erp_px_cat_g1v2(cat_id,cat,subcat,maintenance)
		select 
			trim(id)			as cat_id,
			trim(cat)			as cat,
			trim(subcat)		as subcat,
			trim(maintenance)	as maintenance
		from bronze.erp_px_cat_g1v2; 

		SET @end_time = GETDATE();
		PRINT'This table get '+CAST(DATEDIFF(second,@start_time,@end_time) AS NVARCHAR)+' seconds to Load';
		
		SET @batch_end_time = GETDATE();
		PRINT'------------------------------------------------------------';
		PRINT'THE SILVER LAYER IS COMPLETLY LOADED';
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
