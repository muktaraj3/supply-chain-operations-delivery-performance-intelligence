---- Check for missing values
SELECT 
	COUNT(*) AS total_records,
	COUNT(customer_id) AS customer_ids,
	COUNT(order_id) AS order_ids,
	COUNT(order_item_id) AS order_item_ids
FROM raw.supply_chain;

--- Check Duplicate Order Item IDs
SELECT 
	COUNT(*) AS total_records,
	COUNT(DISTINCT order_item_id) AS unique_order_items,
	COUNT(*) - COUNT(DISTINCT order_item_id) AS duplicate_records
FROM raw.supply_chain;

---- Check duplicate Orders vs. Order Itemms
SELECT 
	COUNT(DISTINCT order_id) AS unique_orders,
	COUNT(DISTINCT customer_id) AS unique_customers,
	COUNT(DISTINCT product_card_id) AS unique_products
FROM raw.supply_chain;

---- Check date coverage
SELECT 
	MIN(order_date) AS earliest_order_date,
	MAX(order_date) AS latest_order_date,
	MIN(shipping_date) AS earliest_shipping_date,
	MAX(shipping_date) AS latest_shipping_date
FROM raw.supply_chain;

---- Check missing values across all columns
SELECT 
	COUNT(*) FILTER (WHERE transaction_type IS NULL OR TRIM(transaction_type)= '') AS missing_transaction_type,
	COUNT(*) FILTER (WHERE delivery_status IS NULL OR TRIM(delivery_status)= '') AS missing_delivery_status,
	COUNT(*) FILTER (WHERE order_date IS NULL OR TRIM(order_date)= '') AS missing_order_date,
	COUNT(*) FILTER (WHERE shipping_date IS NULL OR TRIM(shipping_date)= '') AS missing_shipping_date,
	COUNT(*) FILTER (WHERE sales IS NULL OR TRIM(sales)= '') AS missing_sales,
	COUNT(*) FILTER (WHERE order_item_quantity IS NULL OR TRIM(order_item_quantity)= '') AS missing_quantity
FROM raw.supply_chain;

----Check missing values in financial fields
SELECT 
	COUNT(*) FILTER (WHERE benefit_per_order IS NULL OR TRIM(benefit_per_order)= '')
	AS missing_benefit,
	COUNT(*) FILTER (WHERE sales_per_customer IS NULL OR TRIM(sales_per_customer)= '') 
	AS missing_sales_per_customer,
	COUNT(*) FILTER (WHERE order_item_discount IS NULL OR TRIM(order_item_discount)= '') 
	AS missing_discount,
	COUNT(*) FILTER (WHERE order_item_product_price IS NULL OR TRIM(order_item_product_price)= '') 
	AS missing_product_price,
	COUNT(*) FILTER (WHERE order_profit_per_order IS NULL OR TRIM(order_profit_per_order)= '')
	AS missing_order_profit,
	COUNT(*) FILTER (WHERE product_price IS NULL OR TRIM(product_price)= '')
	AS missing_product_catalog_price
FROM raw.supply_chain;

----Check Delivery and Shipping fields
SELECT 
	COUNT(*) FILTER (WHERE days_for_shipping_real IS NULL OR TRIM(days_for_shipping_real)= '')
	AS missing_actual_shipping_days,
	COUNT(*) FILTER (WHERE days_for_shipment_scheduled IS NULL OR TRIM(days_for_shipment_scheduled)= '') 
	AS missing_scheduled_shipping_days,
	COUNT(*) FILTER (WHERE late_delivery_risk IS NULL OR TRIM(late_delivery_risk)= '') 
	AS missing_late_delivery_risk,
	COUNT(*) FILTER (WHERE shipping_mode IS NULL OR TRIM(shipping_mode)= '') 
	AS missing_shipping_mode,
	COUNT(*) FILTER (WHERE order_status IS NULL OR TRIM(order_status)= '')
	AS missing_order_status,
	COUNT(*) FILTER (WHERE order_item_profit_ratio IS NULL OR TRIM(order_item_profit_ratio)= '')
	AS missing_profit_ratio
FROM raw.supply_chain;

