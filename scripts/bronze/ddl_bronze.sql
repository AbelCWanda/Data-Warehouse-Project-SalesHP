/*
===============================================================================
DDL Script: Create Bronze Tables
===============================================================================
Script Purpose:
    This script creates tables in the 'bronze' schema, dropping existing tables 
    if they already exist.
	  Run this script to re-define the DDL structure of 'bronze' Tables
===============================================================================
*/
--CRM Source
IF OBJECT_ID'bronze.crm_cust_info', 'U' IS NOT NULL
	DROP TABLE bronze.crm_cust_info;
GO
create table bronze.crm_cust_info
	cst_id					INT,
	cst_key					NVARCHAR50,
	cst_firstname			NVARCHAR50,
	cst_lasnmae				NVARCHAR50,
	cst_material_status		NVARCHAR50,
	cst_gndr				NVARCHAR50,
	cst_create_date			DATE,
;
GO 

if OBJECT_ID'bronze.crm_prd_info','U' is not null
	drop table bronze.crm_prd_info;
go
create table bronze.crm_prd_info
	prd_id					INT,
	prd_key					nvarchar50,
	prd_nm					nvarchar50,
	prd_cost				int,
	prd_line				nvarchar50,
	prd_start_dt			datetime,
	prd_end_dt				datetime
;

IF OBJECT_ID'bronze.crm_sales_details', 'U' IS NOT NULL
    DROP TABLE bronze.crm_sales_details;
GO

CREATE TABLE bronze.crm_sales_details 
    sls_ord_num  NVARCHAR50,
    sls_prd_key  NVARCHAR50,
    sls_cust_id  INT,
    sls_order_dt INT,
    sls_ship_dt  INT,
    sls_due_dt   INT,
    sls_sales    INT,
    sls_quantity INT,
    sls_price    INT
;
GO

--CRM Source
IF OBJECT_ID'bronze.erp_loc_a101', 'U' IS NOT NULL
    DROP TABLE bronze.erp_loc_a101;
GO

CREATE TABLE bronze.erp_loc_a101 
    cid    NVARCHAR50,
    cntry  NVARCHAR50
;
GO

IF OBJECT_ID'bronze.erp_cust_az12', 'U' IS NOT NULL
    DROP TABLE bronze.erp_cust_az12;
GO

CREATE TABLE bronze.erp_cust_az12 
    cid    NVARCHAR50,
    bdate  DATE,
    gen    NVARCHAR50
;
GO

IF OBJECT_ID'bronze.erp_px_cat_g1v2', 'U' IS NOT NULL
    DROP TABLE bronze.erp_px_cat_g1v2;
GO

CREATE TABLE bronze.erp_px_cat_g1v2 
    id           NVARCHAR50,
    cat          NVARCHAR50,
    subcat       NVARCHAR50,
    maintenance  NVARCHAR50
;
GO

select * from crm_cust_inf;