{{ config(materialized='view') }}
    
    select
        id as payment_id,
        ORDERID as order_id,
        PAYMENTMETHOD as payment_method,
        status,
        AMOUNT / 100 as amount,
        CREATED as created_at,
        _etl_loaded_at

    from {{source('stripe', 'payment')}}