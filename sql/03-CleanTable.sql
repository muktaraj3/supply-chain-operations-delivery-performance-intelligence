SELECT schema_name
FROM information_schema.schemata
WHERE schema_name = 'clean';

 ----- Create schema - 'CLEAN'
CREATE SCHEMA clean;

 ----- Verify the schema - 'CLEAN'
SELECT schema_name
FROM information_schema.schemata
WHERE schema_name = 'clean';

------- Create Table clean.supply_chain
CREATE TABLE clean.supply_chain AS 
SELECT 
	order_id::BIGINT AS order_id,
	TO_TIMESTAMP(order_date, 'MM/DD/YYYY HH24:MI')::TIMESTAMP AS order_date,
	TRIM(order_status) AS order_status,
	
	order_item_id::BIGINT AS order_item_id,
	order_item_quantity::INTEGER AS order_item_quantity,
	order_item_discount::NUMERIC AS order_item_discount,
	order_item_discount_rate::NUMERIC AS order_item_discount_rate,
	order_item_total::NUMERIC AS order_item_total,

	days_for_shipping_real::INTEGER AS days_for_shipping_real,
	days_for_shipment_scheduled::INTEGER AS days_for_shipmen_scheduled,
	TRIM(delivery_status)AS delivery_status,
	TRIM(shipping_mode) AS shipping_mode,
	TO_TIMESTAMP(shipping_date, 'MM/DD/YYYY HH24:MI')::TIMESTAMP AS shipping_date,

	customer_id::BIGINT AS customer_id,
	TRIM(customer_segment) AS customer_segment,
	TRIM(customer_country) AS customer_country,
	TRIM(customer_state) AS customer_state,

	TRIM(market) AS market,
	TRIM(order_city) AS order_city,
	TRIM(order_country) AS order_country,
	TRIM(order_region) AS order_region,
	TRIM(order_state) AS order_state,

	product_card_id::BIGINT AS product_card_id,
	product_category_id::INTEGER AS product_category_id,
	TRIM(category_name) AS category_name,
	TRIM(department_name) AS department_name,
	TRIM(product_name) AS product_name,

	sales::NUMERIC AS sales,
	order_item_profit_ratio::NUMERIC AS order_item_profit_ratio,
	order_profit_per_order::NUMERIC AS order_profit_per_order,

	latitude::NUMERIC AS latitude,
	longitude::NUMERIC AS longitude,

	TRIM(transaction_type) AS transaction_type,
	late_delivery_risk::INTEGER AS late_delivery_risk
FROM raw.supply_chain;

SELECT * FROM raw.supply_chain LIMIT 10;
SELECT * FROM clean.supply_chain LIMIT 10;

ALTER TABLE clean.supply_chain
RENAME COLUMN days_for_shipmen_scheduled TO days_for_shipment_scheduled;

-------- verify the record count
SELECT
	(SELECT COUNT(*) FROM raw.supply_chain) AS raw_records,
	(SELECT COUNT(*) FROM clean.supply_chain) AS clean_records;

---- Verify the column count
SELECT 
	COUNT(*) AS column_count
FROM information_schema.columns
WHERE table_schema = 'clean'
	AND table_name = 'supply_chain';

---- Verify the data type
SELECT 
	column_name,
	data_type
FROM information_schema.columns
WHERE table_schema ='clean'
	AND table_name = 'supply_chain'
ORDER BY ordinal_position;

