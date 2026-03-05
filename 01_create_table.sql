CREATE TABLE IF NOT EXISTS campaigns (
    campaign_id INT PRIMARY KEY,
    channel TEXT,
    objective TEXT,
    start_date DATE,
    end_date DATE,
    target_segment TEXT,
    expected_uplift NUMERIC(5,3)
);

CREATE TABLE IF NOT EXISTS customers (
    customer_id INT PRIMARY KEY,
    signup_date DATE,
    country CHAR(2),
    age INT,
    gender TEXT,
    loyalty_tier TEXT,
    acquisition_channel TEXT
);

CREATE TABLE IF NOT EXISTS events (
    event_id INT PRIMARY KEY,
    timestamp TIMESTAMP,
    customer_id INT,
    session_id INT,
    event_type TEXT,
    product_id DOUBLE PRECISION,
    device_type TEXT,
    traffic_source TEXT,
    campaign_id INT,
    page_category TEXT,
    session_duration_sec DOUBLE PRECISION,
    experiment_group TEXT
);

CREATE TABLE IF NOT EXISTS products (
    product_id INT PRIMARY KEY,
    category TEXT,
    brand TEXT,
    base_price DOUBLE PRECISION,
    launch_date DATE,
    is_premium BOOLEAN
);

CREATE TABLE IF NOT EXISTS transactions (
    transaction_id INT PRIMARY KEY,
    timestamp TIMESTAMP,
    customer_id INT,
    product_id DOUBLE PRECISION,
    quantity INT,
    discount_applied DOUBLE PRECISION,
    gross_revenue DOUBLE PRECISION,
    campaign_id INT,
    refund_flag BOOLEAN
);
