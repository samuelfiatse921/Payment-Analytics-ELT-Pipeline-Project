SELECT 
    merchant_id,
    merchant_name,
    merchant_country,
    DATE_TRUNC('month', created_at) AS revenue_month,
    SUM(amount_paid) as total_received_payment
FROM {{ ref('int_merchant_transactions') }}
WHERE created_at >= CURRENT_TIMESTAMP - INTERVAL '30 day'
GROUP BY  merchant_id, merchant_name, merchant_country, DATE_TRUNC('month', created_at)
ORDER BY total_received_payment DESC

