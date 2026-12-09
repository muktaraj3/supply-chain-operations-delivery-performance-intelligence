----------------------------- BUSINESS ANALYSIS -----------------------------

-------------------------OVERALL DELIVERY PERFORMANCE
----------Business Question 1: What is the overall delivery performance of the supply chain?

------1. Calculate Overall Delivery Performance
SELECT
	COUNT(*) AS total_order_items,
	COUNT(*)FILTER(
			WHERE delivery_status = 'Late delivery'
	)AS late_order_items,
	ROUND(
		COUNT(*)FILTER(
					WHERE delivery_status = 'Late delivery'
		)* 100.0 / COUNT(*),
		2
	) AS late_delivery_percenatge,
	COUNT(*)FILTER(
			WHERE delivery_status = 'Shipping on time'
	)AS on_time_order_items,
	ROUND(
		COUNT(*)FILTER(
					WHERE delivery_status = 'Shipping on time'
		)* 100.0 / COUNT(*),
		2
	) AS on_time_order_percenatge
FROM clean.supply_chain ;

------2. Compare all Delivery Outcomes
SELECT 
	delivery_status,
	COUNT(*) AS order_items,
	ROUND(
		COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(),
		2
	) AS percentage
FROM clean.supply_chain
GROUP BY delivery_status
ORDER BY order_items DESC;

-------------------------SHIPPING EFICIENCY
----------Business Question 2: Are faster shipping modes actually achieving better delivery performance?

------1. Calculate Delivery Performance	by Shipping Modes
SELECT 
	shipping_mode,
	COUNT(*) AS total_order_items,
	COUNT(*) FILTER(
				WHERE delivery_status = 'Late delivery'
	)AS late_order_items,
	ROUND(
		COUNT(*)FILTER(
					WHERE delivery_status = 'Late delivery'
		) * 100.0 /COUNT(*),
		2
	) AS late_delivery_percenatge
FROM clean.supply_chain 
GROUP BY shipping_mode
ORDER BY late_delivery_percenatge DESC;

------2. Compare Late Delivery by two measurement methods
-------Do the dataset's delivery_status labels agree with the actual-versus-scheduled shipping duration?
SELECT 
	shipping_mode,
	COUNT(*) AS total_order_items,
	COUNT(*)FILTER(
					WHERE delivery_status ='Late delivery' 
				) AS late_by_delivery_status,
	COUNT(*)FILTER(
					WHERE days_for_shipping_real > days_for_shipment_scheduled 
				) AS late_by_shipping_days
FROM clean.supply_chain
GROUP BY shipping_mode
ORDER BY shipping_mode;

------3. Calculate Late Shipment Rate using Actual vs. Scheduled Days
------- What percentage of order items took longer to ship than the scheduled shipping duration?
SELECT
	COUNT(*) AS total_order_items,
	COUNT(*)FILTER(
				WHERE days_for_shipping_real > days_for_shipment_scheduled
	) AS late_order_items,
	ROUND(
		COUNT(*)FILTER(
					WHERE days_for_shipping_real > days_for_shipment_scheduled
		) * 100.0 /COUNT(*),
		2
	) AS late_shipment_percenatge 
FROM clean.supply_chain;

------4. Analyzing Late Shipment Performance by Market 
------- Which markets have the highest percenatge of late shipments?
SELECT 
	market,
	COUNT(*) AS total_order_items,

	COUNT(*) FILTER(
				WHERE days_for_shipping_real > days_for_shipment_scheduled
	) AS late_order_items,

	ROUND(
		COUNT(*)FILTER(
					WHERE days_for_shipping_real > days_for_shipment_scheduled
		) * 100.0 / COUNT(*),
		2
	) AS late_shipment_percenatge
FROM clean.supply_chain
GROUP BY market
ORDER BY late_shipment_percenatge DESC;

