SELECT 
    customer_id,
    customer_name,
    COUNT(transaction_id) as total_transactions,
    SUM(amount_paid) as total_amount_paid
FROM {{ ref('int_merchant_transactions')}}
GROUP BY customer_id, customer_name
ORDER BY total_amount_paid DESC