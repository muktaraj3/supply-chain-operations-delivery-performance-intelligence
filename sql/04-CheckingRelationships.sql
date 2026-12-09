SELECT
	order_item_id,
	order_item_quantity,
	sales,
	order_item_discount,
	order_item_discount_rate,
	order_item_total,
	ROUND(sales - order_item_discount,2) AS calculated_total
FROM clean.supply_chain
WHERE ROUND(sales - order_item_discount,2) <> ROUND(order_item_total,2)
ORDER BY order_item_id
LIMIT 10;

SELECT 
	MIN(ROUND(order_item_total - (sales - order_item_discount),4)) AS minimum_difference,
	MAX(ROUND(order_item_total - (sales - order_item_discount),4)) AS maximum_difference,
	COUNT(*) AS mismatched_records
FROM clean.supply_chain
WHERE ROUND(sales - order_item_discount,2) <> ROUND(order_item_total,2);


SELECT 
	COUNT(*) AS total_records,
	COUNT(*)FILTER(
		WHERE ROUND(order_item_discount/NULLIF(sales,0)::NUMERIC,2) 
		= ROUND(order_item_discount_rate,2)
	) AS matching_records,
	COUNT(*)FILTER(
		WHERE ROUND(order_item_discount/NULLIF(sales,0)::NUMERIC,2) 
		<> ROUND(order_item_discount_rate,2)
	) AS mismatching_records
FROM clean.supply_chain;

SELECT 
	order_item_id,
	sales,
	order_item_discount,
	order_item_discount_rate,
	ROUND(
			(order_item_discount/NULLIF(sales,0))::NUMERIC,
			4
	)AS calculated_discount_rate
FROM clean.supply_chain
WHERE ROUND(
			(order_item_discount /NULLIF(sales,0))::NUMERIC,
			2
		) <> ROUND(order_item_discount_rate,2)
ORDER BY order_item_id
LIMIT 10;

SELECT 
	order_item_discount_rate,
	ROUND(
			(order_item_discount / NULLIF(sales,0))::NUMERIC,
			4
	)AS calculated_discount_rate,
	COUNT(*) AS record_count
FROM clean.supply_chain
WHERE ROUND(
			(order_item_discount / NULLIF(sales,0))::NUMERIC,
			2
	) <> ROUND(order_item_discount_rate, 2)
GROUP BY 
	order_item_discount_rate,
	ROUND((order_item_discount / NULLIF(sales,0))::NUMERIC,
	4)
ORDER BY record_count DESC
LIMIT 15;

SELECT
	order_item_quantity,
	COUNT(*) AS record_count
FROM clean.supply_chain
WHERE ROUND(
			(order_item_discount / NULLIF(sales,0))::NUMERIC,
			2
) <> ROUND(order_item_discount_rate,2)
GROUP BY order_item_quantity
ORDER BY order_item_quantity;

SELECT 
	product_card_id,
	product_name,
	COUNT(*) AS mismatched_records
FROM clean.supply_chain
WHERE ROUND(
			(order_item_discount / NULLIF(sales,0))::NUMERIC,
			2
)<> ROUND(order_item_discount_rate , 2)
GROUP BY 
		product_card_id,
		product_name
ORDER BY mismatched_records DESC
LIMIT 10;

SELECT 
	COUNT(*) AS total_records,
	COUNT(*)FILTER(
				WHERE c.days_for_shipping_real = r.days_for_shipping_real ::INTEGER
	)AS matching_actual_days,
	COUNT(*)FILTER(
				WHERE c.days_for_shipment_scheduled = r.days_for_shipment_scheduled ::INTEGER
	) AS matching_scheduled_days
FROM clean.supply_chain c
JOIN raw.supply_chain r
	ON c.order_item_id = r.order_item_id::BIGINT;

SELECT 
	delivery_status,
	late_delivery_risk,
	COUNT(*) AS record_count
FROM clean.supply_chain
GROUP BY 
	delivery_status,
	late_delivery_risk
ORDER BY 
	delivery_status,
	late_delivery_risk;

---- Validate customer and product identifiers
SELECT
	COUNT(*) AS total_records,
	COUNT(*)FILTER(
				WHERE c.customer_id = r.order_customer_id::BIGINT
	)AS matching_customer_ids,
	COUNT(*)FILTER(
				WHERE c.product_card_id = r.order_item_cardprod_id::BIGINT
	)AS matching_product_ids,
	COUNT(*)FILTER(
				WHERE c.product_category_id = r.category_id::INTEGER
	)AS matching_category_ids
FROM clean.supply_chain c
JOIN raw.supply_chain r
	ON c.order_item_id = r.order_item_id ::BIGINT;

----------Validate the financial measures
SELECT
	COUNT(*) AS total_records,
	COUNT(*)FILTER (
				WHERE c.order_profit_per_order = r.order_profit_per_order::NUMERIC
	)AS matching_profit_records,
	COUNT(*)FILTER (
				WHERE c.order_profit_per_order <> r.order_profit_per_order::NUMERIC
	)AS mismatching_profit_records
FROM clean.supply_chain c
JOIN raw.supply_chain r
	ON c.order_item_id = r.order_item_id::BIGINT;

---- Financial Preservation Check
SELECT
	COUNT(*) AS total_records,
	COUNT(*)FILTER(
				WHERE c.sales = r.sales::NUMERIC
	)AS matching_sales,
	COUNT(*)FILTER(
				WHERE c.order_item_total = r.order_item_total::NUMERIC
	)AS matching_order_total,
	COUNT(*)FILTER(
				WHERE c.order_item_discount = r.order_item_discount::NUMERIC
	)AS matching_discounts,
	COUNT(*)FILTER(
				WHERE c.order_item_profit_ratio = r.order_item_profit_ratio::NUMERIC
	)AS matching_profit_ratios
FROM clean.supply_chain c
JOIN raw.supply_chain r
	ON c.order_item_id = r.order_item_id::BIGINT;