------5. Analyzing Shipping Volume and Late Shioment Performance by Shipping Mode
------- Which shipping modes handle the highest order-item volumes and 
------- how does their volume relate to late shipments?
SELECT
	shipping_mode,
	COUNT(*) AS total_order_items,

	COUNT(*)FILTER(
				WHERE days_for_shipping_real > days_for_shipment_scheduled
	) AS late_order_items,

	ROUND(
		COUNT(*) * 100.0/ SUM(COUNT(*)) OVER(),
		2
	) AS order_volume_percenatge,

	ROUND(
		COUNT(*)FILTER(
					WHERE days_for_shipping_real > days_for_shipment_scheduled
		) * 100.0 / COUNT(*),
		2
	) AS late_shipment_percenatge
FROM clean.supply_chain
GROUP BY shipping_mode
ORDER BY total_order_items DESC;

-------------------------GEOGRAPHIC PERFORMANCE
------1. Analyzing Late Shipment Performance by Order Region 
-------  Which order regions experience the highest percenatge of late shipments?
SELECT 
	order_region,
	COUNT(*) AS total_order_item,

	COUNT(*)FILTER(
				WHERE days_for_shipping_real > days_for_shipment_scheduled
	) AS late_order_items,

	ROUND(
		COUNT(*)FILTER(
					WHERE days_for_shipping_real > days_for_shipment_scheduled
		) * 100.0 / COUNT(*),
		2
	) AS late_shipment_percenatge
FROM clean.supply_chain
GROUP BY order_region
ORDER BY late_shipment_percenatge DESC;

------2. Analyzing Order-Item Volume by Region 
------- Which geographical regions handle the largest share of order items?
SELECT 
	order_region,
	COUNT(*) AS total_order_items,

	ROUND(
		COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(),
		2
		) AS order_volume_percenatge
FROM clean.supply_chain
GROUP BY order_region
ORDER BY total_order_items DESC;

------3. Analyzing Late Shipment Performance by Country
------- Which countries have the highest late-shipment rates?
SELECT 
	order_country,
	COUNT(*) AS total_order_items,
	COUNT(*) FILTER(
				WHERE days_for_shipping_real > days_for_shipment_scheduled
	) AS late_order_items,
	ROUND(
		COUNT(*)FILTER(
					WHERE days_for_shipping_real > days_for_shipment_scheduled
		) * 100.0 / COUNT(*),
		2
	) AS late_shipment_percentage
FROM clean.supply_chain
GROUP BY order_country
ORDER BY late_shipment_percentage DESC;

------4. Comparing High-Volume Countries and their Late Shipment Performance
------- Do countries handling the largest order volumes also experience high late-shipment rates?
SELECT 
	order_country,
	COUNT(*) AS total_order_items,
	COUNT(*)FILTER(
				WHERE days_for_shipping_real > days_for_shipment_scheduled
	) AS late_order_items,
	ROUND(
		COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(),
		2
		) AS order_volume_percenatge,
	ROUND(
		COUNT(*)FILTER(
					WHERE days_for_shipping_real > days_for_shipment_scheduled
		) * 100.0 / COUNT(*),
		2
	) AS late_shipment_percenatge
FROM clean.supply_chain
GROUP BY order_country
ORDER BY total_order_items DESC
LIMIT 15;

-------------------------PRODUCT & DEPARTMENT PERFORMANCE
------1. Analyzing Sales and Profit by Department 
------- Which departments generate the highest sales and profit?
SELECT
	department_name,
	COUNT(*) AS total_order_items,
	ROUND(SUM(sales),2) AS total_sales,
	ROUND(SUM(order_profit_per_order),2) AS total_profit,
	ROUND(AVG(order_profit_per_order),2) AS average_profit_per_order_item
FROM clean.supply_chain
GROUP BY department_name
ORDER BY total_sales DESC;

------2. Analyzing Sales and Profit by Product Catgeory
------- Which product categories contribute the most to sales and profit?
SELECT 
	category_name,
	COUNT(*) AS total_order_items,
	ROUND(SUM(sales),2) AS total_sales,
	ROUND(SUM(order_profit_per_order),2) AS total_profit,
	ROUND(AVG(order_profit_per_order),2) AS average_profit_per_order_item
FROM clean.supply_chain
GROUP BY category_name
ORDER BY total_sales DESC;

