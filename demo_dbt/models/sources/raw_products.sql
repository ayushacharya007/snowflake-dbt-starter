with source as (
        select * from {{ source('raw', 'products') }}
  ),
  renamed as (
      select
          {{ adapter.quote("PRODUCT_ID") }} as product_id,
        {{ adapter.quote("PRODUCT_NAME") }} as product_name,
        {{ adapter.quote("CATEGORY") }} as category,
        {{ adapter.quote("PRICE") }} as price,
        {{ adapter.quote("CREATED_AT") }} as created_at
      from source
  )
  select * from renamed
    