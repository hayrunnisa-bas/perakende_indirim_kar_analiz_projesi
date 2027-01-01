{{ config(materialized='table') }}

with satis as (
    select * from {{ ref('stg_perakende') }}
),

hesap as (
    select
        *,
        miktar * birim_fiyat * (1 - indirim_orani) as net_ciro,
        miktar * birim_maliyet as toplam_maliyet,
        case
            when indirim_orani = 0 then '1-Indirimsiz'
            when indirim_orani <= 0.10 then '2-Dusuk (%1-%10)'
            when indirim_orani <= 0.20 then '3-Orta (%11-%20)'
            else '4-Yuksek (%20+)'
        end as indirim_grubu
    from satis
)

select
    indirim_grubu,
    kategori,
    count(*) as siparis_sayisi,
    sum(miktar) as toplam_adet,
    round(sum(net_ciro), 2) as net_ciro,
    round(sum(net_ciro - toplam_maliyet), 2) as toplam_kar,
    round(
        100.0 * sum(net_ciro - toplam_maliyet)
        / nullif(sum(net_ciro), 0), 2
    ) as kar_marji_yuzde
from hesap
group by 1, 2
order by 1, 2