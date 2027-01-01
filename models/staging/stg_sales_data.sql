with kaynak as (
    select * from {{ ref('sales_data') }}
)

select
    cast("Date" as date) as tarih,
    "Store ID" as magaza_id,
    "Product ID" as urun_id,
    "Category" as category,
    "Region" as region,
    cast("Inventory Level" as integer) as inventory_level,
    cast("Units Sold" as integer) as units_sold,
    cast("Units Ordered" as integer) as units_ordered,
    cast("Price" as double) as price,
    cast("Discount" as double) as discount,
    "Weather Condition" as weather_condition,
    cast("Promotion" as integer) as promotion,
    cast("Competitor Pricing" as double) as competitor_pricing,
    "Seasonality" as seasonality,
    cast("Epidemic" as integer) as epidemic,
    cast("Demand" as integer) as demand
from kaynak
where "Units Sold" is not null
    and "Units Sold" >= 0
    and "Price" > 0