
-- B6: Local vs Distributed Performance Comparison

\echo '===== DATA CONSISTENCY CHECK ====='

SELECT
    'Distributed' AS table_name,
    COUNT(*) AS total_records,
    SUM(amount) AS total_amount
FROM bookings_distributed
UNION ALL
SELECT
    'Local',
    COUNT(*),
    SUM(amount)
FROM bookings_local;

\timing on

\echo '===== DISTRIBUTED QUERY: RUN 1 ====='

SELECT city, ticket_type,
       COUNT(*) AS total_bookings,
       SUM(amount) AS total_amount
FROM bookings_distributed
GROUP BY city, ticket_type
ORDER BY city, ticket_type;

\echo '===== DISTRIBUTED QUERY: RUN 2 ====='

SELECT city, ticket_type,
       COUNT(*) AS total_bookings,
       SUM(amount) AS total_amount
FROM bookings_distributed
GROUP BY city, ticket_type
ORDER BY city, ticket_type;

\echo '===== DISTRIBUTED QUERY: RUN 3 ====='

SELECT city, ticket_type,
       COUNT(*) AS total_bookings,
       SUM(amount) AS total_amount
FROM bookings_distributed
GROUP BY city, ticket_type
ORDER BY city, ticket_type;

\echo '===== LOCAL QUERY: RUN 1 ====='

SELECT city, ticket_type,
       COUNT(*) AS total_bookings,
       SUM(amount) AS total_amount
FROM bookings_local
GROUP BY city, ticket_type
ORDER BY city, ticket_type;

\echo '===== LOCAL QUERY: RUN 2 ====='

SELECT city, ticket_type,
       COUNT(*) AS total_bookings,
       SUM(amount) AS total_amount
FROM bookings_local
GROUP BY city, ticket_type
ORDER BY city, ticket_type;

\echo '===== LOCAL QUERY: RUN 3 ====='

SELECT city, ticket_type,
       COUNT(*) AS total_bookings,
       SUM(amount) AS total_amount
FROM bookings_local
GROUP BY city, ticket_type
ORDER BY city, ticket_type;

\echo '===== COMPARISON COMPLETED ====='
