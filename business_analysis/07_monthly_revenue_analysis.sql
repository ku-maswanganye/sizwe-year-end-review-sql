-- Task 7: The shape of the year

WITH monthly_revenue AS (
    SELECT DATE_TRUNC('month', so.order_date) AS order_month,
        ROUND(SUM(sl.line_revenue), 2) AS monthly_revenue
    FROM dbacademy.default.sizwe_sales_orders so
    JOIN dbacademy.default.sizwe_sales_lines sl ON so.order_id = sl.order_id
    WHERE so.order_date >= '2023-07-01' AND so.order_date < '2025-06-30'
    GROUP BY DATE_TRUNC('month', so.order_date)
)
SELECT order_month,
    monthly_revenue,
    ROUND(LAG(monthly_revenue) OVER (ORDER BY order_month), 2) AS previous_month_revenue,
    ROUND(
        CASE WHEN LAG(monthly_revenue) OVER (ORDER BY order_month) = 0 THEN NULL
        ELSE (monthly_revenue - LAG(monthly_revenue) OVER (ORDER BY order_month))
             / LAG(monthly_revenue) OVER (ORDER BY order_month) * 100
        END, 2) AS pct_change_prev_month,
    ROUND(AVG(monthly_revenue) OVER (
        ORDER BY order_month
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW), 2) AS rolling_3mo_avg
FROM monthly_revenue
ORDER BY order_month;

-- Answer: Based on the results, it appears as though the month of December is Sizwe Coffee's quietest month and July its peak season. In December, it's monthly revenue ranged from R29,872,699.78 in FY2024 and R32,609,167.66 in FY2025 while in July it's monthly revenue ranged from R41,051,471.75 in FY2024 and R44,577,702.77 in FY2025. 
