create or alter procedure bronze.load_transactions
as
begin
	set xact_abort on
	begin try
		begin transaction

			truncate table bronze.transactions_csv;
			bulk insert bronze.transactions_csv
			from "C:\Users\nisha\Documents\My project\mancino-market-data-warehouse\data\source\transactions.csv"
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

create or alter procedure bronze.execute_load_transactions
as
begin
	begin try
		exec bronze.load_transactions
	end try
	begin catch
		IF XACT_STATE() <> 0
            ROLLBACK TRANSACTION;
		print '-------------------------------------------';
		print 'refreshing/loading bronze.transactions_csv failed due to:';
		print error_message();
		print '-------------------------------------------';
		throw;
	end catch;
end;
	