----Check Geographical & Product information
SELECT 
	COUNT(*) FILTER (WHERE category_name IS NULL OR TRIM(category_name)= '')
	AS missing_catgeory_name,
	COUNT(*) FILTER (WHERE customer_country IS NULL OR TRIM(customer_country)= '') 
	AS missing_customer_country,
	COUNT(*) FILTER (WHERE order_country IS NULL OR TRIM(order_country)= '') 
	AS missing_order_country,
	COUNT(*) FILTER (WHERE market IS NULL OR TRIM(market)= '') 
	AS missing_market,
	COUNT(*) FILTER (WHERE order_region IS NULL OR TRIM(order_region)= '')
	AS missing_order_region,
	COUNT(*) FILTER (WHERE product_name IS NULL OR TRIM(product_name)= '')
	AS missing_product_name,
	COUNT(*) FILTER (WHERE department_name IS NULL OR TRIM(department_name)= '')
	AS missing_department_name
FROM raw.supply_chain;

----Check remaining Customer & Product information
SELECT 
	COUNT(*) FILTER (WHERE category_id IS NULL OR TRIM(category_id)= '')
	AS missing_catgeory_id,
	COUNT(*) FILTER (WHERE customer_segment IS NULL OR TRIM(customer_segment)= '') 
	AS missing_customer_segment,
	COUNT(*) FILTER (WHERE department_id IS NULL OR TRIM(department_id)= '') 
	AS missing_department_id,
	COUNT(*) FILTER (WHERE product_card_id IS NULL OR TRIM(product_card_id)= '') 
	AS missing_product_card_id,
	COUNT(*) FILTER (WHERE product_category_id IS NULL OR TRIM(product_category_id)= '')
	AS missing_product_category_id,
	COUNT(*) FILTER (WHERE order_customer_id IS NULL OR TRIM(order_customer_id)= '')
	AS missing_order_customer_id,
	COUNT(*) FILTER (WHERE order_item_cardprod_id IS NULL OR TRIM(order_item_cardprod_id)= '')
	AS missing_order_item_cardprod_id
FROM raw.supply_chain;

----Check Customer & Location fields
SELECT 
	COUNT(*) FILTER (WHERE customer_city IS NULL OR TRIM(customer_city)= '')
	AS missing_customer_city,
	COUNT(*) FILTER (WHERE customer_country IS NULL OR TRIM(customer_country)= '') 
	AS missing_customer_country,
	COUNT(*) FILTER (WHERE customer_state IS NULL OR TRIM(customer_state)= '') 
	AS missing_customer_state,
	COUNT(*) FILTER (WHERE customer_zipcode IS NULL OR TRIM(customer_zipcode)= '') 
	AS missing_customer_zipcode,
	COUNT(*) FILTER (WHERE order_city IS NULL OR TRIM(order_city)= '')
	AS missing_order_city,
	COUNT(*) FILTER (WHERE order_country IS NULL OR TRIM(order_country)= '')
	AS missing_order_country,
	COUNT(*) FILTER (WHERE order_state IS NULL OR TRIM(order_state)= '')
	AS missing_order_state
FROM raw.supply_chain;

----- Check
SELECT 
	customer_id,
	customer_city,
	customer_state,
	customer_country,
	customer_zipcode
FROM raw.supply_chain
WHERE customer_zipcode IS NULL
	OR TRIM(customer_zipcode) ='';

---Check the location pattern
SELECT 
	customer_city,
	customer_state,
	customer_country,
	customer_zipcode
FROM raw.supply_chain
WHERE customer_country = 'EE. UU.'
	AND customer_zipcode IS NOT NULL
	AND TRIM(customer_zipcode) <> ''
LIMIT 10;

---Check how many records have this pattern
SELECT 
	COUNT(*) AS suspicious_location_records
FROM raw.supply_chain
WHERE customer_city IN('CA', 'NY', 'FL', 'TX', 'IL')
	AND customer_state ~ '^[0-9]{4,5}$';

--- Checking the remaining customer location fields
SELECT 
	COUNT(*) FILTER (WHERE customer_street IS NULL OR TRIM(customer_street)='') AS missing_customer_street,
	COUNT(*) FILTER (WHERE latitude IS NULL OR TRIM(latitude)='') AS missing_latitude,
	COUNT(*) FILTER (WHERE longitude IS NULL OR TRIM(longitude)='') AS missing_longitude
