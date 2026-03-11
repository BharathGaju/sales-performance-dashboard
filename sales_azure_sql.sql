-- ============================================
-- SALES PERFORMANCE DASHBOARD — AZURE SQL
-- Multi-brand revenue consolidation queries
-- ============================================

-- -----------------------------------------------
-- QUERY 1: Total revenue by brand (executive view)
-- -----------------------------------------------
SELECT
    brand,
    category,
    SUM(revenue)                            AS total_revenue,
    SUM(num_orders)                         AS total_orders,
    ROUND(AVG(avg_order_value), 2)          AS avg_order_value,
    ROUND(SUM(revenue) * 100.0 /
          SUM(SUM(revenue)) OVER(), 2)      AS revenue_share_pct
FROM sales_performance
GROUP BY brand, category
ORDER BY total_revenue DESC;


-- -----------------------------------------------
-- QUERY 2: Weekly revenue trend (all brands)
-- -----------------------------------------------
SELECT
    week_start,
    brand,
    category,
    SUM(revenue)                            AS weekly_revenue,
    SUM(num_orders)                         AS weekly_orders,
    ROUND(AVG(revenue_growth_pct), 2)       AS avg_growth_pct
FROM sales_performance
GROUP BY week_start, brand, category
ORDER BY week_start, brand;


-- -----------------------------------------------
-- QUERY 3: Revenue by region (geographic split)
-- -----------------------------------------------
SELECT
    region,
    SUM(revenue)                            AS total_revenue,
    ROUND(SUM(revenue) * 100.0 /
          SUM(SUM(revenue)) OVER(), 2)      AS revenue_share_pct,
    SUM(num_orders)                         AS total_orders
FROM sales_performance
GROUP BY region
ORDER BY total_revenue DESC;


-- -----------------------------------------------
-- QUERY 4: Quarterly performance summary
-- C-suite executive view
-- -----------------------------------------------
SELECT
    year,
    quarter,
    brand,
    SUM(revenue)                            AS quarterly_revenue,
    SUM(num_orders)                         AS quarterly_orders,
    ROUND(AVG(revenue_growth_pct), 2)       AS avg_growth_pct,
    ROUND(SUM(revenue) * 100.0 /
          SUM(SUM(revenue)) OVER
          (PARTITION BY year, quarter), 2)  AS brand_share_pct
FROM sales_performance
GROUP BY year, quarter, brand
ORDER BY year, quarter, quarterly_revenue DESC;


-- -----------------------------------------------
-- QUERY 5: Seasonality — revenue by month
-- Identifies peak demand windows
-- -----------------------------------------------
SELECT
    month,
    month_name,
    SUM(revenue)                            AS total_revenue,
    SUM(num_orders)                         AS total_orders,
    ROUND(AVG(avg_order_value), 2)          AS avg_order_value
FROM sales_performance
GROUP BY month, month_name
ORDER BY month;


-- -----------------------------------------------
-- QUERY 6: Brand vs brand YoY comparison
-- -----------------------------------------------
SELECT
    brand,
    year,
    SUM(revenue)                            AS annual_revenue,
    LAG(SUM(revenue)) OVER
        (PARTITION BY brand ORDER BY year)  AS prev_year_revenue,
    ROUND(
        (SUM(revenue) - LAG(SUM(revenue)) OVER
        (PARTITION BY brand ORDER BY year))
        / NULLIF(LAG(SUM(revenue)) OVER
        (PARTITION BY brand ORDER BY year), 0) * 100
    , 2)                                    AS yoy_growth_pct
FROM sales_performance
GROUP BY brand, year
ORDER BY brand, year;
