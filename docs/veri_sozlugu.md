# Veri Sözlüğü

## 1. Veri Kaynakları

| Dosya | Açıklama | Kaynak |
|---|---|---|
| data/perakende_satis.csv | 2.000 sipariş kaydı, 2024 yılı | Ders kapsamında sağlanan NovaPerakende verisi |
| data/sales_data.csv | 76.000 satış kaydı, 2022-2024 | [Kaggle - Retail Store Inventory and Demand Forecasting](https://www.kaggle.com/datasets/atomicd/retail-store-inventory-and-demand-forecasting) |

## 2. Satış Verileri ve Model Özellikleri

| Kolon | Veri tipi | Açıklama |
|---|---|---|
| tarih | Date | Satış tarihi |
| magaza_id | Text | Mağaza kimliği |
| urun_id | Text | Ürün kimliği |
| category | Text | Ürün kategorisi |
| region | Text | Satış bölgesi |
| seasonality | Text | Mevsim |
| weather_condition | Text | Hava durumu |
| price | Double | Birim fiyat |
| discount | Double | İndirim yüzdesi (0-25) |
| promotion | Integer | Promosyon durumu (0/1) |
| competitor_pricing | Double | Rakip ürün fiyatı |
| fiyat_farki | Double | Ürün fiyatı ile rakip fiyatı arasındaki fark |
| inventory_level | Integer | Stok seviyesi |
| epidemic | Integer | Salgın durumu (0/1) |
| units_ordered | Integer | Sipariş edilen ürün adedi |
| demand | Integer | Ürün talebi |
| ay | Integer | Satışın gerçekleştiği ay |
| haftanin_gunu | Integer | Haftanın günü (0=Pazar) |
| units_sold | Integer | Satılan ürün adedi ve modelin hedef değişkeni |

Demand ve units_ordered değişkenleri veri sızıntısını önlemek amacıyla model özellik tablosuna dahil edilmemiştir.

## 3. NovaPerakende Staging Tablosu

| Kolon | Veri tipi | Açıklama |
|---|---|---|
| siparis_id | Text | Sipariş kimliği |
| tarih | Date | Sipariş tarihi |
| musteri_id | Text | Müşteri kodu |
| sehir | Text | Satışın gerçekleştiği şehir |
| bolge | Text | Coğrafi bölge |
| kanal | Text | Satış kanalı |
| kategori | Text | Ürün kategorisi |
| urun | Text | Ürün adı |
| miktar | Integer | Satılan ürün miktarı |
| birim_fiyat | Double | Ürün birim fiyatı |
| birim_maliyet | Double | Ürün birim maliyeti |
| indirim_orani | Double | Ondalık indirim oranı (0-0.40) |

## 4. NovaPerakende Kâr Analizi

| Kolon | Veri tipi | Açıklama |
|---|---|---|
| indirim_grubu | Text | İndirim oranına göre oluşturulan grup |
| kategori | Text | Ürün kategorisi |
| siparis_sayisi | Integer | Sipariş kayıtlarının sayısı |
| toplam_adet | Integer | Toplam satılan ürün miktarı |
| net_ciro | Double | İndirim sonrası toplam satış geliri |
| toplam_kar | Double | Net ciro eksi toplam maliyet |
| kar_marji_yuzde | Double | Toplam kârın net ciroya oranı (%) |

## 5. Vize İndirim Analizi Tablosu

| Kolon | Veri tipi | Açıklama |
|---|---|---|
| indirim_grubu | Text | İndirim oranı grubu |
| category | Text | Ürün kategorisi |
| toplam_islem_sayisi | Integer | Toplam işlem kaydı |
| toplam_satilan_urun_adedi | Integer | Toplam satılan ürün adedi |
| ortalama_fiyat | Double | Ortalama ürün fiyatı |
| toplam_ciro | Double | Satılan adet ile fiyat çarpımının toplamı |

## 6. Veri Kalitesi

- 2 staging modeli ve 3 mart tablosu oluşturulmuştur.
- Toplam 15 veri kalitesi testi çalıştırılmıştır.
- Tüm testler başarıyla tamamlanmıştır.
- Model özellik tablosu 76.000 kayıt içermektedir.
- Model eğitiminde müşteri kimliği kullanılmamaktadır.