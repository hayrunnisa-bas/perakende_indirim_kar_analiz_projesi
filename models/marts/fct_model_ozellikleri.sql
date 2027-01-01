{{ config(materialized='table') }}

select
    tarih,
    category,
    region,
    seasonality,
    weather_condition,
    price,
    discount,
    promotion,
    competitor_pricing,
    round(price - competitor_pricing, 2) as fiyat_farki,
    inventory_level,
    epidemic,
    month(tarih) as ay,
    dayofweek(tarih) as haftanin_gunu,
    units_sold
from {{ ref('stg_sales_data') }}
