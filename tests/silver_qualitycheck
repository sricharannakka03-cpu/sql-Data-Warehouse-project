/*
===============================================================================
Quality Checks
===============================================================================
Script Purpose:
    This script performs various quality checks for data consistency, accuracy, 
    and standardization across the 'silver' layer. It includes checks for:
    - Null or duplicate primary keys.
    - Unwanted spaces in string fields.
    - Data standardization and consistency.
    - Invalid date ranges and orders.
    - Data consistency between related fields.

Usage Notes:
    - Run these checks after data loading Silver Layer.
    - Investigate and resolve any discrepancies found during the checks.
===============================================================================
*/

-- ====================================================================
-- Checking 'silver.crm_cust_info'
-- ====================================================================
-- Check for NULLs or Duplicates in Primary Key
-- Expectation: No Results

SELECT 
	cst_id,
	COUNT(*) [Count]
FROM bronze.crm_cust_info
GROUP BY cst_id
HAVING COUNT(*) > 1 OR cst_id IS NULL

SELECT
	*,
	ROW_NUMBER() OVER(PARTITION BY cst_id ORDER BY cst_create_date DESC) [Flag]
FROM bronze.crm_cust_info
WHERE cst_id IS NOT NULL 

SELECT cst_firstname
FROM  silver.crm_cust_info
WHERE cst_firstname!=trim(cst_firstname)

SELECT DISTINCT cst_material_status
FROM silver.crm_cust_info

SELECT DISTINCT cst_gndr
FROM silver.crm_cust_info


SELECT prd_id,
COUNT(*)
FROM silver.crm_prd_info
GROUP BY prd_id
HAVING COUNT(*) >1

SELECT prd_cost
FROM silver.crm_prd_info
WHERE prd_cost<0 OR prd_cost IS NULL

SELECT DISTINCT prd_line
FROM silver.crm_prd_info


SELECT sls_ord_num
FROM bronze.crm_sales_details
WHERE sls_ord_num!= trim(sls_ord_num)

SELECT *
FROM bronze.crm_sales_details
WHERE sls_prd_key NOT IN(SELECT prd_key FROM silver.crm_prd_info)


SELECT *
FROM bronze.crm_sales_details
WHERE sls_cust_id NOT IN(SELECT cst_id FROM silver.crm_cust_info)

SELECT sls_order_dt
FROM bronze.crm_sales_details
WHERE sls_order_dt<=0 OR len(sls_order_dt) !=8


SELECT sls_ship_dt
FROM bronze.crm_sales_details
WHERE sls_ship_dt<=0 OR len(sls_ship_dt) !=8


SELECT sls_due_dt
FROM bronze.crm_sales_details
WHERE sls_due_dt<=0 OR len(sls_due_dt) !=8

SELECT sls_price
FROM bronze.crm_sales_details
WHERE  sls_price<=0 OR sls_price IS NULL


SELECT RIGHT(TRIM(cid),5) [cust_id]
FROM bronze.erp_cust_az12
WHERE RIGHT(TRIM(cid),5) NOT IN (SELECT cst_id FROM silver.crm_cust_info)

SELECT DISTINCT gen
FROM bronze.erp_cust_az12

SELECT DISTINCT
	CASE WHEN UPPER(TRIM(gen))='M' THEN 'Male'
	     WHEN UPPER(TRIM(gen))='F' THEN 'FEMALE'
		 WHEN gen=' ' OR gen= NULL THEN 'n/a'
		 ELSE ISNULL(gen,'n/a')
    END
FROM bronze.erp_cust_az12
