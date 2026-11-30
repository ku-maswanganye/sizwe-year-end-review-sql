-- Task 8: Why has the margin moved

WITH fy_revenue AS (
    SELECT p.product_line,
        CASE WHEN so.order_date BETWEEN '2023-07-01' AND '2024-06-30' THEN 'FY2024'
             WHEN so.order_date BETWEEN '2024-07-01' AND '2025-06-30' THEN 'FY2025'
        END AS financial_year,
        ROUND(SUM(sl.line_revenue), 2) AS total_revenue,
        ROUND(SUM(sl.cogs), 2) AS total_cogs
    FROM dbacademy.default.sizwe_sales_lines sl
    JOIN dbacademy.default.sizwe_products p ON sl.sku = p.sku
    JOIN dbacademy.default.sizwe_sales_orders so ON sl.order_id = so.order_id
    WHERE so.order_date >= '2023-07-01' AND so.order_date < '2025-07-01'
    GROUP BY p.product_line,
        CASE WHEN so.order_date BETWEEN '2023-07-01' AND '2024-06-30' THEN 'FY2024'
             WHEN so.order_date BETWEEN '2024-07-01' AND '2025-06-30' THEN 'FY2025'
        END
),
fy_totals AS (
    SELECT financial_year,
        SUM(total_revenue) AS year_total_revenue
    FROM fy_revenue
    GROUP BY financial_year
)
SELECT fr.product_line,
    fr.financial_year,
    fr.total_revenue,
    ROUND(fr.total_revenue - fr.total_cogs, 2) AS gross_profit,
    ROUND(CASE WHEN fr.total_revenue = 0 THEN NULL
        ELSE (fr.total_revenue - fr.total_cogs) / fr.total_revenue * 100
    END, 2) AS gross_margin_pct,
    ROUND(CASE WHEN ft.year_total_revenue = 0 THEN NULL
        ELSE fr.total_revenue / ft.year_total_revenue * 100
    END, 2) AS revenue_share_pct
FROM fy_revenue fr
JOIN fy_totals ft ON fr.financial_year = ft.financial_year
ORDER BY fr.financial_year, fr.product_line;

-- Answer: Based on the results, it appears as though there is a negative correlation between the gross marign percentage and revenue share percentage, product lines that have the highest gross margin percentage have the lowest revenue share percentage. There could be a misinterpretation of the results where management heavily invested in product lines that generated the most revenue while disregrading the product lines that contributed the highest gross profit margin. Furthermore, the invested may have failed to generated the expected return. For instance, the invest in Bulk Commerical may have increase its revenue share percentage from 25.02% in FY2024 to 33.65% in FY2025; however, it failed to generated a substantial increase in gross margin percentage.   
