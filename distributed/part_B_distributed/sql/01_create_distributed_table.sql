
CREATE EXTENSION IF NOT EXISTS citus;

DROP TABLE IF EXISTS bookings_distributed CASCADE;

CREATE TABLE bookings_distributed (
    id SERIAL,
    city TEXT,
    ticket_type TEXT,
    booking_date DATE,
    amount NUMERIC
);

SELECT create_distributed_table(
    'bookings_distributed',
    'city'
);