FROM raw.supply_chain;

--- Checking the remaining product and other fields
SELECT 
	COUNT(*) FILTER (WHERE order_status IS NULL OR TRIM(order_status)='') AS missing_order_status,
	COUNT(*) FILTER (WHERE order_region IS NULL OR TRIM(order_region)='') AS missing_order_region,
	COUNT(*) FILTER (WHERE order_zipcode IS NULL OR TRIM(order_zipcode)='') AS missing_order_zipcode,
	COUNT(*) FILTER (WHERE product_name IS NULL OR TRIM(product_name)='') AS missing_product_name,
	COUNT(*) FILTER (WHERE product_price IS NULL OR TRIM(product_price)='') AS missing_product_price,
	COUNT(*) FILTER (WHERE product_status IS NULL OR TRIM(product_status)='') AS missing_product_status
FROM raw.supply_chain;

---- Check which countries have missing order zipcodes
SELECT 
	order_country,
	COUNT(*) AS total_records,
	COUNT(*) FILTER(WHERE order_zipcode IS NULL OR TRIM(order_zipcode) ='') AS missing_zipcodes
FROM raw.supply_chain
GROUP BY order_country
ORDER BY missing_zipcodes DESC;

---- Check remaining product description fields
SELECT 
	COUNT(*) FILTER(WHERE product_description IS NULL OR TRIM(product_description)='') 
	AS missing_product_description,
	COUNT(*) FILTER(WHERE product_image IS NULL OR TRIM(product_image)='') 
	AS missing_product_image
FROM raw.supply_chain;

--- Checking the remaining customer and product identifiers
SELECT 
	COUNT(*) FILTER (WHERE customer_email IS NULL OR TRIM(customer_email)='') AS missing_customer_email,
	COUNT(*) FILTER (WHERE customer_fname IS NULL OR TRIM(customer_fname)='') AS missing_customer_fname,
	COUNT(*) FILTER (WHERE customer_lname IS NULL OR TRIM(customer_lname)='') AS missing_customer_lname,
	COUNT(*) FILTER (WHERE customer_password IS NULL OR TRIM(customer_password)='') AS missing_customer_password,
	COUNT(*) FILTER (WHERE order_zipcode IS NULL OR TRIM(order_zipcode)='') AS missing_order_zipcode
FROM raw.supply_chain;

--- Remaining
SELECT 
	COUNT(*) FILTER (WHERE transaction_type IS NULL OR TRIM(transaction_type)='') AS missing_transaction_type,
	COUNT(*) FILTER (WHERE customer_id IS NULL OR TRIM(customer_id)='') AS missing_customer_id,
	COUNT(*) FILTER (WHERE order_id IS NULL OR TRIM(order_id)='') AS missing_order_id,
	COUNT(*) FILTER (WHERE order_item_id IS NULL OR TRIM(order_item_id)='') AS missing_order_item_id,
	COUNT(*) FILTER (WHERE product_card_id IS NULL OR TRIM(product_card_id)='') AS missing_product_card_id,
	COUNT(*) FILTER (WHERE shipping_mode IS NULL OR TRIM(shipping_mode)='') AS missing_shipping_mode
FROM raw.supply_chain;

---- Check Transaction Types
SELECT 
	transaction_type,
	COUNT(*) AS record_count
FROM raw.supply_chain
GROUP BY transaction_type
ORDER BY record_count DESC;

---- Check Delivery Statues
SELECT 
	delivery_status,
	COUNT(*) AS record_count
FROM raw.supply_chain
GROUP BY delivery_status
ORDER BY record_count DESC;

---- Check Late Delivery Risk field
SELECT 
	late_delivery_risk,
	COUNT(*) AS record_count
FROM raw.supply_chain
GROUP BY late_delivery_risk
ORDER BY late_delivery_risk;

---Check consistency between the two fields
SELECT 
	delivery_status, 
	late_delivery_risk,
	COUNT(*) AS record_count
