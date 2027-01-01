with kaynak as (
    select * from {{ ref('perakende_satis') }}
)

select
    "SiparisID" as siparis_id,
    cast("Tarih" as date) as tarih,
    "Musteri_ID" as musteri_id,
    "Sehir" as sehir,
    "Bolge" as bolge,
    "Kanal" as kanal,
    "Kategori" as kategori,
    "Urun" as urun,
    cast("Miktar" as integer) as miktar,
    cast("BirimFiyat" as double) as birim_fiyat,
    cast("Maliyet" as double) as birim_maliyet,
    cast("IndirimOrani" as double) as indirim_orani
from kaynak
where cast("Miktar" as integer) > 0