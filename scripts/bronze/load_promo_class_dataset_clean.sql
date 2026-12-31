create or alter procedure bronze.load_promo_class_dataset_clean
as
begin
	set xact_abort on
	begin try
		begin transaction

			truncate table bronze.promo_class_dataset_clean_csv;
			bulk insert bronze.promo_class_dataset_clean_csv
			from "C:\Users\nisha\Documents\My project\mancino-market-data-warehouse\data\source\promo_class_dataset_clean.csv"
			with (
					 FORMAT = 'CSV',
					FIRSTROW = 2,
					FIELDTERMINATOR = ',',
					ROWTERMINATOR = '0x0a',
				TABLOCK);

			commit transaction;
	end try

	begin catch
		if @@trancount>0
			rollback transaction;
			throw;
	end catch;
end;

GO

create or alter procedure bronze.execute_load_promo_class_dataset_clean
as
begin
	begin try
		exec bronze.load_promo_class_dataset_clean
	end try
	begin catch
		IF XACT_STATE() <> 0
            ROLLBACK TRANSACTION;
		print '-------------------------------------------';
		print 'refreshing/loading bronze.promo_class_dataset_clean_csv failed due to:';
		print error_message();
		print '-------------------------------------------';
		throw;
	end catch;
end;
	