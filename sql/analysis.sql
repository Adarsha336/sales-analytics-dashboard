-- 1. Sales, profit and margin by category
SELECT Category,
       ROUND(SUM(Sales), 2)  AS total_sales,
       ROUND(SUM(Profit), 2) AS total_profit,
       ROUND(100.0 * SUM(Profit) / SUM(Sales), 2) AS margin_pct
FROM sales
GROUP BY Category
ORDER BY total_profit DESC;

-- 2. Profit by discount level
SELECT Discount,
       COUNT(*)              AS order_lines,
       ROUND(SUM(Sales), 2)  AS total_sales,
       ROUND(SUM(Profit), 2) AS total_profit,
       ROUND(100.0 * SUM(Profit) / SUM(Sales), 2) AS margin_pct
FROM sales
GROUP BY Discount
ORDER BY Discount;

-- 3. Furniture by sub-category.
SELECT "Sub-Category" AS Sub_Category,
       ROUND(AVG(Discount), 2) AS avg_discount,
       ROUND(SUM(Sales), 2)  AS total_sales,
       ROUND(SUM(Profit), 2) AS total_profit,
       ROUND(100.0 * SUM(Profit) / SUM(Sales), 2) AS margin_pct
FROM sales
WHERE Category = 'Furniture'
GROUP BY Sub_Category
ORDER BY total_profit;

-- 4. Monthly sales and profit.
SELECT strftime('%Y-%m', "Order Date") AS month,
       ROUND(SUM(Sales), 2)  AS total_sales,
       ROUND(SUM(Profit), 2) AS total_profit
FROM sales
GROUP BY month
ORDER BY month;