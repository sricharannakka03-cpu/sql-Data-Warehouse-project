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

EXEC bronze.load_bronze

CREATE OR ALTER PROCEDURE bronze.load_bronze AS
BEGIN
	DECLARE @Start_time DATETIME,@End_time DATETIME,@Batch_start_time DATETIME,@Batch_end_time DATETIME;
	BEGIN TRY
		SET @Batch_start_time=GETDATE();
		PRINT '================================================';
		PRINT 'Loading Bronze Layer';
		PRINT '================================================';

		PRINT '----------------------------------------';
		PRINT 'Loading CRM Tables';
		PRINT '----------------------------------------';


		SET @Start_time=GETDATE();
		PRINT '>> Truncating Table: bronze.crm_cust_info';
		TRUNCATE TABLE bronze.crm_cust_info;
		PRINT '>> Inserting Data Into: bronze.crm_cust_info';
		BULK INSERT bronze.crm_cust_info
		FROM 'C:\Users\srich\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\cust_info.csv'
		WITH(
			FIRSTROW=2,
			FIELDTERMINATOR=',',
			TABLOCK
		);
		SET @End_time=GETDATE();
		PRINT '>>Load Duration: '+ CAST(DATEDIFF(SECOND,@Start_time,@End_time) AS NVARCHAR) + ':seconds';
		PRINT '-------------';


		SET @Start_time=GETDATE();
		PRINT '>> Truncating Table: bronze.crm_prd_info';
		TRUNCATE TABLE bronze.crm_prd_info;
		PRINT '>> Inserting Data Into: bronze.crm_prd_info';
		BULK INSERT bronze.crm_prd_info
		FROM 'C:\Users\srich\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\prd_info.csv'
		WITH(
			FIRSTROW=2,
			FIELDTERMINATOR=',',
			TABLOCK
		);
		SET @End_time=GETDATE();
		PRINT '>>Load Duration: '+ CAST(DATEDIFF(SECOND,@Start_time,@End_time) AS NVARCHAR) + ':seconds';
		PRINT '-------------';


		SET @Start_time=GETDATE();
		PRINT '>> Truncating Table: bronze.crm_sales_details';
		TRUNCATE TABLE bronze.crm_sales_details;
		PRINT '>> Inserting Data Into: bronze.crm_sales_details';
		BULK INSERT bronze.crm_sales_details
		FROM 'C:\Users\srich\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\sales_details.csv'
		WITH(
			FIRSTROW=2,
			FIELDTERMINATOR=',',
			TABLOCK
		);
		SET @End_time=GETDATE();
		PRINT '>>Load Duration: '+ CAST(DATEDIFF(SECOND,@Start_time,@End_time) AS NVARCHAR) + ':seconds';
		PRINT '-------------';


		PRINT '----------------------------------------';
		PRINT 'Loading ERP Tables';
		PRINT '----------------------------------------';


		SET @Start_time=GETDATE();
		PRINT '>> Truncating Table: bronze.erp_loc_a101';
		TRUNCATE TABLE bronze.erp_loc_a101;
		PRINT '>> Inserting Data Into: bronze.erp_loc_a101';
		BULK INSERT bronze.erp_loc_a101
		FROM 'C:\Users\srich\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\loc_a101.csv'
		WITH(
			FIRSTROW=2,
			FIELDTERMINATOR=',',
			TABLOCK
		);
		SET @End_time=GETDATE();
		PRINT '>>Load Duration: '+ CAST(DATEDIFF(SECOND,@Start_time,@End_time) AS NVARCHAR) + ':seconds';
		PRINT '-------------';


		SET @Start_time=GETDATE();
		PRINT '>> Truncating Table: bronze.erp_cust_az12';
		TRUNCATE TABLE bronze.erp_cust_az12;
		PRINT '>> Inserting Data Into: bronze.erp_cust_az12';
		BULK INSERT bronze.erp_cust_az12
		FROM 'C:\Users\srich\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\cust_az12.csv'
		WITH(
			FIRSTROW=2,
			FIELDTERMINATOR=',',
			TABLOCK
		);
		SET @End_time=GETDATE();
		PRINT '>>Load Duration: '+ CAST(DATEDIFF(SECOND,@Start_time,@End_time) AS NVARCHAR) + ':seconds';
		PRINT '-------------';


		SET @Start_time=GETDATE();
		PRINT '>> Truncating Table: bronze.erp_px_cat_glv2';
		TRUNCATE TABLE bronze.erp_px_cat_glv2;
		PRINT '>> Inserting Data Into: bronze.erp_px_cat_glv2';
		BULK INSERT bronze.erp_px_cat_glv2
		FROM 'C:\Users\srich\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\px_cat_g1v2.csv'
		WITH(
			FIRSTROW=2,
			FIELDTERMINATOR=',',
			TABLOCK
		);
		SET @End_time=GETDATE();
		PRINT '>>Load Duration: '+ CAST(DATEDIFF(SECOND,@Start_time,@End_time) AS NVARCHAR) + ':seconds';
		PRINT '-------------';


		SET @Batch_end_time=GETDATE();
		PRINT '============================================';
		PRINT 'Loading Bronze Layer is Completed';
		PRINT '>>Total Duration' + CAST(DATEDIFF(SECOND,@Batch_start_time,@Batch_end_time) AS NVARCHAR) + ':seconds';
		PRINT '============================================';

	END TRY
	BEGIN CATCH
		PRINT '===========================================================';
		PRINT 'Error Occured During Loading The Data';
		PRINT 'Error Message: '+ ERROR_MESSAGE();
		PRINT 'Error Number: '+ CAST(ERROR_NUMBER() AS NVARCHAR);
		PRINT 'Error Message: '+ CAST(ERROR_STATE() AS NVARCHAR);
		PRINT '===========================================================';
	END CATCH
END


