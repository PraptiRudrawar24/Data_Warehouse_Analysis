
-- B4: City-wise booking aggregation

SELECT
    city,
    COUNT(*) AS total_bookings,
    SUM(amount) AS total_amount
FROM bookings_distributed
GROUP BY city
ORDER BY city;

-- Explain distributed query execution
EXPLAIN
SELECT
    city,
    COUNT(*) AS total_bookings,
    SUM(amount) AS total_amount
FROM bookings_distributed
GROUP BY city
ORDER BY city;

-- Display distributed task information
SELECT *
FROM citus_stat_activity;

