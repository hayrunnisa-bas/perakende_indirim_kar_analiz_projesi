{{ config(materialized='table') }}

with sales as (
    select * from {{ ref('stg_sales_data') }}
),

indirim_karsilastirma as (
    select
        urun_id,
        category,
        discount,
        price,
        units_sold,
        units_sold * price as toplam_ciro,
        case
            when discount = 0 then 'Indirimsiz'
            when discount > 0 and discount <= 10
                then 'Dusuk Indirim (%1 - %10)'
            when discount > 10
                then 'Yuksek Indirim (%10 Üstü)'
            else 'Diger'
        end as indirim_grubu
    from sales
)

select
    indirim_grubu,
    category,
    count(urun_id) as toplam_islem_sayisi,
    sum(units_sold) as toplam_satilan_urun_adedi,
    round(avg(price), 2) as ortalama_fiyat,
    round(sum(toplam_ciro), 2) as toplam_ciro
from indirim_karsilastirma
group by 1, 2
order by toplam_ciro desc