with source as (

    select * from {{ source('stripe', 'payment') }}

),

renamed as (

    select
        id as payment_id,
        orderid as order_id,
        paymentmethod,
        status,
        {{cent_to_dollar('amount')}} as amount,
        created as payment_date,
        _batched_at

    from source

)

select * from renamed