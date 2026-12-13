# NovaStore E-Ticaret Veri Yönetim Sistemi

NovaStore adlı bir e-ticaret sitesi için hazırlanmış ilişkisel veri tabanı projesi. Ürünler, müşteriler ve siparişler SQL Server üzerinde tutulur; yönetim için gereken raporlar SQL sorgularıyla hazırlanmıştır. Proje, 5 günlük Veri Tabanı ve SQL eğitiminin bitirme projesidir.

## Kullanılan Araçlar

- Microsoft SQL Server 2022 (macOS üzerinde Docker container içinde)
- Visual Studio Code + SQL Server (mssql) eklentisi

## Veri Tabanı Yapısı

![İlişki diyagramı](TuanaKaya_NovaStore_Proje.png)

| Tablo | Açıklama |
|---|---|
| Categories | Ürün kategorileri |
| Products | Ürünler; fiyat, stok ve kategori bilgisi |
| Customers | Müşteriler; ad soyad, şehir, benzersiz e-posta |
| Orders | Siparişler; tarih ve toplam tutar |
| OrderDetails | Orders ile Products arasındaki ara tablo; sipariş edilen ürün ve adet |

Veri tabanı `Turkish_CI_AS` collation ile oluşturulur, böylece Türkçe karakterler doğru saklanır.

## İçerik

1. **Tasarım (DDL):** Veri tabanı ve 5 tablonun oluşturulması (PK, FK, UNIQUE, DEFAULT)
2. **Veri girişi (DML):** 5 kategori, 12 ürün, 6 müşteri, 10 sipariş, 19 sipariş detayı
3. **Sorgular:**
   - Stoğu 20'den az olan ürünler (`WHERE`, `ORDER BY`)
   - Müşteri – sipariş listesi (`INNER JOIN`)
   - Bir müşterinin aldığı ürünler ve kategorileri (5 tablolu `JOIN`)
   - Kategori başına ürün sayısı (`LEFT JOIN`, `GROUP BY`, `COUNT`)
   - Müşteri başına toplam ciro (`SUM`, `GROUP BY`, `ORDER BY`)
   - Siparişlerin üzerinden geçen gün sayısı (`DATEDIFF`, `GETDATE`)
4. **İleri seviye:** `vw_SiparisOzet` görünümü ve `BACKUP DATABASE` komutu

## Çalıştırma

`TuanaKaya_NovaStore_Proje.sql` dosyasını SQL Server'da (SSMS veya VS Code) açıp baştan sona çalıştırmanız yeterlidir. Dosya, `NovaStoreDB` veri tabanını varsa silip yeniden oluşturur, tabloları kurar, örnek verileri girer ve sorguları çalıştırır.

> Not: Yedekleme komutu yönergeye uygun olarak `C:\Yedek\` yolunu kullanır. Bu klasör Windows'ta önceden oluşturulmalıdır. macOS/Docker ortamında komut `/var/opt/mssql/data/` yoluyla test edilmiştir.

## Dosyalar

| Dosya | Açıklama |
|---|---|
| `TuanaKaya_NovaStore_Proje.sql` | Tüm SQL kodları (tablolar, veriler, sorgular, view, backup) |
| `TuanaKaya_NovaStore_Proje.docx` | Proje raporu: kodlar, ekran görüntüleri ve açıklamalar |
| `TuanaKaya_NovaStore_Proje.png` | Tablolar arası ilişki diyagramı |

## Hazırlayan

Tuana Kaya
