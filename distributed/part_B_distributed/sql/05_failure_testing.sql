
-- B5: Worker failure testing
--
-- IMPORTANT:
-- Run the Docker commands separately in PowerShell.
--
-- Stop worker2:
-- docker stop citus_worker2
--
-- Check active workers:
SELECT *
FROM citus_get_active_worker_nodes();

-- Run aggregation while worker2 is stopped.
-- Record the actual error or result.
SELECT
    city,
    COUNT(*) AS total_bookings,
    SUM(amount) AS total_amount
FROM bookings_distributed
GROUP BY city
ORDER BY city;

-- Restart worker2 in PowerShell:
-- docker start citus_worker2
--
-- Verify active workers again:
SELECT *
FROM citus_get_active_worker_nodes();

-- Rerun aggregation after recovery:
SELECT
    city,
    COUNT(*) AS total_bookings,
    SUM(amount) AS total_amount
FROM bookings_distributed
GROUP BY city
ORDER BY city;
