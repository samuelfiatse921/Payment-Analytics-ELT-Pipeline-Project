SELECT 
    mcht.id as merchant_id,
    CONCAT(mcht.first_name, ' ', mcht.last_name) as merchant_name,
    mcht.country as merchant_country,
    txn.id as transaction_id,
    cus.id as customer_id,
    CONCAT(cus.first_name, ' ', cus.last_name) as customer_name,
    txn.amount_received as amount_paid,
    txn.payment_method,
    txn.transaction_status,
    txn.created_at,
    txn.updated_at
FROM {{ ref('stg_merchants')}} mcht
INNER JOIN {{ ref('stg_merchant_transactions') }} txn ON txn.merchant_id = mcht.id
INNER JOIN {{ ref('stg_customers') }} cus ON cus.id = txn.customer_id