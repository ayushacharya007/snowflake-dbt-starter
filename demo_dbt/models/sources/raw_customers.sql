with source as (
        select * from {{ source('raw', 'customers') }}
  ),
  renamed as (
      select
          {{ adapter.quote("CUSTOMER_ID") }} as customer_id,
        {{ adapter.quote("FIRST_NAME") }} as first_name,
        {{ adapter.quote("LAST_NAME") }} as last_name,
        {{ adapter.quote("EMAIL") }} as email,
        {{ adapter.quote("CREATED_AT") }} as created_at
      from source
  )
  select * from renamed
    