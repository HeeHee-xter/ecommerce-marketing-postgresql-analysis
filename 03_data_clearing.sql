SELECT *
FROM campaigns LIMIT 10;

SELECT *
FROM customers LIMIT 10;

SELECT *
FROM events LIMIT 10;

SELECT *
FROM products LIMIT 10;

SELECT *
FROM transactions LIMIT 10;

--created backup copies of source tables
CREATE TABLE copy_campaigns AS
SELECT *
FROM campaigns;

CREATE TABLE copy_customers AS
SELECT *
FROM customers;

CREATE TABLE copy_events AS
SELECT *
FROM events;

CREATE TABLE copy_products AS
SELECT *
FROM products;

CREATE TABLE copy_transactions AS
SELECT *
FROM transactions;

--checking NULLs
SELECT
    COUNT(*) FILTER (WHERE channel is NULL) AS missing_channel,
    COUNT(*) FILTER (WHERE objective is NULL) AS missing_objective,
    COUNT(*) FILTER (WHERE start_date is NULL) AS missing_start_date,
    COUNT(*) FILTER (WHERE end_date is NULL) AS missing_end_date,
    COUNT(*) FILTER (WHERE target_segment is NULL) AS missing_target_segment,
    COUNT(*) FILTER (WHERE expected_uplift is NULL) AS missing_expected_uplift
FROM campaigns;

SELECT
    COUNT(*) FILTER (WHERE signup_date is NULL) AS missing_signup_date,
    COUNT(*) FILTER (WHERE country is NULL) AS missing_country,
    COUNT(*) FILTER (WHERE age is NULL) AS missing_age,
    COUNT(*) FILTER (WHERE gender is NULL) AS missing_gender,
    COUNT(*) FILTER (WHERE loyalty_tier is NULL) AS missing_loyalty_tier,
    COUNT(*) FILTER (WHERE acquisition_channel is NULL) AS missing_acquisition_channel
FROM customers;

SELECT
    COUNT(*) FILTER (WHERE timestamp is NULL) AS missing_timestamp,
    COUNT(*) FILTER (WHERE customer_id is NULL) AS missing_customer_id,
    COUNT(*) FILTER (WHERE session_id is NULL) AS missing_session_id,
    COUNT(*) FILTER (WHERE event_type is NULL) AS missing_event_type,
    COUNT(*) FILTER (WHERE product_id is NULL) AS missing_product_id,
    COUNT(*) FILTER (WHERE device_type is NULL) AS missing_device_type,
    COUNT(*) FILTER (WHERE traffic_source is NULL) AS missing_traffic_source,
    COUNT(*) FILTER (WHERE campaign_id is NULL) AS missing_campaign_id,
    COUNT(*) FILTER (WHERE page_category is NULL) AS missing_page_category,
    COUNT(*) FILTER (WHERE session_duration_sec is NULL) AS missing_session_duration_sec,
    COUNT(*) FILTER (WHERE experiment_group is NULL) AS missing_experiment_group
FROM events; 

SELECT
    COUNT(*) FILTER (WHERE category is NULL) AS missing_category,
    COUNT(*) FILTER (WHERE brand is NULL) AS missing_brand,
    COUNT(*) FILTER (WHERE base_price is NULL) AS missing_base_price,
    COUNT(*) FILTER (WHERE launch_date is NULL) AS missing_launch_date,
    COUNT(*) FILTER (WHERE is_premium is NULL) AS missing_is_premium
FROM products;

SELECT
    COUNT(*) FILTER (WHERE timestamp is NULL) AS missing_timestamp,
    COUNT(*) FILTER (WHERE customer_id is NULL) AS missing_customer_id,
    COUNT(*) FILTER (WHERE product_id is NULL) AS missing_product_id,
    COUNT(*) FILTER (WHERE quantity is NULL) AS missing_quantity,
    COUNT(*) FILTER (WHERE discount_applied is NULL) AS missing_discount_applied,
    COUNT(*) FILTER (WHERE gross_revenue is NULL) AS missing_gross_revenue,
    COUNT(*) FILTER (WHERE campaign_id is NULL) AS missing_campaign_id,
    COUNT(*) FILTER (WHERE refund_flag is NULL) AS missing_refund_flag
FROM transactions;

-- table events, product_id 200371(14%) NULLs, device_type 40300(2%) NULLs
-- table transactions, customer_id 10499(10%) NULLs, gross_revenue 10449(10%) NULLs

--removing missing rows
DELETE FROM events
WHERE product_id IS NULL;

DELETE FROM events
WHERE device_type IS NULL;

DELETE FROM transactions
WHERE customer_id IS NULL;

DELETE FROM transactions
WHERE gross_revenue IS NULL;