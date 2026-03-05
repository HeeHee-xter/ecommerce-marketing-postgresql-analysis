--Total revenue per country with percentage contribution
SELECT
    customers.country,
    SUM(transactions.gross_revenue) AS total_revenue,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS percentage
FROM customers
JOIN transactions
    ON customers.customer_id = transactions.customer_id
GROUP BY customers.country

--Highest spending customers
SELECT
    customers.customer_id,
    customers.country,
    SUM(transactions.gross_revenue) AS total_spent
FROM customers
JOIN transactions
    ON customers.customer_id = transactions.customer_id
ORDER BY total_spent DESC
LIMIT 20;

--How many unique users interacted with the platform
SELECT
    COUNT(DISTINCT customer_id) AS total_users
FROM events;

--Most viewed products
SELECT
    product_id,
    COUNT(*) AS total_views
FROM events
WHERE event_type = 'view'
GROUP BY product_id
ORDER BY total_views DESC
LIMIT 20;

--Most purchased products
SELECT
    product_id,
    COUNT(*) AS total_purchases
FROM transactions
GROUP BY product_id
ORDER BY total_purchases DESC
LIMIT 20;

--Most gross revenue products
SELECT
    product_id,
    COUNT(*) AS total_purchases,
    ROUND(SUM(gross_revenue)::NUMERIC,2) AS total_revenue
FROM transactions
GROUP BY product_id
ORDER BY total_revenue DESC
LIMIT 20;

--Often viewed but rarely purchased products
SELECT
    product_id,
    COUNT(*) FILTER(WHERE event_type = 'view') AS views,
    COUNT(*) FILTER(WHERE event_type = 'purchase') AS purchases,
    ROUND(
        COUNT(*) FILTER(WHERE event_type = 'purchase')::numeric / 
        NULLIF(COUNT(*) FILTER(WHERE event_type = 'view'),0),3
    ) AS conversion_rate
FROM events
GROUP BY product_id
HAVING COUNT(*) FILTER(WHERE event_type = 'view')>100
ORDER BY conversion_rate ASC
LIMIT 20;