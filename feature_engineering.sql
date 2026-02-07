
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
