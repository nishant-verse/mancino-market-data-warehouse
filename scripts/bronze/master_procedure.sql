create or alter procedure bronze.load_master
as
begin
		DECLARE @refresh_start datetime2=SYSDATETIME();
		DECLARE @refresh_end datetime2;
		DECLARE @run_id bigint;
		DECLARE @load_start DATETIME2=SYSDATETIME();
		DECLARE @load_end DATETIME2;
		DECLARE @status VARCHAR(25);
		DECLARE @error_msg NVARCHAR(MAX) = NULL;
		DECLARE @error_num INT = NULL;
		DECLARE @success_count int;
		DECLARE @failed_count int;
		DECLARE @overall_status nvarchar(25)='running';

		insert into bronze.refresh_history
		(refresh_start,status)
		values(@refresh_start,@overall_status)

		set @run_id=SCOPE_IDENTITY();








	
		begin try
			exec bronze.execute_load_stores;
			set @status='successful'
		end try

		begin catch
			set @status='failed'
			set @error_num=error_number()
			set @error_msg=error_message()
		end catch;
			set @load_end=SYSDATETIME()

		insert into bronze.load_details
		(run_id,table_name,load_start,load_end,loading_time,status,error_num,error_msg)
		values
		(@run_id,'stores_csv',@load_start,@load_end,DATEDIFF_BIG(millisecond,@load_start,@load_end),@status,@error_num,@error_msg);
	


	



	
		set @load_start =SYSDATETIME();
		set @error_msg= NULL;
		set @error_num = NULL;


		begin try
			exec bronze.execute_load_customers;
			set @status='successful'
		end try

		begin catch
			set @status='failed'
			set @error_num=error_number()
			set @error_msg=error_message()
		end catch;
			set @load_end=SYSDATETIME()

		insert into bronze.load_details
		(run_id,table_name,load_start,load_end,loading_time,status,error_num,error_msg)
		values
		(@run_id,'customers_csv',@load_start,@load_end,DATEDIFF_BIG(millisecond,@load_start,@load_end),@status,@error_num,@error_msg);
	


	


	
		set @load_start =SYSDATETIME();
		set @error_msg = NULL;
		set @error_num  = NULL;


		begin try
			exec bronze.execute_load_transactions;
			set @status='successful'
		end try

		begin catch
			set @status='failed'
			set @error_num=error_number()
			set @error_msg=error_message()
		end catch;
			set @load_end=SYSDATETIME()

		insert into bronze.load_details
		(run_id,table_name,load_start,load_end,loading_time,status,error_num,error_msg)
		values
		(@run_id,'transactions_csv',@load_start,@load_end,DATEDIFF_BIG(millisecond,@load_start,@load_end),@status,@error_num,@error_msg);
	





		set @load_start=SYSDATETIME();
		set @error_msg = NULL;
		set @error_num  = NULL;


		begin try
			exec bronze.execute_load_promotions;
			set @status='successful'
		end try

		begin catch
			set @status='failed'
			set @error_num=error_number()
			set @error_msg=error_message()
		end catch;
			set @load_end=SYSDATETIME()

		insert into bronze.load_details
		(run_id,table_name,load_start,load_end,loading_time,status,error_num,error_msg)
		values
		(@run_id,'promotions_csv',@load_start,@load_end,DATEDIFF_BIG(millisecond,@load_start,@load_end),@status,@error_num,@error_msg);

	







		set @load_start=SYSDATETIME();
		set @error_msg = NULL;
		set @error_num  = NULL;


		begin try
			exec bronze.execute_load_products;
			set @status='successful'
		end try

		begin catch
			set @status='failed'
			set @error_num=error_number()
			set @error_msg=error_message()
		end catch;
			set @load_end=SYSDATETIME()

		insert into bronze.load_details
		(run_id,table_name,load_start,load_end,loading_time,status,error_num,error_msg)
		values
		(@run_id,'products_csv',@load_start,@load_end,DATEDIFF_BIG(millisecond,@load_start,@load_end),@status,@error_num,@error_msg);

	




	
		set @load_start=SYSDATETIME();
		set @error_msg  = NULL;
		set @error_num = NULL;


		begin try
			exec bronze.execute_load_transaction_promotions;
			set @status='successful'
		end try

		begin catch
			set @status='failed'
			set @error_num=error_number()
			set @error_msg=error_message()
		end catch;
			set @load_end=SYSDATETIME()

		insert into bronze.load_details
		(run_id,table_name,load_start,load_end,loading_time,status,error_num,error_msg)
		values
		(@run_id,'transaction_promotions_csv',@load_start,@load_end,DATEDIFF_BIG(millisecond,@load_start,@load_end),@status,@error_num,@error_msg);
	


	
		set @load_start =SYSDATETIME();
		set @error_msg = NULL;
		set @error_num = NULL;
		

		begin try
			exec bronze.execute_load_transaction_line_items;
			set @status='successful'
		end try

		begin catch
			set @status='failed'
			set @error_num=error_number()
			set @error_msg=error_message()
		end catch;
			set @load_end=SYSDATETIME()

		insert into bronze.load_details
		(run_id,table_name,load_start,load_end,loading_time,status,error_num,error_msg)
		values
		(@run_id,'transaction_line_items_csv',@load_start,@load_end,DATEDIFF_BIG(millisecond,@load_start,@load_end),@status,@error_num,@error_msg);
	





	
		set @load_start =SYSDATETIME();
		set @error_msg  = NULL;
		set @error_num  = NULL;	


		begin try
			exec bronze.execute_load_promotion_stores;
			set @status='successful'
		end try

		begin catch
			set @status='failed'
			set @error_num=error_number()
			set @error_msg=error_message()
		end catch;
			set @load_end=SYSDATETIME()

		insert into bronze.load_details
		(run_id,table_name,load_start,load_end,loading_time,status,error_num,error_msg)
		values
		(@run_id,'promotion_stores_csv',@load_start,@load_end,DATEDIFF_BIG(millisecond,@load_start,@load_end),@status,@error_num,@error_msg);
	

	


	
		set @load_start =SYSDATETIME();
		set @error_msg  = NULL;
		set @error_num = NULL;


		begin try
			exec bronze.execute_load_promotion_items;
			set @status='successful'
		end try

		begin catch
			set @status='failed'
			set @error_num=error_number()
			set @error_msg=error_message()
		end catch;
			set @load_end=SYSDATETIME()

		insert into bronze.load_details
		(run_id,table_name,load_start,load_end,loading_time,status,error_num,error_msg)
		values
		(@run_id,'promotion_items_csv',@load_start,@load_end,DATEDIFF_BIG(millisecond,@load_start,@load_end),@status,@error_num,@error_msg);
	





	
		set @load_start =SYSDATETIME();
		set @error_msg  = NULL;
		set @error_num = NULL;


		begin try
			exec bronze.execute_load_promo_class_dataset_clean;
			set @status='successful'
		end try

		begin catch
			set @status='failed'
			set @error_num=error_number()
			set @error_msg=error_message()
		end catch;
			set @load_end=SYSDATETIME()

		insert into bronze.load_details
		(run_id,table_name,load_start,load_end,loading_time,status,error_num,error_msg)
		values
		(@run_id,'promo_class_dataset_clean_csv',@load_start,@load_end,DATEDIFF_BIG(millisecond,@load_start,@load_end),@status,@error_num,@error_msg);
	



	


	
		set @load_start =SYSDATETIME();
		set @error_msg  = NULL;
		set @error_num  = NULL;	


		begin try
			exec bronze.execute_load_product_store_inventory;
			set @status='successful'
		end try

		begin catch
			set @status='failed'
			set @error_num=error_number()
			set @error_msg=error_message()
		end catch;
			set @load_end=SYSDATETIME()

		insert into bronze.load_details
		(run_id,table_name,load_start,load_end,loading_time,status,error_num,error_msg)
		values
		(@run_id,'product_store_inventory_csv',@load_start,@load_end,DATEDIFF_BIG(millisecond,@load_start,@load_end),@status,@error_num,@error_msg);



	


	
		set @load_start =SYSDATETIME();
		set @error_msg = NULL;
		set @error_num = NULL;


		begin try
			exec bronze.execute_load_inventory_events;
			set @status='successful'
		end try

		begin catch
			set @status='failed'
			set @error_num=error_number()
			set @error_msg=error_message()
		end catch;
			

		insert into bronze.load_details
		(run_id,table_name,load_start,load_end,loading_time,status,error_num,error_msg)
		values
		(@run_id,'inventory_events_csv',@load_start,@load_end,DATEDIFF_BIG(millisecond,@load_start,@load_end),@status,@error_num,@error_msg);
		

		set @refresh_end=SYSDATETIME();

		set @success_count= (select sum(case when status='successful' then 1 else 0 end) from bronze.load_details where run_id=@run_id)
		set @failed_count=(select sum(case when status='failed' then 1 else 0 end) from bronze.load_details where run_id=@run_id)


		set @overall_status=(case when @success_count=12 then 'success'
								when @failed_count=12 then 'failed'
								else 'partial_success' end)

		set @load_end=SYSDATETIME()

		update bronze.refresh_history
		set refresh_end=@refresh_end,
		status=@overall_status
		where run_id=@run_id
									

end;



		












