------3. Analyzing Top-Performing Products by Sales
------- Which individual products generate the highest sales?
SELECT 
	product_name,
	COUNT(*) AS total_order_items,
	ROUND(SUM(sales),2) AS total_sales,
	ROUND(SUM(order_profit_per_order),2) AS total_profit,
	ROUND(AVG(order_profit_per_order),2) AS average_profit_per_order_item
FROM clean.supply_chain
GROUP BY product_name
ORDER BY total_sales DESC
LIMIT 15;

------4. Product generating losses
------- Which individual products are generating negative total profit?
SELECT 
	product_name,
	COUNT(*) AS total_order_items,
	ROUND(SUM(sales),2) AS total_sales,
	ROUND(SUM(order_profit_per_order),2) AS total_profit,
	ROUND(AVG(order_profit_per_order),2) AS average_profit_per_order_item
FROM clean.supply_chain
GROUP BY product_name
HAVING SUM(order_profit_per_order)<0
ORDER BY total_profit ASC;

-------------------------PROFITABILITY & DISCOUNTS
------1. Does a higher discount correspond to lower average profit?
SELECT 
	CASE 
		WHEN order_item_discount_rate = 0 THEN 'No Discount'
		WHEN order_item_discount_rate > 0 AND order_item_discount_rate <= 0.05 THEN '0.01-0.05'
		WHEN order_item_discount_rate > 0.05 AND order_item_discount_rate <= 0.10 THEN '0.06-0.10'
		WHEN order_item_discount_rate > 0.10 AND order_item_discount_rate <= 0.15 THEN '0.11-0.15'
		WHEN order_item_discount_rate > 0.15 AND order_item_discount_rate <= 0.20 THEN '0.16-0.20'
		ELSE '0.21-0.25'
	END AS discount_range,
	COUNT(*) AS total_order_items,
	ROUND(AVG(order_item_discount_rate),4) AS average_discount_rate,
	ROUND(SUM(sales),2) AS total_sales,
	ROUND(SUM(order_profit_per_order),2) AS total_profit,
	ROUND(AVG(order_profit_per_order),2) AS average_profit_per_order_item
FROM clean.supply_chain
GROUP BY discount_range
ORDER BY MIN(order_item_discount_rate);

------2. Which markets have the highest loss-making order item rates?
SELECT 
	market,
	COUNT(*) AS total_order_items,
	COUNT(*)FILTER(
				WHERE order_profit_per_order < 0
	) AS loss_making_order_items,
	ROUND(
		COUNT(*)FILTER(
				WHERE order_profit_per_order < 0
	) * 100.0 / COUNT(*),
	2
	) AS loss_making_percentage,
	ROUND(SUM(order_profit_per_order),2) AS total_profit,
	ROUND(AVG(order_profit_per_order),2) AS average_profit_per_order_item
FROM clean.supply_chain
GROUP BY market
ORDER BY loss_making_percentage DESC;
 
------3. Does profitability differ across customer segments?
SELECT 
	customer_segment,
	COUNT(*) AS total_order_items,
	ROUND(SUM(sales),2) AS total_sales,
	ROUND(SUM(order_profit_per_order),2) AS total_profit,
	ROUND(AVG(order_profit_per_order),2) AS average_profit_per_order_item,
	COUNT(*)FILTER(
				WHERE order_profit_per_order < 0
	) AS loss_making_order_items,
	ROUND(
		COUNT(*)FILTER(
				WHERE order_profit_per_order < 0
	) * 100.0 / COUNT(*),
	2
	) AS loss_making_percentage
FROM clean.supply_chain
GROUP BY customer_segment
ORDER BY total_profit DESC;

------4. Which departments have the highest proportion of loss-making order item?
SELECT 
	department_name,
	COUNT(*) AS total_order_items,
	COUNT(*)FILTER(
				WHERE order_profit_per_order < 0
	) AS loss_making_order_items,
	ROUND(
		COUNT(*)FILTER(
				WHERE order_profit_per_order < 0
	) * 100.0 / COUNT(*),
	2
	) AS loss_making_percentage,
	ROUND(SUM(order_profit_per_order),2) AS total_profit,
	ROUND(AVG(order_profit_per_order),2) AS average_profit_per_order_item
FROM clean.supply_chain
GROUP BY department_name
ORDER BY loss_making_percentage DESC;