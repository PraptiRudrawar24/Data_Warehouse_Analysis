
-- CINEMAPLUS: LOCAL VS DISTRIBUTED COMPARISON
-- B6: Performance testing

\echo '========================================'
\echo '1. DATA CONSISTENCY CHECK'
\echo '========================================'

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

\echo '========================================'
\echo '2. DISTRIBUTED TABLE - RUN 1'
\echo '========================================'

SELECT city, ticket_type,
       COUNT(*) AS total_bookings,
       SUM(amount) AS total_amount
FROM bookings_distributed
GROUP BY city, ticket_type
ORDER BY city, ticket_type;

\echo 'DISTRIBUTED TABLE - RUN 2'

SELECT city, ticket_type,
       COUNT(*) AS total_bookings,
       SUM(amount) AS total_amount
FROM bookings_distributed
GROUP BY city, ticket_type
ORDER BY city, ticket_type;

\echo 'DISTRIBUTED TABLE - RUN 3'

SELECT city, ticket_type,
       COUNT(*) AS total_bookings,
       SUM(amount) AS total_amount
FROM bookings_distributed
GROUP BY city, ticket_type
ORDER BY city, ticket_type;

\echo '========================================'
\echo '3. LOCAL TABLE - RUN 1'
\echo '========================================'

SELECT city, ticket_type,
       COUNT(*) AS total_bookings,
       SUM(amount) AS total_amount
FROM bookings_local
GROUP BY city, ticket_type
ORDER BY city, ticket_type;

\echo 'LOCAL TABLE - RUN 2'

SELECT city, ticket_type,
       COUNT(*) AS total_bookings,
       SUM(amount) AS total_amount
FROM bookings_local
GROUP BY city, ticket_type
ORDER BY city, ticket_type;

\echo 'LOCAL TABLE - RUN 3'

SELECT city, ticket_type,
       COUNT(*) AS total_bookings,
       SUM(amount) AS total_amount
FROM bookings_local
GROUP BY city, ticket_type
ORDER BY city, ticket_type;

\echo '========================================'
\echo '4. COMPARISON COMPLETED'
\echo '========================================'
