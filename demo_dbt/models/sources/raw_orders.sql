with source as (
        select * from {{ source('raw', 'orders') }}
  ),
  renamed as (
      select
          {{ adapter.quote("ORDER_ID") }} as order_id,
        {{ adapter.quote("CUSTOMER_ID") }} as customer_id,
        {{ adapter.quote("ORDER_DATE") }} as order_date,
        {{ adapter.quote("AMOUNT") }} as amount,
        {{ adapter.quote("STATUS") }} as status
      from source
  )
  select * from renamed
    