FROM raw.supply_chain
GROUP BY delivery_status, late_delivery_risk
ORDER BY delivery_status, late_delivery_risk;

---- Check order status categories
SELECT 
	order_status,
	COUNT(*) AS record_count
FROM raw.supply_chain
GROUP BY order_status
ORDER BY record_count DESC;

---- Check shipping modes
SELECT 
	shipping_mode,
	COUNT(*) AS record_count
FROM raw.supply_chain
GROUP BY shipping_mode
ORDER BY record_count DESC;

---- Check market categories
SELECT 
	market,
	COUNT(*) AS record_count
FROM raw.supply_chain
GROUP BY market
ORDER BY record_count DESC;

---- Check order regions
SELECT 
	order_region,
	COUNT(*) AS record_count
FROM raw.supply_chain
GROUP BY order_region
ORDER BY record_count DESC;

---- Check department categories
SELECT 
	department_name,
	COUNT(*) AS record_count
FROM raw.supply_chain
GROUP BY department_name
ORDER BY record_count DESC;

---- Check product categories
SELECT 
	category_name,
	COUNT(*) AS record_count
FROM raw.supply_chain
GROUP BY category_name
ORDER BY record_count DESC;

---- Check product status
SELECT 
	product_status,
	COUNT(*) AS record_count
FROM raw.supply_chain
GROUP BY product_status
ORDER BY product_status;

---- Check customer segment
SELECT 
	customer_segment,
	COUNT(*) AS record_count
FROM raw.supply_chain
GROUP BY customer_segment
ORDER BY record_count DESC;

---- Check order and customer country consistency
SELECT 
	customer_country,
	order_country,
	COUNT(*) AS record_count
FROM raw.supply_chain
GROUP BY customer_country,order_country
ORDER BY record_count DESC
LIMIT 10;

--- Check whether two customer IDs match
SELECT 
	COUNT(*) AS total_records,
	COUNT(*) FILTER(WHERE customer_id = order_customer_id) AS matching_customer_ids,
	COUNT(*) FILTER(WHERE customer_id <> order_customer_id) AS mismatching_customer_ids
FROM raw.supply_chain;

--- Check product identifier consistency
SELECT 
	COUNT(*) AS total_records,
	COUNT(*) FILTER(WHERE product_card_id = order_item_cardprod_id) AS matching_product_ids,
	COUNT(*) FILTER(WHERE product_card_id <> order_item_cardprod_id) AS mismatching_product_ids
FROM raw.supply_chain;

--- Check category identifier consistency
SELECT 
	COUNT(*) AS total_records,
	COUNT(*) FILTER(WHERE category_id = product_category_id) AS matching_category_ids,
	COUNT(*) FILTER(WHERE category_id <> product_category_id) AS mismatching_category_ids
FROM raw.supply_chain;

--- Check the order-item quantity
SELECT 
	MIN(order_item_quantity) AS minimum_quantity,
	MAX(order_item_quantity) AS maximum_quantity,
	AVG(order_item_quantity::NUMERIC) AS average_quantity,
	COUNT(*) FILTER (WHERE order_item_quantity ::NUMERIC <= 0 )AS non_positive_quantity
FROM raw.supply_chain;

--- Check sales value
SELECT 
	MIN(sales::NUMERIC) AS minimum_sales,
	MAX(sales::NUMERIC) AS maximum_sales,
	ROUND(AVG(sales::NUMERIC),2) AS average_sales,
	COUNT(*) FILTER (WHERE sales ::NUMERIC <= 0 )AS non_positive_sales
FROM raw.supply_chain;

--- Check sales per customer
SELECT 
	MIN(sales_per_customer::NUMERIC) AS minimum_sales_per_customer,
	MAX(sales_per_customer::NUMERIC) AS maximum_sales_per_customer,
	ROUND(AVG(sales_per_customer::NUMERIC),2) AS average_sales_per_customer,
	COUNT(*) FILTER (WHERE sales_per_customer ::NUMERIC <= 0 )AS non_positive_values
FROM raw.supply_chain;

