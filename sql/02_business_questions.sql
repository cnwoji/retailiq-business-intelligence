-- Which categories make money?
SELECT category, SUM(sales) AS total_sales, SUM(profit) AS total_profit,
       ROUND(SUM(profit) / SUM(sales) * 100, 1) AS profit_margin_pct
FROM orders
GROUP BY category
ORDER BY total_sales DESC;

-- Why is Furniture struggling?
SELECT sub_category, SUM(sales) AS total_sales, SUM(profit) AS total_profit,
       ROUND(AVG(discount) * 100, 1) AS avg_discount_pct
FROM orders
WHERE category = 'Furniture'
GROUP BY sub_category
ORDER BY total_profit;

-- How do discounts affect profit?
SELECT CASE
           WHEN discount = 0 THEN '1. No discount'
           WHEN discount <= 0.2 THEN '2. Up to 20%'
           WHEN discount <= 0.4 THEN '3. Over 20% to 40%'
           ELSE '4. Over 40%'
       END AS discount_band,
       COUNT(*) AS row_count, SUM(sales) AS total_sales, SUM(profit) AS total_profit
FROM orders
GROUP BY discount_band
ORDER BY discount_band;

-- Which regions are underperforming?
SELECT region,
       ROUND(SUM(sales), 2)  AS total_sales,
       ROUND(SUM(profit), 2) AS total_profit,
       ROUND(SUM(profit) / SUM(sales) * 100, 1) AS profit_margin_pct,
       ROUND(AVG(discount) * 100, 1) AS avg_discount_pct
FROM orders
GROUP BY region
ORDER BY profit_margin_pct;

-- Which products sell well but lose money?
SELECT product_name,
       ROUND(SUM(sales), 2)  AS total_sales,
       ROUND(SUM(profit), 2) AS total_profit,
       ROUND(AVG(discount) * 100, 1) AS avg_discount_pct
FROM orders
GROUP BY product_name
HAVING SUM(profit) < 0
ORDER BY total_sales DESC
LIMIT 10;

-- Who are the most valuable customers?
SELECT customer_id, customer_name, segment,
       COUNT(DISTINCT order_id) AS order_count,
       ROUND(SUM(sales), 2)  AS total_sales,
       ROUND(SUM(profit), 2) AS total_profit
FROM orders
GROUP BY customer_id, customer_name, segment
ORDER BY total_profit DESC
LIMIT 10;

-- How have sales and profit changed over time?
SELECT EXTRACT(YEAR FROM order_date) AS order_year,
       ROUND(SUM(sales), 2)  AS total_sales,
       ROUND(SUM(profit), 2) AS total_profit,
       COUNT(DISTINCT order_id) AS order_count
FROM orders
GROUP BY order_year
ORDER BY order_year;

-- Which products bring in the most sales?
SELECT product_name,
       ROUND(SUM(sales), 2)  AS total_sales,
       ROUND(SUM(profit), 2) AS total_profit
FROM orders
GROUP BY product_name
ORDER BY total_sales DESC
LIMIT 10;