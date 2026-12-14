--Investigating/understand the data

select * from bronze.crm_cust_info;
select * from bronze.crm_prd_info;
select * from bronze.crm_sales_details;
select * from bronze.erp_cust_az12;
select * from bronze.erp_loc_a101;
select * from bronze.erp_px_cat_g1v2;

-- Check for Null or Duplictes
select * from bronze.crm_cust_info ;
select 
	c.cst_id,
	count(*)
from bronze.crm_cust_info c
group by c.cst_id
having count(*) > 1 or c.cst_id is null;

-----
select * from bronze.crm_cust_info ;
select 
	c.prd_id,
	count(*)
from silver.crm_prd_info c
group by c.prd_id
having count(*) > 1 or c.prd_id is null; -- do not have duplicate

------
select
	prd_id					,
	prd_key					,
	REPLACE(SUBSTRING(prd_key,1,5),'-','_')	as cat_id,
	SUBSTRING(prd_key,7,LEN(prd_key))		as prd_key,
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
	CAST(LEAD(prd_start_dt) over (partition by prd_key order by prd_start_dt) - 1 as date) as prd_end_dt				
from bronze.crm_prd_info 
where SUBSTRING(prd_key,7,LEN(prd_key)) 
	  not in(
		select sls_prd_key from bronze.crm_sales_details
);

-- Check for unwanted Spaces
select 
	c.prd_nm
from silver.crm_prd_info c
where c.prd_nm != trim(c.prd_nm);

-- Data Stadardization and Consistency
select distinct c.prd_line
from silver.crm_prd_info c;
-- check for invalid date orders 
select p.*
from silver.crm_prd_info p
where p.prd_end_dt < p.prd_start_dt;

-- check negative values
select prd_cost
from bronze.crm_prd_info
where prd_cost < 0 or prd_cost is null;

select * from silver.crm_prd_info;

----- 

select 
	c.sls_ord_num,count(*)
from silver.crm_sales_details c
group by c.sls_ord_num
having count(*) > 1 or c.sls_ord_num is null;
-- unwanted space
select * 
from bronze.crm_sales_details
	where sls_ord_num != trim(sls_ord_num);
--check null and duplicates  
select * 
from bronze.crm_sales_details
	where sls_prd_key not in (
		select prd_key from silver.crm_prd_info
	);

select * 
from bronze.crm_sales_details
	where sls_cust_id not in (
		select sls_cust_id from silver.crm_cust_info
	);

-- Check for invalid dates 
select 
	nullif (sls_order_dt,0) sls_order_dt
from silver.crm_sales_details
	where sls_order_dt <= 0 
		  or len(sls_order_dt) != 8 
		  or sls_order_dt > 20500101 
		  or sls_order_dt < 19000101;

-- Check data consistency  between sales, quantity and price 
-- sls sales = quantity * price
-- values must not be null, 0 or negative
select distinct 
	sls_sales		as old_sls_sales,
    sls_quantity	as old_sls_quantity,
    sls_price		as old_sls_price,
	case 
		when sls_sales != abs(sls_quantity *  sls_price) or sls_sales is null or  sls_sales <= 0
		then abs(sls_quantity *  sls_price)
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

from silver.crm_sales_details
	where sls_sales != sls_quantity *  sls_price
		  or sls_sales <= 0  or sls_quantity <= 0 or sls_price <=0
		  or sls_sales is null   or sls_quantity is null or sls_price is null
		  
order by sls_sales		,
    sls_quantity	,
    sls_price;


---------
-- ERP 
-- identify date out of the range 
-- the cid or id should be the same with the table they are related to 
-- Data standardization and consistency
-- 1
SELECT * 
FROM silver.erp_cust_az12
WHERE bdate < '1900-01-01' or bdate > GETDATE();
SELECT distinct gen
FROM silver.erp_cust_az12;
SELECT *
FROM silver.erp_cust_az12;

select 
	case
		when cid like 'NAS%' THEN SUBSTRING(cid,4,LEN(cid))
		else cid
	end as cid,
	case 
		when bdate < '1900-01-01' or bdate > GETDATE() then null
		else bdate
	end as bdate,
	case 
		when upper(trim(gen)) in ('F','FEMALE') THEN 'Female'
		when upper(trim(gen)) in ('F','MALE')   THEN 'Male'
		else 'N/A' 
	end as gen 
from bronze.erp_cust_az12;
-- 2
select * from silver.erp_loc_a101;

select 
	REPLACE(cid,'-','') as cid,
	cntry
from bronze.erp_loc_a101
where cid not in (select cst_key from silver.crm_cust_info);

select distinct cntry from bronze.erp_loc_a101 order by cntry;

select distinct 
	REPLACE(cid,'-','') as cid,
	case 
		when UPPER(TRIM(cntry)) = 'DE'				then 'Germany'
		when UPPER(TRIM(cntry)) IN ('US','USA')		then 'United States'
		when TRIM(cntry) = '' or cntry is null		then 'N/A'
		else TRIM(cntry)
	end as cntry
from bronze.erp_loc_a101;
-- 3
select * from bronze.erp_px_cat_g1v2
where 
	id != trim(id) or cat != trim(cat) or subcat !=  trim(subcat) or maintenance != trim(maintenance) ; -- no result, it means everything is ok

select 
	trim(id)			as cat_id,
	trim(cat)			as cat,
	trim(subcat)		as subcat,
	trim(maintenance)	as maintenance
from bronze.erp_px_cat_g1v2; 

select *
from silver.erp_px_cat_g1v2; 