----- Check for missing values in the cleaned table
SELECT
	COUNT(*)FILTER(WHERE order_id IS NULL)AS missing_order_id,
	COUNT(*)FILTER(WHERE order_date IS NULL)AS missing_order_date,
	COUNT(*)FILTER(WHERE order_status IS NULL OR TRIM(order_status)='' )AS missing_order_status,
	COUNT(*)FILTER(WHERE order_item_id IS NULL)AS missing_order_item_id,
	COUNT(*)FILTER(WHERE order_item_quantity IS NULL)AS missing_order_item_quantity,
	COUNT(*)FILTER(WHERE order_item_discount IS NULL)AS missing_order_item_discount,
	COUNT(*)FILTER(WHERE order_item_discount_rate IS NULL)AS missing_order_item_discount_rate,
	COUNT(*)FILTER(WHERE order_item_total IS NULL)AS missing_order_item_total,
	COUNT(*)FILTER(WHERE days_for_shipping_real IS NULL)AS missing_days_for_shipping_real,
	COUNT(*)FILTER(WHERE days_for_shipment_scheduled IS NULL)AS missing_days_for_shipment_scheduled,
	COUNT(*)FILTER(WHERE delivery_status IS NULL OR TRIM(delivery_status)='')AS missing_delivery_status,
	COUNT(*)FILTER(WHERE shipping_mode IS NULL OR TRIM(shipping_mode)='')AS missing_shipping_mode,
	COUNT(*)FILTER(WHERE shipping_date IS NULL)AS missing_shipping_date,
	COUNT(*)FILTER(WHERE customer_id IS NULL)AS missing_customer_id,
	COUNT(*)FILTER(WHERE customer_segment IS NULL OR TRIM(customer_segment)='')AS missing_customer_segment,
	COUNT(*)FILTER(WHERE customer_country IS NULL OR TRIM(customer_country)='')AS missing_customer_country,
	COUNT(*)FILTER(WHERE customer_state IS NULL OR TRIM(customer_state)='')AS missing_customer_state,
	COUNT(*)FILTER(WHERE market IS NULL OR TRIM(market)='')AS missing_market,
	COUNT(*)FILTER(WHERE order_city IS NULL OR TRIM(order_city)='')AS missing_order_city,
	COUNT(*)FILTER(WHERE order_country IS NULL OR TRIM(order_country)='')AS missing_order_country,
	COUNT(*)FILTER(WHERE order_region IS NULL OR TRIM(order_region)='')AS missing_order_region,
	COUNT(*)FILTER(WHERE order_state IS NULL OR TRIM(order_state)='')AS missing_order_state,
	COUNT(*)FILTER(WHERE product_card_id IS NULL)AS missing_product_card_id,
	COUNT(*)FILTER(WHERE product_category_id IS NULL)AS missing_product_category_id,
	COUNT(*)FILTER(WHERE category_name IS NULL OR TRIM(category_name)='')AS missing_category_name,
	COUNT(*)FILTER(WHERE department_name IS NULL OR TRIM(department_name)='')AS missing_department_name,
	COUNT(*)FILTER(WHERE product_name IS NULL OR TRIM(product_name)='')AS missing_product_name,
	COUNT(*)FILTER(WHERE sales IS NULL)AS missing_sales,
	COUNT(*)FILTER(WHERE order_item_profit_ratio IS NULL)AS missing_order_item_profit_ratio,
	COUNT(*)FILTER(WHERE order_profit_per_order IS NULL)AS missing_order_profit_per_order,
	COUNT(*)FILTER(WHERE latitude IS NULL)AS missing_latitude,
	COUNT(*)FILTER(WHERE longitude IS NULL)AS missing_longitude,
	COUNT(*)FILTER(WHERE transaction_type IS NULL OR TRIM(transaction_type)='')AS missing_transaction_type,
	COUNT(*)FILTER(WHERE late_delivery_risk IS NULL)AS missing_late_delivery_risk
FROM clean.supply_chain;

----- Check duplicate records
SELECT 
	COUNT(*) AS total_records,
	COUNT(DISTINCT order_item_id)AS unique_order_items,
	COUNT(*) - COUNT(DISTINCT order_item_id) AS duplicate_records
FROM clean.supply_chain;

---------------------------------------------

SELECT 
	COUNT(*)FILTER(WHERE order_item_quantity <= 0) AS invalid_quantity,
	COUNT(*)FILTER(WHERE order_item_discount <0) AS negative_discount,
	COUNT(*)FILTER(WHERE sales <=0) AS invalid_sales,
	COUNT(*)FILTER(WHERE order_item_discount_rate <0 OR order_item_discount_rate >0.25)AS invalid_discount_rate,
	COUNT(*)FILTER(WHERE order_item_total <=0) AS invalid_order_total,
	COUNT(*)FILTER(WHERE days_for_shipping_real <0) AS invalid_actual_shpping_days,
	COUNT(*)FILTER(WHERE days_for_shipment_scheduled <0) AS invalid_scheduled_shipment_days, 
	COUNT(*)FILTER(WHERE late_delivery_risk NOT IN(0,1)) AS invalid_late_delivery_risk 
FROM clean.supply_chain;

---------------------------------------------

-----Add a Primary Key to order_item_id
ALTER TABLE clean.supply_chain
ADD CONSTRAINT supply_chain_pkey
PRIMARY KEY(order_item_id);

---------------------------------------------

-----Verify the primary key was applied correctly
SELECT 
	constraint_name,
	constraint_type
FROM information_schema.table_constraints
WHERE table_schema = 'clean'
	AND table_name = 'supply_chain';