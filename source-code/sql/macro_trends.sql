WITH yearly AS (
    SELECT
        year,
        SUM(total_value_inr) AS total_value,
        SUM(duty_paid_inr)   AS duty_paid,
        SUM(grand_total_inr) AS grand_total
    FROM shipments
    GROUP BY year
)
SELECT
    year,
    total_value,
    duty_paid,
    grand_total,
    LAG(total_value) OVER (ORDER BY year) AS prev_total_value,
    CASE WHEN LAG(total_value) OVER (ORDER BY year) IS NULL THEN NULL
         ELSE ROUND(100.0*(total_value - LAG(total_value) OVER (ORDER BY year)) / NULLIF(LAG(total_value) OVER (ORDER BY year),0),2)
    END AS yoy_total_value_pct
FROM yearly
ORDER BY year;
