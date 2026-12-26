# Hancı

Ev kiralama sitesi. PHP + MySQL.

## Kurulum

1. Klasörü `htdocs` içine at (XAMPP).
2. phpMyAdmin'de `database.sql` dosyasını içe aktar. `hanci` veritabanını kendisi oluşturuyor.
3. Şifre farklıysa `db.php` içindeki kullanıcı adı / şifreyi değiştir.
4. Tarayıcıda `http://localhost/hanci` aç.

`uploads` klasörüne yazma izni olmalı (ilan resimleri oraya kaydediliyor).

## Hazır hesaplar

Hepsinin şifresi `hanci123`

- misafir@hanci.test (misafir)
- ayse@hanci.test (ev sahibi)
- mehmet@hanci.test (ev sahibi)
- elif@hanci.test (ev sahibi)

## Sayfalar

- index.php - ilanlar, arama, kategoriler
- ilan.php - ilan detayı, rezervasyon, yorumlar, favori
- giris.php / kayit.php / cikis.php
- rezervasyonlarim.php - rezervasyonlar ve iptal
- favoriler.php
- evsahibi.php - ev sahibinin ilanları, gelen rezervasyonları onaylama
- ilan_ekle.php - ilan ekleme / düzenleme, resim yükleme
