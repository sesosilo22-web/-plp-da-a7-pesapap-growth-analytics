
-- VALIDATION QUERY
-- Business question: How many transactions occurred before a user's signup date?

SELECT
    COUNT(*) AS invalid_transaction_count
FROM transactions t
JOIN users u
    ON t.user_id = u.user_id
WHERE DATE(t.txn_date) < DATE(u.signup_date);


-- QUESTION A
-- Business question: How many users registered in each county?

SELECT
    county,
    COUNT(*) AS total_users
FROM users
GROUP BY county
ORDER BY total_users DESC;


-- QUESTION B
-- Business question: Which acquisition channels brought in the most users?

SELECT
    acquisition_channel,
    COUNT(*) AS total_users
FROM users
GROUP BY acquisition_channel
ORDER BY total_users DESC;


-- QUESTION C
-- Business question: What is the total transaction revenue by product?

SELECT
    product,
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_revenue
FROM transactions
GROUP BY product
ORDER BY total_revenue DESC;


-- QUESTION D
-- Business question: What is the average transaction amount for each product?

SELECT
    product,
    ROUND(AVG(amount), 2) AS average_transaction_amount
FROM transactions
GROUP BY product
ORDER BY average_transaction_amount DESC;


-- QUESTION E
-- Business question: Which users have made the highest total transaction value?

SELECT
    user_id,
    COUNT(*) AS transaction_count,
    SUM(amount) AS total_spending
FROM transactions
GROUP BY user_id
ORDER BY total_spending DESC
LIMIT 10;


-- QUESTION F
-- Business question: How does transaction revenue change monthly?

SELECT
    STRFTIME('%Y-%m', txn_date) AS transaction_month,
    COUNT(*) AS total_transactions,
    SUM(amount) AS monthly_revenue
FROM transactions
GROUP BY STRFTIME('%Y-%m', txn_date)
ORDER BY transaction_month;


-- QUESTION G
-- Business question: Which months show increasing or decreasing revenue compared with the previous month?

WITH monthly_revenue AS (
    SELECT
        STRFTIME('%Y-%m', txn_date) AS transaction_month,
        SUM(amount) AS revenue
    FROM transactions
    GROUP BY STRFTIME('%Y-%m', txn_date)
),

revenue_comparison AS (
    SELECT
        transaction_month,
        revenue,
        LAG(revenue) OVER (
            ORDER BY transaction_month
        ) AS previous_month_revenue
    FROM monthly_revenue
)

SELECT
    transaction_month,
    revenue,
    previous_month_revenue,
    CASE
        WHEN previous_month_revenue IS NULL THEN 'No previous month'
        WHEN revenue > previous_month_revenue THEN 'Increasing'
        WHEN revenue < previous_month_revenue THEN 'Decreasing'
        ELSE 'Unchanged'
    END AS revenue_trend
FROM revenue_comparison
ORDER BY transaction_month;


-- QUESTION H
-- Business question: How does monthly transaction volume change compared with the previous month?

WITH monthly_transactions AS (
    SELECT
        STRFTIME('%Y-%m', txn_date) AS transaction_month,
        COUNT(*) AS transaction_count
    FROM transactions
    GROUP BY STRFTIME('%Y-%m', txn_date)
),

transaction_comparison AS (
    SELECT
        transaction_month,
        transaction_count,
        LAG(transaction_count) OVER (
            ORDER BY transaction_month
        ) AS previous_month_transactions
    FROM monthly_transactions
)

SELECT
    transaction_month,
    transaction_count,
    previous_month_transactions,
    CASE
        WHEN previous_month_transactions IS NULL THEN 'No previous month'
        WHEN transaction_count > previous_month_transactions THEN 'Increasing'
        WHEN transaction_count < previous_month_transactions THEN 'Decreasing'
        ELSE 'Unchanged'
    END AS transaction_trend
FROM transaction_comparison
ORDER BY transaction_month;