--- Check order item total
SELECT 
	MIN(order_item_total::NUMERIC) AS minimum_order_item_total,
	MAX(order_item_total::NUMERIC) AS maximum_order_item_total,
	ROUND(AVG(order_item_total::NUMERIC),2) AS average_order_item_total,
	COUNT(*) FILTER (WHERE order_item_total ::NUMERIC <= 0 )AS non_positive_values
FROM raw.supply_chain;

--- Check product price
SELECT 
	MIN(product_price::NUMERIC) AS minimum_product_price,
	MAX(product_price::NUMERIC) AS maximum_product_price,
	ROUND(AVG(product_price::NUMERIC),2) AS average_product_price,
	COUNT(*) FILTER (WHERE product_price ::NUMERIC <= 0 )AS non_positive_values
FROM raw.supply_chain;

--- Check order item product price
SELECT 
	MIN(order_item_product_price::NUMERIC) AS minimum_price,
	MAX(order_item_product_price::NUMERIC) AS maximum_price,
	ROUND(AVG(order_item_product_price::NUMERIC),2) AS average_price,
	COUNT(*) FILTER (WHERE order_item_product_price ::NUMERIC <= 0 )AS non_positive_values
FROM raw.supply_chain;

--- Verify whether product price and order item product price are identical
SELECT 
	COUNT(*) AS total_records,
	COUNT(*) FILTER (WHERE product_price::NUMERIC = order_item_product_price::NUMERIC)AS matching_records,
	COUNT(*) FILTER (WHERE product_price::NUMERIC <> order_item_product_price::NUMERIC)AS mismatching_records
FROM raw.supply_chain;

--- Check order item discount
SELECT 
	MIN(order_item_discount::NUMERIC) AS minimum_discount,
	MAX(order_item_discount::NUMERIC) AS maximum_discount,
	ROUND(AVG(order_item_discount::NUMERIC),2) AS average_discount,
	COUNT(*) FILTER(WHERE order_item_discount::NUMERIC < 0) AS negative_value
FROM raw.supply_chain;

--- Check order item discount rate
SELECT 
	MIN(order_item_discount_rate::NUMERIC) AS minimum_discount_rate,
	MAX(order_item_discount_rate::NUMERIC) AS maximum_discount_rate,
	ROUND(AVG(order_item_discount_rate::NUMERIC),2) AS average_discount_rate,
	COUNT(*) FILTER(
	WHERE order_item_discount_rate::NUMERIC < 0
	OR order_item_discount_rate::NUMERIC > 1)
	AS out_of_range_values
FROM raw.supply_chain;

--- Check order item profit ratio
SELECT 
	MIN(order_item_profit_ratio::NUMERIC) AS minimum_profit_ratio,
	MAX(order_item_profit_ratio::NUMERIC) AS maximum_profit_ratio,
	ROUND(AVG(order_item_profit_ratio::NUMERIC),2) AS average_profit_ratio,
	COUNT(*) FILTER(WHERE order_item_profit_ratio::NUMERIC IS NULL)AS null_values
FROM raw.supply_chain;

--- Check benefit per order
SELECT 
	MIN(benefit_per_order::NUMERIC) AS minimum_benefit,
	MAX(benefit_per_order::NUMERIC) AS maximum_benefit,
	ROUND(AVG(benefit_per_order::NUMERIC),2) AS average_benefit,
	COUNT(*) FILTER(WHERE benefit_per_order::NUMERIC < 0 )AS negative_values
FROM raw.supply_chain;

---- Count Negative, Zero and Positive Benefits
SELECT 
	CASE 
		WHEN benefit_per_order::NUMERIC < 0 THEN 'Negative'
		WHEN benefit_per_order::NUMERIC = 0 THEN 'Zero'
		ELSE 'Positive'
	END AS benefit_category,
	COUNT(*)AS record_count,
	ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(),2) AS percentage
FROM raw.supply_chain
GROUP BY benefit_category
ORDER BY benefit_category;

--- Investigate unusually large negative values
SELECT 
	order_item_id,
	benefit_per_order,
	sales,
	order_item_discount,
	order_profit_per_order,
	order_item_profit_ratio
FROM raw.supply_chain
ORDER BY benefit_per_order:: NUMERIC ASC
LIMIT 10;

