-- AgriFresh SQL Analysis

-- 1. Total Revenue by Year
SELECT YEAR(sale_date) AS year, SUM(total_amount) AS total_revenue
FROM mandi_sales_clean
GROUP BY YEAR(sale_date);

-- 2. Revenue by City - Top 5
SELECT city, SUM(total_amount) AS revenue
FROM mandi_sales_clean
GROUP BY city
ORDER BY revenue DESC
LIMIT 5;

-- 3. Mandi Wise Total Supply
SELECT mandi_name, SUM(quantity_kg) AS total_quantity
FROM farmers_supply_clean
GROUP BY mandi_name
ORDER BY total_quantity DESC;

-- 4. Top 10 Farmers - Excluding Unknown Farmer
SELECT farmer_name, SUM(quantity_kg) AS total_quantity
FROM farmers_supply_clean
WHERE farmer_name != 'Unknown Farmer'
GROUP BY farmer_name
ORDER BY total_quantity DESC
LIMIT 10;

-- 5. Average Wastage by Crop
SELECT crop_name, AVG(wastage_pct) AS avg_wastage
FROM wastage_log_clean
GROUP BY crop_name
ORDER BY avg_wastage DESC;

-- 6. Month on Month Revenue Growth using LAG
WITH monthly AS (
  SELECT DATE_FORMAT(sale_date, '%Y-%m') AS month, SUM(total_amount) AS revenue
  FROM mandi_sales_clean
  GROUP BY DATE_FORMAT(sale_date, '%Y-%m')
)
SELECT month, revenue,
LAG(revenue) OVER (ORDER BY month) AS prev_month_revenue,
ROUND((revenue - LAG(revenue) OVER (ORDER BY month)) / LAG(revenue) OVER (ORDER BY month) * 100, 2) AS growth_pct
FROM monthly;

-- 7. Rank Cities by Revenue using RANK
SELECT city, SUM(total_amount) AS revenue,
RANK() OVER (ORDER BY SUM(total_amount) DESC) AS revenue_rank
FROM mandi_sales_clean
GROUP BY city;

-- 8. High vs Low Wastage using CASE WHEN
SELECT crop_name, wastage_pct,
CASE WHEN wastage_pct > 12 THEN 'High Wastage' ELSE 'Normal' END AS wastage_category
FROM wastage_log_clean;
