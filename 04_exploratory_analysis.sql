--counting total rows in each dataset
SELECT
    COUNT(*)
FROM campaigns;

SELECT
    COUNT(*)
FROM customers;

SELECT
    COUNT(*)
FROM events;

SELECT
    COUNT(*)
FROM products;

SELECT
    COUNT(*)
FROM transactions;

--checking unique values in columns

--table campaigns
SELECT
    channel,
    COUNT(*) AS occurences,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS percentage
FROM campaigns
GROUP BY channel
ORDER BY percentage DESC;

SELECT
    objective,
    COUNT(*) AS occurences,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS percentage
FROM campaigns
GROUP BY objective
ORDER BY percentage DESC;

SELECT
    target_segment,
    COUNT(*) AS occurences,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS percentage
FROM campaigns
GROUP BY target_segment
ORDER BY percentage DESC;

--table customers
SELECT
    country,
    COUNT(*) AS occurences,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS percentage
FROM customers
GROUP BY country
ORDER BY percentage DESC;

SELECT
    acquisition_channel,
    COUNT(*) AS occurences,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS percentage
FROM customers
GROUP BY acquisition_channel
ORDER BY percentage DESC;

--table events
SELECT
    event_type,
    COUNT(*) AS occurences,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS percentage
FROM events
GROUP BY event_type
ORDER BY percentage DESC;

SELECT
    device_type,
    COUNT(*) AS occurences,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS percentage
FROM events
GROUP BY device_type
ORDER BY percentage DESC;

SELECT
    traffic_source,
    COUNT(*) AS occurences,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS percentage
FROM events
GROUP BY traffic_source
ORDER BY percentage DESC;

SELECT
    page_category,
    COUNT(*) AS occurences,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS percentage
FROM events
GROUP BY page_category
ORDER BY percentage DESC;

SELECT
    experiment_group,
    COUNT(*) AS occurences,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS percentage
FROM events
GROUP BY experiment_group
ORDER BY percentage DESC;

--table products
SELECT
    category,
    COUNT(*) AS occurences,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS percentage
FROM products
GROUP BY category
ORDER BY percentage DESC;

SELECT
    brand,
    COUNT(*) AS occurences,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS percentage
FROM products
GROUP BY brand
ORDER BY percentage DESC;

--table transactions
SELECT
    quantity,
    COUNT(*) AS occurences,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS percentage
FROM transactions
GROUP BY quantity
ORDER BY percentage DESC;

SELECT
    discount_applied,
    COUNT(*) AS occurences,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS percentage
FROM transactions
GROUP BY discount_applied
ORDER BY percentage DESC;

--checking ranges and average value of data
SELECT
    ROUND(MIN(expected_uplift),2) AS min_expected_uplift,
    ROUND(MAX(expected_uplift),2) AS max_expected_uplift,
    ROUND(AVG(expected_uplift),2) AS avg_expected_uplift
FROM campaigns;

SELECT
    ROUND(MIN(age),2) AS min_age,
    ROUND(MAX(age),2) AS max_age,
    ROUND(AVG(age),2) AS avg_age
FROM customers;

SELECT
    MIN(session_duration_sec) AS min_session_duration_sec,
    MAX(session_duration_sec) AS max_session_duration_sec,
    AVG(session_duration_sec) AS avg_session_duration_sec
FROM events;

SELECT
    MIN(base_price) AS min_base_price,
    MAX(base_price) AS max_base_price,
    AVG(base_price) AS avg_base_price
FROM products;

SELECT
    MIN(gross_revenue) AS min_gross_revenue,
    MAX(gross_revenue) AS max_gross_revenue,
    AVG(gross_revenue) AS avg_gross_revenue
FROM transactions;