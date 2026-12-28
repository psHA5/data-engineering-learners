CREATE TABLE sales_reporting
(
    order_number       String,
    country            LowCardinality(String),
    application        LowCardinality(String),
    batchid            Nullable(String),
    country_vat        Decimal(12, 2),
    number_of_items    UInt32,
    postage_charged    Decimal(12, 2),
    ship_fee           Decimal(12, 2),
    awb                Nullable(String)
)
ENGINE = MergeTree()
ORDER BY (order_number);
