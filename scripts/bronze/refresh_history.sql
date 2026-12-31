create table bronze.refresh_history
(
	run_id bigint identity(1,1) primary key,
	refresh_start datetime2 not null,
	refresh_end datetime2 null,
	status nvarchar(50) not null
);