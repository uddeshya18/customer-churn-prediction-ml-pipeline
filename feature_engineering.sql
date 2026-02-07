
-- Feature Engineering for Customer Churn

SELECT 
    customer_id,
    SUM(transaction_amount) AS total_spend,
    COUNT(transaction_id) AS purchase_frequency,
    SUM(quantity) AS total_quantity,
    CASE 
        WHEN MAX(transaction_date) < DATE_SUB(CURRENT_DATE, INTERVAL 30 DAY)
        THEN 1 ELSE 0
    END AS churn
FROM transactions
GROUP BY customer_id;


-- =========================================
-- Feature Engineering for Customer Churn
-- =========================================

-- 1. Total Spend per customer in time window
SELECT
    customer_id,
    SUM(rl.value) AS total_spend
FROM receipts r
JOIN receipt_lines rl ON r.receipt_id = rl.receipt_id
GROUP BY customer_id;


-- 2. Total Quantity purchased
SELECT
    customer_id,
    SUM(rl.quantity) AS total_quantity
FROM receipts r
JOIN receipt_lines rl ON r.receipt_id = rl.receipt_id
GROUP BY customer_id;


-- 3. Purchase Frequency (number of visits)
SELECT
    customer_id,
    COUNT(DISTINCT receipt_id) AS purchase_frequency
FROM receipts
GROUP BY customer_id;


-- 4. Churn Indicator
-- Customer is churned if no purchase in last 30 days

SELECT
    customer_id,
    CASE
        WHEN MAX(purchased_at) < CURRENT_DATE - INTERVAL '30 days'
        THEN 1
        ELSE 0
    END AS churn
FROM receipts
GROUP BY customer_id;


-- 5. Combining features into ML-ready table

SELECT
    t.customer_id,
    t.total_spend,
    q.total_quantity,
    f.purchase_frequency,
    c.churn
FROM total_spend t
JOIN total_quantity q ON t.customer_id = q.customer_id
JOIN purchase_frequency f ON t.customer_id = f.customer_id
JOIN churn_status c ON t.customer_id = c.customer_id;

