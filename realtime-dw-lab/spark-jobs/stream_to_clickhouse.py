
from pyspark.sql import SparkSession
from pyspark.sql.functions import from_json, col, to_timestamp
from pyspark.sql.types import StructType, StringType, DoubleType
import clickhouse_connect

# Create Spark session
spark = SparkSession.builder \
    .appName("KafkaToClickHouse") \
    .config(
        "spark.jars.packages",
        "org.apache.spark:spark-sql-kafka-0-10_2.12:3.5.0"
    ) \
    .getOrCreate()

spark.sparkContext.setLogLevel("WARN")

# Define the incoming JSON structure
schema = StructType() \
    .add("region", StringType()) \
    .add("product", StringType()) \
    .add("amount", DoubleType()) \
    .add("event_time", StringType())

# Read messages from Kafka
raw = spark.readStream \
    .format("kafka") \
    .option("kafka.bootstrap.servers", "kafka:29092") \
    .option("subscribe", "sales-events") \
    .option("startingOffsets", "latest") \
    .load()

# Convert Kafka messages from JSON
parsed = raw.selectExpr("CAST(value AS STRING) as json_str") \
    .select(from_json(col("json_str"), schema).alias("data")) \
    .select("data.*") \
    .withColumn("event_time", to_timestamp(col("event_time"), "yyyy-MM-dd HH:mm:ss"))

# Insert each batch into ClickHouse
def write_batch_to_clickhouse(batch_df, batch_id):
    count = batch_df.count()

    if count == 0:
        return

    pandas_df = batch_df.toPandas()

    client = clickhouse_connect.get_client(
        host="clickhouse",
        port=8123
    )

    client.insert_df("sales_stream", pandas_df)

    print(f"Batch {batch_id}: inserted {count} rows into ClickHouse")

# Start streaming
query = parsed.writeStream \
    .foreachBatch(write_batch_to_clickhouse) \
    .outputMode("append") \
    .start()

query.awaitTermination()
