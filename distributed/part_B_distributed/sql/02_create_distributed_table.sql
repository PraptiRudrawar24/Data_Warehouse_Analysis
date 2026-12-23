
-- B2: Create distributed bookings table

CREATE TABLE bookings_distributed (
    id SERIAL,
    city TEXT,
    ticket_type TEXT,
    booking_date DATE,
    amount NUMERIC
);

-- Distribute the table using city as the distribution column
SELECT create_distributed_table(
    'bookings_distributed',
    'city'
);

-- Import the CSV file
-- Run psql from the project root directory.
\copy bookings_distributed(id, city, ticket_type, booking_date, amount) FROM 'datasets/distributed/CinemaPlus_Distributed_100000.csv' WITH (FORMAT csv, HEADER true)

-- Verify imported records
SELECT
    COUNT(*) AS total_records,
    SUM(amount) AS total_amount
FROM bookings_distributed;
