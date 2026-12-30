use mancino_market_dwh;
go

IF NOT EXISTS (
    SELECT 1
    FROM sys.schemas
    WHERE name = 'bronze'
)
BEGIN
    EXEC('CREATE SCHEMA bronze');
END;


if object_id('bronze.stores_csv','u') is null
begin
create table bronze.stores_csv
(
	store_id nvarchar(50),
	store_name nvarchar(100),
	neighborhood nvarchar(100),
	address nvarchar(200),
	city nvarchar(50),
	state nvarchar(50),
	zip nvarchar(50),
	latitude nvarchar(50),
	longitude nvarchar(50)
);end;

if object_id('bronze.customers_csv','u') is null
begin
create table bronze.customers_csv
(
	customer_id nvarchar(50),
	first_name nvarchar(50),
	last_name nvarchar(50),
	email nvarchar(50),
	phone nvarchar(25),
	address nvarchar(200),
	city nvarchar(50),
	state nvarchar(50),
	zip nvarchar(50),
	latitude nvarchar(50),
	longitude nvarchar(50),
	birth_date nvarchar(25),
	gender nvarchar(25),
	loyalty_tier nvarchar(50),
	signup_date nvarchar(25),
	marketing_opt_in nvarchar(10),
	home_store_id nvarchar(25)
);end;


if object_id('bronze.products_csv','u') is null
begin
create table bronze.products_csv
(
	product_id nvarchar(50),
	product_name nvarchar(200),
	brand nvarchar(100),
	category nvarchar(100),
	subcategory nvarchar(100),
	unit_size nvarchar(50),
	price nvarchar(50),
	unit_cost nvarchar(50)
);end;

if object_id('bronze.promotions_csv','u') is null
begin
create table bronze.promotions_csv
(
	bundle_qty nvarchar(25),
	buy_qty nvarchar(25),
	can_stack nvarchar(10),
	category nvarchar(100),
	end_date nvarchar(25),
	get_qty nvarchar(25),
	get_type nvarchar(25),
	mechanic nvarchar(50),
	name nvarchar(200),
	percent_off nvarchar(25),
	priority nvarchar(25),
	promotion_id nvarchar(50),
	scope_type nvarchar(50),
	start_date nvarchar(25)
);end;

if object_id('bronze.transactions_csv','u') is null
begin
create table bronze.transactions_csv
(
	transaction_id nvarchar(100),
	customer_id nvarchar(50),
	store_id nvarchar(50),
	txn_ts nvarchar(50),
	subtotal nvarchar(50),
	tax nvarchar(50),
	total nvarchar(50),
	num_items nvarchar(25),
	payment_type nvarchar(50),
	day_name nvarchar(25)
);end;

if object_id('bronze.inventory_events_csv','u') is null
begin
create table bronze.inventory_events_csv
(
	event_ts nvarchar(50),
	store_id nvarchar(50),
	product_id nvarchar(50),
	delta nvarchar(50),
	reason nvarchar(50)
);end;

if object_id('bronze.product_store_inventory_csv','u') is null
begin
create table bronze.product_store_inventory_csv
(
	product_id nvarchar(50),
	store_id nvarchar(50),
	on_hand_units nvarchar(50),
	reorder_point nvarchar(50),
	base_price_override_cents nvarchar(50),
	active nvarchar(25)
);end;

if object_id('bronze.promo_class_dataset_clean_csv','u') is null
begin
create table bronze.promo_class_dataset_clean_csv
(
	store_id nvarchar(50),
	category nvarchar(50),
	week_start nvarchar(25),
	week_of_year nvarchar(25),
	is_year_start nvarchar(25),
	is_year_end nvarchar(25),
	promo_type nvarchar(100),
	units nvarchar(25),
	revenue nvarchar(50),
	unique_baskets nvarchar(50),
	units_1w_pre nvarchar(50),
	units_4w_pre nvarchar(50),
	trend_4w_units nvarchar(50),
	revenue_1w_pre nvarchar(50),
	revenue_4w_pre nvarchar(50),
	avg_price_pre_4w nvarchar(50),
	promo_freq_8w nvarchar(50),
	realized_promo_freq_8w nvarchar(50),
	treated_planned nvarchar(50),
	treated_realized nvarchar(50)
);end;


if object_id('bronze.promotion_items_csv','u') is null
begin
create table bronze.promotion_items_csv
(
	promotion_id nvarchar(50),
	product_id nvarchar(50)
);end;

if object_id('bronze.promotion_stores_csv','u') is null
begin
create table bronze.promotion_stores_csv
(
	promotion_id nvarchar(50),
	store_id nvarchar(50)
);end;

if object_id('bronze.transaction_line_items_csv','u') is null
begin
create table bronze.transaction_line_items_csv
(
	transaction_id nvarchar(50),
	line_no nvarchar(25),
	product_id nvarchar(50),
	qty nvarchar(25),
	unit_price nvarchar(50),
	line_subtotal nvarchar(50),
	line_discount nvarchar(50),
	line_total nvarchar(50)
);end;

if object_id('bronze.transaction_promotions_csv','u') is null
begin
create table bronze.transaction_promotions_csv
(
	transaction_id nvarchar(50),
	line_no nvarchar(25),
	promotion_id nvarchar(50),
	mechanic nvarchar(50),
	savings nvarchar(50)
);end;
