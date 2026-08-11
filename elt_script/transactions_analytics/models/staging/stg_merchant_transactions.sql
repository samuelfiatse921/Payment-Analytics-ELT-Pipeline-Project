SELECT 
    id,
    merchant_id,
    customer_id,
    amount_received::numeric as amount_received,
    COALESCE(LOWER(payment_method), 'unknown') as payment_method,
    COALESCE(LOWER(transaction_status), 'unknown') AS transaction_status,
    created_at,
    updated_at
FROM {{ source("destination_db", "merchant_transactions") }}