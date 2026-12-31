create or alter procedure bronze.load_customers
as
begin
	set xact_abort on
	begin try
		begin transaction

			truncate table bronze.customers_csv;
			bulk insert bronze.customers_csv
			from "C:\Users\nisha\Documents\My project\mancino-market-data-warehouse\data\source\customers.csv"
			with (
					 FORMAT = 'CSV',
					FIRSTROW = 2,
					FIELDTERMINATOR = ',',
					ROWTERMINATOR = '0x0a',
				TABLOCK);

			commit transaction;
	end try

	begin catch
		IF XACT_STATE() <> 0
			rollback transaction;
			throw;
	end catch;
end;

GO

create or alter procedure bronze.execute_load_customers
as
begin
	begin try
		exec bronze.load_customers
	end try
	begin catch
		IF XACT_STATE() <> 0
            ROLLBACK TRANSACTION;
		print '-------------------------------------------';
		print 'refreshing/loading bronze.customers_csv failed due to:';
		print error_message();
		print '-------------------------------------------';
		throw;
	end catch;
end;
				  