--- Check whether benefit_per_order and order_profit_per_order are same
SELECT
	COUNT(*) AS total_records,
	COUNT(*)FILTER(WHERE benefit_per_order = order_profit_per_order) AS matching_records,
	COUNT(*)FILTER(WHERE benefit_per_order <> order_profit_per_order) AS mismatching_records
FROM raw.supply_chain;

--- Check order_profit_per_order
SELECT 
	MIN(order_profit_per_order::NUMERIC) AS minimum_profit,
	MAX(order_profit_per_order::NUMERIC) AS maximum_profit,
	ROUND(AVG(order_profit_per_order::NUMERIC),2) AS average_profit,
	COUNT(*) FILTER(WHERE order_profit_per_order::NUMERIC <0 ) AS negative_values,
	COUNT(*) FILTER(WHERE order_profit_per_order::NUMERIC =0 ) AS zero_values
FROM raw.supply_chain;

--- Check days_for_shipping_real
SELECT 
	MIN(days_for_shipping_real::NUMERIC) AS minimum_shipping_days,
	MAX(days_for_shipping_real::NUMERIC) AS maximum_shipping_days,
	ROUND(AVG(days_for_shipping_real::NUMERIC),2) AS average_shipping_days,
	COUNT(*) FILTER(WHERE days_for_shipping_real::NUMERIC <0 ) AS negative_values,
	COUNT(*) FILTER(WHERE days_for_shipping_real::NUMERIC =0 ) AS zero_values
FROM raw.supply_chain;

--- Check days_for_shipment_scheduled
SELECT 
	MIN(days_for_shipment_scheduled::NUMERIC) AS minimum_scheduled_days,
	MAX(days_for_shipment_scheduled::NUMERIC) AS maximum_scheduled_days,
	ROUND(AVG(days_for_shipment_scheduled::NUMERIC),2) AS average_scheduled_days,
	COUNT(*) FILTER(WHERE days_for_shipment_scheduled::NUMERIC <0 ) AS negative_values,
	COUNT(*) FILTER(WHERE days_for_shipment_scheduled::NUMERIC =0 ) AS zero_values
FROM raw.supply_chain;

--- Check whether zero-day schedules match same day shipping
SELECT
	shipping_mode,
	days_for_shipment_scheduled,
	COUNT(*) AS record_count
FROM raw.supply_chain
GROUP BY shipping_mode, days_for_shipment_scheduled
ORDER BY shipping_mode, days_for_shipment_scheduled;

---- Verify sales_per_customer and order_item_total
SELECT 
	COUNT(*) AS total_records,
	COUNT(*)FILTER(WHERE sales_per_customer::NUMERIC = order_item_total::NUMERIC)AS matching_records,
	COUNT(*)FILTER(WHERE sales_per_customer::NUMERIC <> order_item_total::NUMERIC)AS mismatching_records
FROM raw.supply_chain;

--- Validate order dates
SELECT 
	COUNT(*) AS total_records,
	COUNT(*)FILTER(WHERE TO_TIMESTAMP(order_date , 'MM/DD/YYYY HH24:MI')IS NULL) AS invalid_dates
FROM raw.supply_chain;

--- Validate shipping dates
SELECT 
	COUNT(*) AS total_records,
	COUNT(*)FILTER(WHERE TO_TIMESTAMP(shipping_date , 'MM/DD/YYYY HH24:MI')IS NULL) AS invalid_dates
FROM raw.supply_chain;

---- Check whether any shippment date occurs before its order date
SELECT 
	COUNT(*) AS total_record,
	COUNT(*)FILTER(WHERE  WHERE CEIL(
            EXTRACT(EPOCH FROM (
                TO_TIMESTAMP(shipping_date, 'MM/DD/YYYY HH24:MI')
                - TO_TIMESTAMP(order_date, 'MM/DD/YYYY HH24:MI')
            )) / 86400.0)) AS shipping_before_order,
	COUNT(*)FILTER(WHERE TO_TIMESTAMP(shipping_date, 'MM/DD/YYYY HH24:MI')
				= TO_TIMESTAMP(order_date, 'MM/DD/YYYY HH24:MI')) AS same_timestamp
FROM raw.supply_chain;

