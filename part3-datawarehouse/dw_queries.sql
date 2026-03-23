-- Q1: Total sales revenue by product category for each month
-- Aggregates sales by joining the fact table with date and product dimensions
SELECT 
    d.year,
    d.month,
    p.category,
    SUM(f.total_price) AS total_revenue
FROM fact_sales f
JOIN dim_date d ON f.date_id = d.date_id
JOIN dim_product p ON f.product_id = p.product_id
GROUP BY d.year, d.month, p.category
ORDER BY d.year, d.month, total_revenue DESC;

-- Q2: Top 2 performing stores by total revenue
-- Ranks stores by their total contribution to revenue
SELECT 
    s.store_name,
    SUM(f.total_price) AS total_revenue
FROM fact_sales f
JOIN dim_store s ON f.store_id = s.store_id
GROUP BY s.store_name
ORDER BY total_revenue DESC
LIMIT 2;

-- Q3: Month-over-month sales trend across all stores
-- Calculates the percentage growth compared to the previous month using window functions
WITH monthly_sales AS (
    SELECT 
        d.year,
        d.month,
        SUM(f.total_price) AS current_month_revenue
    FROM fact_sales f
    JOIN dim_date d ON f.date_id = d.date_id
    GROUP BY d.year, d.month
)
SELECT 
    year,
    month,
    current_month_revenue,
    LAG(current_month_revenue) OVER (ORDER BY year, month) AS previous_month_revenue,
    ((current_month_revenue - LAG(current_month_revenue) OVER (ORDER BY year, month)) / 
     NULLIF(LAG(current_month_revenue) OVER (ORDER BY year, month), 0)) * 100 AS mom_growth_pct
FROM monthly_sales
ORDER BY year, month;