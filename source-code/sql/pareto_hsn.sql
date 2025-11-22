WITH hsn_value AS (
    SELECT hsn_code, SUM(total_value_inr) AS value
    FROM shipments
    GROUP BY hsn_code
),
ranked AS (
    SELECT hsn_code, value, ROW_NUMBER() OVER (ORDER BY value DESC) AS rn, SUM(value) OVER() AS total_all
    FROM hsn_value
)
SELECT
    CASE WHEN rn <= 25 THEN hsn_code ELSE 'Others' END AS hsn_bucket,
    SUM(value) AS bucket_value,
    ROUND(100.0 * SUM(value) / MAX(total_all) OVER (), 2) AS pct_of_total
FROM ranked
GROUP BY CASE WHEN rn <= 25 THEN hsn_code ELSE 'Others' END
ORDER BY pct_of_total DESC;