---- Compare actual shipping duration with recorded shipping dates
SELECT 
	COUNT(*) AS total_records,
	COUNT(*) FILTER(
	WHERE CEIL(
	EXTRACT(
			EPOCH FROM(
						TO_TIMESTAMP(shipping_date, 'MM/DD/YYYY HH24:MI')
                	    - TO_TIMESTAMP(order_date, 'MM/DD/YYYY HH24:MI')
            )) / 86400.0
			)= days_for_shipping_real::NUMERIC
			) AS matching_reocrds,
	COUNT(*) FILTER(
	WHERE CEIL(
	EXTRACT(
			EPOCH FROM(
						TO_TIMESTAMP(shipping_date, 'MM/DD/YYYY HH24:MI')
                	    - TO_TIMESTAMP(order_date, 'MM/DD/YYYY HH24:MI')
            )) / 86400.0
			)<> days_for_shipping_real::NUMERIC
			) AS mismatching_reocrds
FROM raw.supply_chain;		

----- Inspecting the mismatching records
SELECT 
	order_item_id,
	order_date,
	shipping_date,
	days_for_shipping_real,
	EXTRACT(EPOCH FROM(
		TO_TIMESTAMP(shipping_date, 'MM/DD/YYYY HH24:MI')
		- TO_TIMESTAMP(order_date, 'MM/DD/YYYY HH24:MI')
	)) /3600.0 AS elapsed_hours
FROM raw.supply_chain
WHERE CEIL(
	EXTRACT(EPOCH FROM(
		TO_TIMESTAMP(shipping_date, 'MM/DD/YYYY HH24:MI')
		- TO_TIMESTAMP(order_date, 'MM/DD/YYYY HH24:MI')
	))/86400.0
) <> days_for_shipping_real::NUMERIC
ORDER BY elapsed_hours
LIMIT 10;

----- Verify all 5080 mismatched records
SELECT 
	days_for_shipping_real,
	MIN(
		EXTRACT(EPOCH FROM(
		TO_TIMESTAMP(shipping_date, 'MM/DD/YYYY HH24:MI')
		- TO_TIMESTAMP(order_date, 'MM/DD/YYYY HH24:MI')
		))/ 3600.0
	) AS minimum_elapsed_hours,
	MAX(
		EXTRACT(EPOCH FROM(
		TO_TIMESTAMP(shipping_date, 'MM/DD/YYYY HH24:MI')
		- TO_TIMESTAMP(order_date, 'MM/DD/YYYY HH24:MI')
		))/ 3600.0
	) AS maximum_elapsed_hours,
COUNT(*) AS record_count
FROM raw.supply_chain
WHERE CEIL(
	EXTRACT(EPOCH FROM(
		TO_TIMESTAMP(shipping_date, 'MM/DD/YYYY HH24:MI')
		- TO_TIMESTAMP(order_date, 'MM/DD/YYYY HH24:MI')
		))/86400.0
)<> days_for_shipping_real:: NUMERIC
GROUP BY days_for_shipping_real;

---- Compare actual shipping duration with scheduled duration
SELECT 
	CASE 
		WHEN days_for_shipping_real::NUMERIC >
			days_for_shipment_scheduled::NUMERIC
			THEN 'Later than scheduled'
		WHEN days_for_shipping_real::NUMERIC =
			days_for_shipment_scheduled::NUMERIC
			THEN 'On Schedule'
		ELSE 'Earlier than scheduled'
	END AS delivery_performance,
COUNT(*) AS record_count,
ROUND(
	COUNT(*)* 100.0 / SUM(COUNT(*)) OVER(),
	2
	) AS percenatge
FROM raw.supply_chain
GROUP BY delivery_performance
ORDER BY delivery_performance;

---- Ivestigate whether late delivery is more common with particular shipping modes
SELECT 
	shipping_mode,
	COUNT(*) AS total_records,
	COUNT(*) FILTER(
				WHERE days_for_shipping_real::NUMERIC > 
					days_for_shipment_scheduled::NUMERIC
	) AS late_records
FROM raw.supply_chain
GROUP BY shipping_mode
ORDER BY late_records DESC;

