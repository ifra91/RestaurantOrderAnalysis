USE restaurant_db;

-- View mwnu items
SELECT * FROM menu_items;

-- Find the number of items on the view
SELECT COUNT(*) from menu_items;

-- What are the least and most expensive items on the menu
SELECT * FROM menu_items
ORDER BY price;

-- How many italian dishes are on the menu
SELECT COUNT(*) AS num_italian FROM menu_items
WHERE category = 'Italian';

-- What are the least and most expensive Italian dishes on the menu
SELECT * FROM menu_items
WHERE Category = 'Italian'
ORDER BY price DESC;

-- How many dishes are in each category
SELECT category, COUNT(menu_item_id) AS num_dishes
FROM menu_items
GROUP BY category
ORDER BY 1;

-- Average Dish Price within each category
SELECT category, ROUND(AVG(price),2) AS avg_price
FROM menu_items
GROUP BY category;

-- Explore Order_Details Table --

-- view order details table
SELECT * FROM order_details;
SELECT COUNT(*) AS num_orders FROM order_details;

-- What is date range of table
SELECT * FROM order_details
ORDER BY order_date;

-- String to date date column
SELECT CAST(order_date AS varchar(20)) FROM order_details;
SELECT CAST(order_date AS DATE) FROM order_details;

UPDATE order_details 
SET order_date = CAST(order_date AS DATE) ;

-- MAX and MIN date range in the 
SELECT MIN(order_date), MAX(order_date) FROM order_details;

-- How many orders were made within this date range
SELECT COUNT(DISTINCT order_id) FROM order_details;

-- How many items were ordered in this time range
SELECT COUNT(*) FROM order_details;

-- Which orders had most number of items
SELECT order_id, COUNT(item_id) AS num_items
FROM order_details
GROUP BY order_id
ORDER BY num_items DESC;

-- How many orders had more than 12 items
-- subquery
SELECT COUNT(*) FROM 
(SELECT order_id, COUNT(item_id) AS num_items
FROM order_details
GROUP BY order_id
HAVING COUNT(item_id) > 12
) AS num_orders

-- ANALYZE CUSTOMER BEHAVIOUR --

-- Combine the menu_items and order_details table
SELECT*FROM menu_items;
SELECT*FROM order_details;

SELECT CAST(item_id AS tinyint) FROM order_details;
UPDATE order_details 
SET item_id = CAST(item_id AS tinyint);

SELECT * FROM order_details od
LEFT JOIN menu_items mi
ON od.item_id = mi.menu_item_id;

-- What were the least and most ordered items? What categories were they in
SELECT item_name, COUNT(order_details_id) AS num_purchases
FROM order_details od
LEFT JOIN menu_items mi
ON od.item_id = mi.menu_item_id
GROUP BY item_name
ORDER BY num_purchases DESC;

-- least and most ordered items according to category
SELECT item_name, category, COUNT(order_details_id) AS num_purchases
FROM order_details od
LEFT JOIN menu_items mi
ON od.item_id = mi.menu_item_id
GROUP BY item_name, category
ORDER BY num_purchases DESC;

-- What were the top five orders spent most money
SELECT order_id, SUM(price) AS total_spend
FROM order_details od LEFT JOIN menu_items mi
	ON od.item_id = mi.menu_item_id
GROUP BY order_id
ORDER BY total_spend DESC;

-- view details of highest spent order 

SELECT * FROM order_details od
LEFT JOIN menu_items mi
ON od.item_id = mi.menu_item_id
WHERE order_id = 440;

SELECT MIN(order_id), MAX(order_id) FROM order_details;

SELECT category, COUNT(item_id) AS num_item FROM order_details od
LEFT JOIN menu_items mi
ON od.item_id = mi.menu_item_id
WHERE order_id = 440
GROUP BY category;

-- view details of highest spend by highest 5 order id 

SELECT order_id, category, COUNT(item_id) AS num_item FROM order_details od
LEFT JOIN menu_items mi
ON od.item_id = mi.menu_item_id
WHERE order_id IN (440, 2075, 1957, 330, 2675)
GROUP BY order_id, category
ORDER BY 2;