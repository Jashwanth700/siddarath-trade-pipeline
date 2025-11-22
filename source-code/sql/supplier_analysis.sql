WITH supplier_years AS (
    SELECT supplier_name, MIN(year) AS first_year, MAX(year) AS last_year, COUNT(*) AS total_txns
    FROM shipments
    GROUP BY supplier_name
)
SELECT
    supplier_name,
    first_year,
    last_year,
    total_txns,
    CASE WHEN last_year >= 2025 THEN 'Active_2025' ELSE 'Churned_before_2025' END AS status_2025
FROM supplier_years
ORDER BY total_txns DESC;
