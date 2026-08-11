SELECT 
    merchant_id,
    merchant_name,
    merchant_country,
    DATE(created_at) AS revenue_date,
    SUM(amount_paid) as total_received_payment
FROM {{ ref('int_merchant_transactions') }}
WHERE created_at >= CURRENT_TIMESTAMP - INTERVAL '1 day'
GROUP BY  merchant_id, merchant_name, merchant_country, DATE(created_at)
ORDER BY total_received_payment DESC