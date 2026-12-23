
-- B3: Inspect Citus shard distribution

-- Display shard IDs and worker nodes
SELECT
    shardid,
    nodename,
    nodeport
FROM citus_shards
WHERE table_name = 'bookings_distributed'::regclass
ORDER BY shardid;

-- Count shard placements per worker
SELECT
    nodename,
    COUNT(*) AS shard_placements
FROM citus_shards
WHERE table_name = 'bookings_distributed'::regclass
GROUP BY nodename
ORDER BY nodename;

-- Display active workers
SELECT *
FROM citus_get_active_worker_nodes();