--- Calculate the late-delivery rate
SELECT
	shipping_mode,
	COUNT(*) AS total_records,
	COUNT(*) FILTER(
		WHERE days_for_shipping_real:: NUMERIC >
			days_for_shipment_scheduled::NUMERIC
	) AS late_records,
	ROUND(
		COUNT(*) FILTER(
			WHERE days_for_shipping_real:: NUMERIC >
			days_for_shipment_scheduled::NUMERIC
		) *100.0 / COUNT(*),
		2
	) AS late_delivery_percenatge
FROM raw.supply_chain
GROUP BY shipping_mode
ORDER BY late_delivery_percenatge DESC;

--- Check whether performance differs by market
SELECT
	market,
	COUNT(*) AS total_records,
	COUNT(*) FILTER(
		WHERE days_for_shipping_real:: NUMERIC >
			days_for_shipment_scheduled::NUMERIC
	) AS late_records,
	ROUND(
		COUNT(*) FILTER(
			WHERE days_for_shipping_real:: NUMERIC >
			days_for_shipment_scheduled::NUMERIC
		) *100.0 / COUNT(*),
		2
	) AS late_delivery_percenatge
FROM raw.supply_chain
GROUP BY market
ORDER BY late_delivery_percenatge DESC;

--- Delivery Performance by Order Region
SELECT
	TRIM(order_region) AS order_region,
	COUNT(*) AS total_records,
	COUNT(*) FILTER(
		WHERE days_for_shipping_real:: NUMERIC >
			days_for_shipment_scheduled::NUMERIC
	) AS late_records,
	ROUND(
		COUNT(*) FILTER(
			WHERE days_for_shipping_real:: NUMERIC >
			days_for_shipment_scheduled::NUMERIC
		) *100.0 / COUNT(*),
		2
	) AS late_delivery_percenatge
FROM raw.supply_chain
GROUP BY TRIM(order_region)
ORDER BY late_delivery_percenatge DESC;

--- Delivery Performance by Department
SELECT
	TRIM(department_name) AS department_name,
	COUNT(*) AS total_records,
	COUNT(*) FILTER(
		WHERE days_for_shipping_real:: NUMERIC >
			days_for_shipment_scheduled::NUMERIC
	) AS late_records,
	ROUND(
		COUNT(*) FILTER(
			WHERE days_for_shipping_real:: NUMERIC >
			days_for_shipment_scheduled::NUMERIC
		) *100.0 / COUNT(*),
		2
	) AS late_delivery_percenatge
FROM raw.supply_chain
GROUP BY TRIM(department_name)
ORDER BY late_delivery_percenatge DESC;

--- Delivery Performance by Order Status
SELECT
	order_status,
	COUNT(*) AS total_records,
	COUNT(*) FILTER(
		WHERE days_for_shipping_real:: NUMERIC >
			days_for_shipment_scheduled::NUMERIC
	) AS late_records,
	ROUND(
		COUNT(*) FILTER(
			WHERE days_for_shipping_real:: NUMERIC >
			days_for_shipment_scheduled::NUMERIC
		) *100.0 / COUNT(*),
		2
	) AS late_delivery_percenatge
FROM raw.supply_chain
GROUP BY order_status
ORDER BY late_delivery_percenatge DESC;

---- Profitability by Shipping Mode
SELECT 
	shipping_mode,
	COUNT(*) AS total_records,
	ROUND(AVG(order_profit_per_order::NUMERIC),2) AS average_profit,
	ROUND(SUM(order_profit_per_order::NUMERIC),2) AS total_profit,
	COUNT(*)FILTER (WHERE order_profit_per_order::NUMERIC <0) AS loss_records
FROM raw.supply_chain
GROUP BY shipping_mode
ORDER BY average_profit DESC;

---- Discount Levels and Profitability across Markets
SELECT
	market,
	COUNT(*) AS total_records,
	ROUND(AVG(order_item_discount::NUMERIC),2) as average_discount,
	ROUND(AVG(order_profit_per_order::NUMERIC),2) as average_profit,
	COUNT(*)FILTER(WHERE order_profit_per_order::NUMERIC < 0) AS loss_records
FROM raw.supply_chain
GROUP BY market
ORDER BY average_profit DESC;