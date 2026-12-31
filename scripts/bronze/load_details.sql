create table bronze.load_details
( 
	run_id bigint,
	load_id bigint identity(1,1) primary key,
	table_name nvarchar(225) not null,
	load_start datetime2 not null,
	load_end datetime2 null,
	loading_time bigint null,
	status nvarchar(25) not null,
	error_num int null,
	error_msg nvarchar(max) null,

	constraint fk_refresh_load
	foreign key (run_id) 
	references bronze.refresh_history(run_id)
); 
