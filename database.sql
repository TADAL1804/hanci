SET NAMES utf8mb4;
CREATE DATABASE IF NOT EXISTS hanci CHARACTER SET utf8mb4 COLLATE utf8mb4_turkish_ci;
USE hanci;

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(80) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role VARCHAR(10) NOT NULL DEFAULT 'misafir',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE listings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    host_id INT NOT NULL,
    title VARCHAR(120) NOT NULL,
    description TEXT NOT NULL,
    category VARCHAR(20) NOT NULL,
    city VARCHAR(100) NOT NULL,
    price INT NOT NULL,
    cleaning_fee INT NOT NULL DEFAULT 0,
    max_guests INT NOT NULL DEFAULT 1,
    bedrooms INT NOT NULL DEFAULT 1,
    bathrooms INT NOT NULL DEFAULT 1,
    amenities VARCHAR(255) NOT NULL DEFAULT '',
    instant_book TINYINT NOT NULL DEFAULT 0,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (host_id) REFERENCES users(id) ON DELETE CASCADE
);

CREATE TABLE images (
    id INT AUTO_INCREMENT PRIMARY KEY,
    listing_id INT NOT NULL,
    path VARCHAR(500) NOT NULL,
    FOREIGN KEY (listing_id) REFERENCES listings(id) ON DELETE CASCADE
);

CREATE TABLE bookings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    listing_id INT NOT NULL,
    user_id INT NOT NULL,
    check_in DATE NOT NULL,
    check_out DATE NOT NULL,
    guests INT NOT NULL DEFAULT 1,
    total INT NOT NULL,
    payment_method VARCHAR(20) NOT NULL DEFAULT 'kart',
    status VARCHAR(15) NOT NULL DEFAULT 'beklemede',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (listing_id) REFERENCES listings(id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

CREATE TABLE reviews (
    id INT AUTO_INCREMENT PRIMARY KEY,
    listing_id INT NOT NULL,
    user_id INT NOT NULL,
    rating INT NOT NULL,
    comment TEXT NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (listing_id) REFERENCES listings(id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

CREATE TABLE favorites (
    user_id INT NOT NULL,
    listing_id INT NOT NULL,
    PRIMARY KEY (user_id, listing_id),
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (listing_id) REFERENCES listings(id) ON DELETE CASCADE
);

INSERT INTO users (id, name, email, password, role, created_at) VALUES
('1', 'Ayşe Yılmaz', 'ayse@hanci.test', '$2y$10$MrWsEUn3/TmEcXFspFpP.u18hfLBTljDSBjlcYlhiYZfvsh5vf3EC', 'evsahibi', '2026-12-24 08:43:01'),
('2', 'Mehmet Demir', 'mehmet@hanci.test', '$2y$10$MrWsEUn3/TmEcXFspFpP.u18hfLBTljDSBjlcYlhiYZfvsh5vf3EC', 'evsahibi', '2026-12-24 08:43:01'),
('3', 'Elif Kaya', 'elif@hanci.test', '$2y$10$MrWsEUn3/TmEcXFspFpP.u18hfLBTljDSBjlcYlhiYZfvsh5vf3EC', 'evsahibi', '2026-12-24 08:43:01'),
('4', 'Hakan Çelik', 'hakan@hanci.test', '$2y$10$MrWsEUn3/TmEcXFspFpP.u18hfLBTljDSBjlcYlhiYZfvsh5vf3EC', 'evsahibi', '2026-12-24 08:43:01'),
('5', 'Fatma Yıldız', 'fatma@hanci.test', '$2y$10$MrWsEUn3/TmEcXFspFpP.u18hfLBTljDSBjlcYlhiYZfvsh5vf3EC', 'evsahibi', '2026-12-24 08:43:01'),
('6', 'Emre Aksoy', 'emre@hanci.test', '$2y$10$MrWsEUn3/TmEcXFspFpP.u18hfLBTljDSBjlcYlhiYZfvsh5vf3EC', 'evsahibi', '2026-12-24 08:43:01'),
('7', 'Can Öztürk', 'misafir@hanci.test', '$2y$10$MrWsEUn3/TmEcXFspFpP.u18hfLBTljDSBjlcYlhiYZfvsh5vf3EC', 'misafir', '2026-12-24 08:43:01'),
('8', 'Zeynep Arslan', 'zeynep@hanci.test', '$2y$10$MrWsEUn3/TmEcXFspFpP.u18hfLBTljDSBjlcYlhiYZfvsh5vf3EC', 'misafir', '2026-12-24 08:43:02'),
('9', 'Burak Şahin', 'burak@hanci.test', '$2y$10$MrWsEUn3/TmEcXFspFpP.u18hfLBTljDSBjlcYlhiYZfvsh5vf3EC', 'misafir', '2026-12-24 08:43:02'),
('10', 'Deniz Aydın', 'deniz@hanci.test', '$2y$10$MrWsEUn3/TmEcXFspFpP.u18hfLBTljDSBjlcYlhiYZfvsh5vf3EC', 'misafir', '2026-12-24 08:43:02'),
('11', 'Selin Koç', 'selin@hanci.test', '$2y$10$MrWsEUn3/TmEcXFspFpP.u18hfLBTljDSBjlcYlhiYZfvsh5vf3EC', 'misafir', '2026-12-24 08:43:02');

INSERT INTO listings (id, host_id, title, description, category, city, price, cleaning_fee, max_guests, bedrooms, bathrooms, amenities, instant_book, created_at) VALUES
('1', '1', 'Peri bacalarına bakan mağara süit', 'Yüzyıllık volkanik kayaya oyulmuş bu süitte sabahları terasınızdan balonların yükselişini izleyin.

Oda; doğal taş duvarları, el dokuması kilimleri ve yerden ısıtmalı banyosuyla hem otantik hem de konforlu. Göreme Açık Hava Müzesi''ne 10 dakikalık yürüme mesafesinde. Ev yapımı serpme kahvaltı fiyata dahildir.', 'tarihi', 'Göreme, Nevşehir', '3200', '400', '2', '1', '1', 'wifi,kahvalti,klima,otopark', '1', '2025-03-24 08:43:02'),
('2', '1', 'Uçhisar''da teraslı taş konak', 'Uçhisar Kalesi''nin eteklerinde restore edilmiş 1890 yapımı taş konak. İki yatak odası, şömineli oturma alanı ve Güvercinlik Vadisi''ne bakan geniş teras.

Aileler ve arkadaş grupları için ideal. Tam donanımlı mutfakta kendi yemeğinizi hazırlayabilir, akşamları terasta gün batımının tadını çıkarabilirsiniz.', 'tasev', 'Uçhisar, Nevşehir', '4500', '600', '4', '2', '2', 'wifi,mutfak,somine,bahce,otopark,calisma', '0', '2025-03-31 08:43:02'),
('3', '2', 'Bodrum''da sonsuzluk havuzlu villa', 'Yalıkavak koylarına hâkim, sonsuzluk havuzlu modern villa. Dört süit yatak odası, açık plan yaşam alanı ve gün batımına bakan geniş bahçe.

Marina ve plajlar 5 dakika uzaklıkta. Talep halinde özel şef ve tekne turu organizasyonu yapılabilir.', 'villa', 'Bodrum, Muğla', '12500', '1500', '8', '4', '4', 'wifi,havuz,manzara,klima,mutfak,otopark,mangal,camasir,tv', '1', '2025-04-07 08:43:02'),
('4', '2', 'Kaş''ta deniz manzaralı butik daire', 'Kaş merkezine yürüme mesafesinde, Meis Adası manzaralı balkonu olan aydınlık daire. Sabah kahvenizi denize karşı içip gün boyu dalış noktalarını keşfedin.

Hızlı internet ve çalışma masası sayesinde uzaktan çalışanlar için de harika bir seçenek.', 'sahil', 'Kaş, Antalya', '3800', '350', '3', '1', '1', 'wifi,manzara,klima,mutfak,calisma', '0', '2025-04-14 08:43:02'),
('5', '3', 'Alaçatı''da bahçeli taş ev', 'Alaçatı''nın taş sokaklarında, begonvillerle çevrili avlusu olan iki katlı geleneksel ev. Hacı Memiş Mahallesi''ne ve butik kafelere birkaç adım.

Rüzgar sörfü yapmak isteyenler için Alaçatı Limanı 5 dakika. Evcil dostlarınızı da getirebilirsiniz.', 'tasev', 'Alaçatı, İzmir', '5200', '500', '5', '2', '2', 'wifi,bahce,mutfak,klima,mangal,evcil', '1', '2025-04-21 08:43:02'),
('6', '3', 'Galata''da tarihi binada loft', 'Galata Kulesi''nin hemen yanında, 19. yüzyıldan kalma bir Levanten binasında yüksek tavanlı loft. Tuğla duvarlar, ahşap kirişler ve Haliç manzarası.

İstiklal Caddesi, Karaköy ve tramvay durağı yürüme mesafesinde.', 'sehir', 'Beyoğlu, İstanbul', '2900', '300', '2', '1', '1', 'wifi,klima,mutfak,tv,calisma,camasir', '0', '2025-04-28 08:43:02'),
('7', '2', 'Uzungöl''de ahşap dağ evi', 'Göl manzaralı yamaçta, tamamen ahşaptan yapılmış üç yatak odalı dağ evi. Sisli sabahlar, şömine başında akşamlar ve yayla yürüyüşleri.

Uzungöl merkezine araçla 5 dakika. Kış aylarında zincir gerekebilir.', 'dag', 'Uzungöl, Trabzon', '3500', '400', '6', '3', '2', 'wifi,somine,mutfak,otopark,mangal,bahce', '0', '2025-05-05 08:43:02'),
('8', '1', 'Sapanca''da göl kenarı jakuzili bungalov', 'İstanbul''a 1,5 saat mesafede, orman içinde romantik bir kaçamak. Cam tavanlı yatak odasından yıldızları izleyin, açık hava jakuzisinde rahatlayın.

Sepet kahvaltı her sabah kapınıza bırakılır.', 'bungalov', 'Sapanca, Sakarya', '2700', '250', '2', '1', '1', 'wifi,jakuzi,somine,kahvalti,otopark,bahce', '1', '2025-05-12 08:43:02'),
('9', '3', 'Kabak Koyu''nda doğa evi', 'Likya Yolu üzerinde, çam ağaçları arasında sade ama huzurlu bir doğa evi. Elektrik güneş panelinden, su kaynaktan gelir.

Koya 15 dakikalık patika yürüyüşüyle inilir. Dijital detoks arayanlar için.', 'doga', 'Fethiye, Muğla', '2400', '200', '2', '1', '1', 'kahvalti,bahce,manzara,evcil', '0', '2025-05-19 08:43:02'),
('10', '2', 'Kalkan''da özel havuzlu villa', 'Kalkan Koyu''na nazır, tamamen özel havuzlu ve korunaklı bahçeli villa. Akdeniz''in turkuaz suları her odadan görünür.

Kaputaş Plajı 15 dakika, Kalkan çarşısı 5 dakika.', 'villa', 'Kalkan, Antalya', '9800', '1200', '6', '3', '3', 'wifi,havuz,manzara,klima,mutfak,mangal,tv,camasir', '1', '2025-05-26 08:43:02'),
('11', '3', 'Cunda''da restore Rum evi', 'Cunda Adası''nın arka sokaklarında, özenle restore edilmiş 150 yıllık Rum evi. Yüksek tavanlar, orijinal karo zeminler ve limon ağaçlı avlu.

Sahildeki meyhanelere ve Taksiyarhis Kilisesi''ne yürüme mesafesinde.', 'tarihi', 'Ayvalık, Balıkesir', '3300', '300', '4', '2', '1', 'wifi,mutfak,bahce,klima', '0', '2025-06-02 08:43:02'),
('12', '1', 'Bozcaada''da bağ evi', 'Ada''nın üzüm bağları arasında, rüzgârgülü manzaralı taş bağ evi. Sabahları bağ kahvaltısı, akşamları Polente Feneri''nde gün batımı.

Ayazma Plajı''na araçla 10 dakika.', 'doga', 'Bozcaada, Çanakkale', '3900', '350', '4', '2', '1', 'wifi,bahce,mutfak,kahvalti,otopark', '0', '2025-06-09 08:43:02'),
('13', '3', 'Moda''da aydınlık deniz manzaralı daire', 'Moda sahiline 3 dakika, Kadıköy çarşısına 10 dakika. Geniş pencereleri ve Marmara manzarasıyla gün boyu ışık alan daire.

Vapur iskelesi yakın; Avrupa yakasına ulaşım çok kolay.', 'sehir', 'Kadıköy, İstanbul', '2200', '250', '3', '1', '1', 'wifi,manzara,mutfak,calisma,camasir,tv', '1', '2025-06-16 08:43:02'),
('14', '2', 'Abant''ta orman içinde kulübe', 'Abant Gölü''ne 2 km mesafede, çam ormanının içinde sıcacık ahşap kulübe. Kışın kar manzarası, yazın serin yayla havası.

Göl çevresinde bisiklet ve at turu imkânı.', 'dag', 'Abant, Bolu', '2600', '250', '4', '2', '1', 'somine,mutfak,otopark,mangal,evcil,bahce', '1', '2025-06-23 08:43:02'),
('15', '4', 'Seyhan Nehri manzaralı modern daire', 'Şehri keşfetmek için konumu ve konforuyla ideal, modern bir daire. Taşköprü ve Sabancı Merkez Camii yürüme mesafesinde, meşhur kebapçıların tam ortasında.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'sehir', 'Seyhan, Adana', '1800', '200', '3', '1', '1', 'wifi,klima,mutfak,calisma,tv,camasir', '1', '2025-06-30 08:43:02'),
('16', '5', 'Nemrut Dağı yolunda taş pansiyon', 'Şehrin gürültüsünden uzak, bahçesinde sabah kahvesi içebileceğiniz bir doğa evi. Nemrut Dağı''nda gün doğumunu izlemek için ideal başlangıç noktası.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'doga', 'Kahta, Adıyaman', '1500', '200', '4', '2', '1', 'bahce,mangal,otopark,evcil,kahvalti', '0', '2025-07-07 08:43:02'),
('17', '6', 'Gazlıgöl''de termal havuzlu bungalov', 'Çiftler için tasarlanmış, huzurlu ve romantik bir bungalov. Kendi termal suyunuzla dolan özel havuzda dinlenme keyfi.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'bungalov', 'Gazlıgöl, Afyonkarahisar', '2600', '300', '2', '1', '1', 'wifi,jakuzi,kahvalti,otopark,bahce', '1', '2025-07-14 08:43:02'),
('18', '1', 'İshak Paşa Sarayı manzaralı ev', 'Yörenin dokusunu yansıtan, özenle restore edilmiş tarihi bir ev. Ağrı Dağı ve tarihi İshak Paşa Sarayı aynı pencereden görünüyor.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'tarihi', 'Doğubayazıt, Ağrı', '1400', '150', '4', '2', '1', 'wifi,kahvalti,bahce,mutfak', '0', '2025-07-21 08:43:02'),
('19', '2', 'Ihlara Vadisi yakınında taş ev', 'Kalın taş duvarlarıyla yazın serin, kışın sıcak geleneksel bir ev. Ihlara Vadisi yürüyüş parkuruna yalnızca 15 dakika uzaklıkta.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'tasev', 'Güzelyurt, Aksaray', '1900', '250', '5', '2', '2', 'wifi,bahce,mutfak,somine,otopark', '1', '2025-07-28 08:43:02'),
('20', '3', 'Yeşilırmak kıyısında cumbalı Amasya evi', 'Yörenin dokusunu yansıtan, özenle restore edilmiş tarihi bir ev. Kral kaya mezarlarına bakan, restore edilmiş cumbalı bir konak.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'tarihi', 'Amasya', '2300', '300', '4', '2', '1', 'wifi,kahvalti,bahce,mutfak', '0', '2025-08-04 08:43:02'),
('21', '4', 'Kızılay''a yakın şık daire', 'Şehri keşfetmek için konumu ve konforuyla ideal, modern bir daire. Metroya 3 dakika, Tunalı Hilmi Caddesi''ne yürüme mesafesinde.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'sehir', 'Çankaya, Ankara', '2100', '250', '3', '1', '1', 'wifi,klima,mutfak,calisma,tv,camasir', '1', '2025-08-11 08:43:02'),
('22', '5', 'Çıldır Gölü kıyısında ahşap ev', 'Doğanın içinde, şömine başında sıcak akşamlar geçirebileceğiniz bir dağ evi. Kışın donan gölde atlı kızak turu yapabileceğiniz eşsiz bir konum.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'dag', 'Çıldır, Ardahan', '1500', '200', '6', '3', '2', 'somine,mutfak,otopark,mangal,bahce', '0', '2025-08-18 08:43:02'),
('23', '6', 'Karagöl yakınında yayla evi', 'Doğanın içinde, şömine başında sıcak akşamlar geçirebileceğiniz bir dağ evi. Karagöl-Sahara Milli Parkı''nın yemyeşil ormanları içinde.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'dag', 'Şavşat, Artvin', '1700', '200', '6', '3', '2', 'somine,mutfak,otopark,mangal,bahce', '1', '2025-08-25 08:43:02'),
('24', '1', 'Kuşadası''nda denize sıfır daire', 'Deniz havasını içinize çekeceğiniz, aydınlık ve ferah bir sahil evi. Plaja adım mesafesinde; Efes Antik Kenti''ne 20 dakika.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'sahil', 'Kuşadası, Aydın', '3000', '350', '4', '2', '1', 'wifi,manzara,klima,mutfak,camasir', '0', '2025-09-01 08:43:02'),
('25', '2', 'Amasra''da kale içi deniz manzaralı ev', 'Deniz havasını içinize çekeceğiniz, aydınlık ve ferah bir sahil evi. Tarihi kale surlarının içinde, balık restoranlarına yürüme mesafesinde.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'sahil', 'Amasra, Bartın', '2500', '300', '4', '2', '1', 'wifi,manzara,klima,mutfak,camasir', '1', '2025-09-08 08:43:02'),
('26', '3', 'Hasankeyf yakınında taş ev', 'Yörenin dokusunu yansıtan, özenle restore edilmiş tarihi bir ev. Dicle vadisinde, binlerce yıllık tarihin içinde sakin bir kaçamak.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'tarihi', 'Hasankeyf, Batman', '1300', '150', '4', '2', '1', 'wifi,kahvalti,bahce,mutfak', '0', '2025-09-15 08:43:02'),
('27', '4', 'Bayburt Kalesi eteğinde konuk evi', 'Yörenin dokusunu yansıtan, özenle restore edilmiş tarihi bir ev. Çoruh Nehri kıyısında, kale manzaralı huzurlu bir konaklama.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'tarihi', 'Bayburt', '1200', '150', '4', '2', '1', 'wifi,kahvalti,bahce,mutfak', '1', '2025-09-22 08:43:02'),
('28', '5', 'Osmaneli''nde tarihi Osmanlı evi', 'Kalın taş duvarlarıyla yazın serin, kışın sıcak geleneksel bir ev. Osmanlı''nın kuruluş topraklarında, ahşap tavanlı geleneksel bir ev.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'tasev', 'Osmaneli, Bilecik', '1600', '200', '5', '2', '2', 'wifi,bahce,mutfak,somine,otopark', '0', '2025-09-29 08:43:02'),
('29', '6', 'Yüzen adalar yakınında dağ evi', 'Doğanın içinde, şömine başında sıcak akşamlar geçirebileceğiniz bir dağ evi. Hamurpet Gölü''nün yüzen adalarını keşfetmek için en yakın konaklama.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'dag', 'Solhan, Bingöl', '1300', '150', '6', '3', '2', 'somine,mutfak,otopark,mangal,bahce', '1', '2025-10-06 08:43:02'),
('30', '1', 'Ahlat''ta Van Gölü manzaralı ev', 'Yörenin dokusunu yansıtan, özenle restore edilmiş tarihi bir ev. Selçuklu Meydan Mezarlığı''na yakın, göl manzaralı bahçeli ev.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'tarihi', 'Ahlat, Bitlis', '1400', '150', '4', '2', '1', 'wifi,kahvalti,bahce,mutfak', '0', '2025-10-13 08:43:02'),
('31', '2', 'Salda Gölü yakınında bungalov', 'Çiftler için tasarlanmış, huzurlu ve romantik bir bungalov. Turkuaz sulu Salda Gölü''nün beyaz kumsallarına birkaç dakika.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'bungalov', 'Yeşilova, Burdur', '2800', '350', '2', '1', '1', 'wifi,jakuzi,kahvalti,otopark,bahce', '1', '2025-10-20 08:43:02'),
('32', '3', 'Cumalıkızık''ta 700 yıllık köy evi', 'Yörenin dokusunu yansıtan, özenle restore edilmiş tarihi bir ev. UNESCO listesindeki Osmanlı köyünde, köy kahvaltısıyla birlikte.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'tarihi', 'Cumalıkızık, Bursa', '2200', '250', '4', '2', '1', 'wifi,kahvalti,bahce,mutfak', '0', '2025-10-27 08:43:02'),
('33', '4', 'Ilgaz Dağı''nda şömineli kayak evi', 'Doğanın içinde, şömine başında sıcak akşamlar geçirebileceğiniz bir dağ evi. Ilgaz Kayak Merkezi''ne yalnızca 5 dakika uzaklıkta.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'dag', 'Ilgaz, Çankırı', '2400', '300', '6', '3', '2', 'somine,mutfak,otopark,mangal,bahce', '1', '2025-11-03 08:43:02'),
('34', '5', 'Hattuşa yakınında köy evi', 'Yörenin dokusunu yansıtan, özenle restore edilmiş tarihi bir ev. Hitit başkenti Hattuşa''yı keşfetmek için ideal bir üs.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'tarihi', 'Boğazkale, Çorum', '1300', '150', '4', '2', '1', 'wifi,kahvalti,bahce,mutfak', '0', '2025-11-10 08:43:02'),
('35', '6', 'Pamukkale travertenlerine yakın termal ev', 'Çiftler için tasarlanmış, huzurlu ve romantik bir bungalov. Travertenlere ve Hierapolis Antik Kenti''ne yürüme mesafesinde.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'bungalov', 'Pamukkale, Denizli', '2400', '300', '2', '1', '1', 'wifi,jakuzi,kahvalti,otopark,bahce', '1', '2025-11-17 08:43:02'),
('36', '1', 'Sur içinde avlulu taş konak', 'Yörenin dokusunu yansıtan, özenle restore edilmiş tarihi bir ev. Hasan Paşa Hanı''ndaki meşhur kahvaltıya 5 dakika yürüme.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'tarihi', 'Sur, Diyarbakır', '1800', '200', '4', '2', '1', 'wifi,kahvalti,bahce,mutfak', '0', '2025-11-24 08:43:02'),
('37', '2', 'Akçakoca''da fındık bahçeli deniz evi', 'Deniz havasını içinize çekeceğiniz, aydınlık ve ferah bir sahil evi. Fındık bahçeleri arasında, Karadeniz manzaralı bir ev.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'sahil', 'Akçakoca, Düzce', '2000', '250', '4', '2', '1', 'wifi,manzara,klima,mutfak,camasir', '1', '2025-12-01 08:43:02'),
('38', '3', 'Selimiye manzaralı Kaleiçi evi', 'Yörenin dokusunu yansıtan, özenle restore edilmiş tarihi bir ev. Selimiye Camii''nin silüetine bakan, tarihi sokaklarda bir ev.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'tarihi', 'Kaleiçi, Edirne', '2000', '250', '4', '2', '1', 'wifi,kahvalti,bahce,mutfak', '0', '2025-12-08 08:43:02'),
('39', '4', 'Harput''ta tarihi konak', 'Yörenin dokusunu yansıtan, özenle restore edilmiş tarihi bir ev. Harput Kalesi''ne yakın; Hazar Gölü''ne 30 dakika.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'tarihi', 'Harput, Elazığ', '1400', '150', '4', '2', '1', 'wifi,kahvalti,bahce,mutfak', '1', '2025-12-15 08:43:02'),
('40', '5', 'Kemaliye''de Taş Yol''a yakın ahşap konak', 'Yörenin dokusunu yansıtan, özenle restore edilmiş tarihi bir ev. Karanlık Kanyon ve Taş Yol''a yakın, geleneksel ahşap bir konak.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'tarihi', 'Kemaliye, Erzincan', '1600', '200', '4', '2', '1', 'wifi,kahvalti,bahce,mutfak', '0', '2025-12-22 08:43:02'),
('41', '6', 'Palandöken''de kayak evi', 'Doğanın içinde, şömine başında sıcak akşamlar geçirebileceğiniz bir dağ evi. Pistlere yakın; kayak sonrası şömine başında sıcak bir akşam.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'dag', 'Palandöken, Erzurum', '2600', '300', '6', '3', '2', 'somine,mutfak,otopark,mangal,bahce', '1', '2025-12-29 08:43:02'),
('42', '1', 'Odunpazarı''nda renkli tarihi ev', 'Yörenin dokusunu yansıtan, özenle restore edilmiş tarihi bir ev. Odunpazarı Modern Müze ve Porsuk kıyısına yürüme mesafesinde.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'tarihi', 'Odunpazarı, Eskişehir', '2000', '250', '4', '2', '1', 'wifi,kahvalti,bahce,mutfak', '0', '2026-01-05 08:43:02'),
('43', '2', 'Bey Mahallesi''nde taş avlulu ev', 'Yörenin dokusunu yansıtan, özenle restore edilmiş tarihi bir ev. Zeugma Mozaik Müzesi ve tarihi çarşılara yakın, gastronomi cenneti.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'tarihi', 'Şahinbey, Gaziantep', '1900', '250', '4', '2', '1', 'wifi,kahvalti,bahce,mutfak', '1', '2026-01-12 08:43:02'),
('44', '3', 'Kümbet Yaylası''nda ahşap yayla evi', 'Doğanın içinde, şömine başında sıcak akşamlar geçirebileceğiniz bir dağ evi. Bulutların üzerinde, yayla şenliklerinin yapıldığı Kümbet''te.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'dag', 'Dereli, Giresun', '1600', '200', '6', '3', '2', 'somine,mutfak,otopark,mangal,bahce', '0', '2026-01-19 08:43:02'),
('45', '4', 'Torul''da dere kenarı dağ evi', 'Doğanın içinde, şömine başında sıcak akşamlar geçirebileceğiniz bir dağ evi. Karaca Mağarası''na yakın, dere sesiyle uyanacağınız bir ev.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'dag', 'Torul, Gümüşhane', '1300', '150', '6', '3', '2', 'somine,mutfak,otopark,mangal,bahce', '1', '2026-01-26 08:43:02'),
('46', '5', 'Cilo Dağları manzaralı ev', 'Doğanın içinde, şömine başında sıcak akşamlar geçirebileceğiniz bir dağ evi. Cilo ve Sat dağlarının etkileyici manzarası eşliğinde.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'dag', 'Yüksekova, Hakkari', '1300', '150', '6', '3', '2', 'somine,mutfak,otopark,mangal,bahce', '0', '2026-02-02 08:43:02'),
('47', '6', 'Antakya''da avlulu taş ev', 'Yörenin dokusunu yansıtan, özenle restore edilmiş tarihi bir ev. Künefe ve zengin Hatay mutfağının merkezinde, avlulu geleneksel ev.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'tarihi', 'Antakya, Hatay', '1900', '250', '4', '2', '1', 'wifi,kahvalti,bahce,mutfak', '1', '2026-02-09 08:43:02'),
('48', '1', 'Ağrı Dağı manzaralı bahçeli ev', 'Şehrin gürültüsünden uzak, bahçesinde sabah kahvesi içebileceğiniz bir doğa evi. Kayısı bahçeleri içinde, Ağrı Dağı''na karşı bir konaklama.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'doga', 'Iğdır', '1200', '150', '4', '2', '1', 'bahce,mangal,otopark,evcil,kahvalti', '0', '2026-02-16 08:43:02'),
('49', '2', 'Eğirdir Gölü kıyısında taş ev', 'Kalın taş duvarlarıyla yazın serin, kışın sıcak geleneksel bir ev. Gölün yedi rengini izleyebileceğiniz, Yeşilada''ya yakın taş ev.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'tasev', 'Eğirdir, Isparta', '2000', '250', '5', '2', '2', 'wifi,bahce,mutfak,somine,otopark', '1', '2026-02-23 08:43:02'),
('50', '3', 'Ahır Dağı eteğinde bahçeli ev', 'Şehrin gürültüsünden uzak, bahçesinde sabah kahvesi içebileceğiniz bir doğa evi. Ahır Dağı''nın eteğinde, meşhur Maraş dondurmasına yakın.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'doga', 'Onikişubat, Kahramanmaraş', '1400', '150', '4', '2', '1', 'bahce,mangal,otopark,evcil,kahvalti', '0', '2026-03-02 08:43:02');

INSERT INTO listings (id, host_id, title, description, category, city, price, cleaning_fee, max_guests, bedrooms, bathrooms, amenities, instant_book, created_at) VALUES
('51', '4', 'Safranbolu''da tarihi konak', 'Yörenin dokusunu yansıtan, özenle restore edilmiş tarihi bir ev. UNESCO listesindeki Safranbolu evlerinden birinde konaklayın.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'tarihi', 'Safranbolu, Karabük', '2400', '300', '4', '2', '1', 'wifi,kahvalti,bahce,mutfak', '1', '2026-03-09 08:43:02'),
('52', '5', 'Binbir Kilise yakınında köy evi', 'Yörenin dokusunu yansıtan, özenle restore edilmiş tarihi bir ev. Karadağ''daki Binbir Kilise ören yerine yakın, sakin bir köy evi.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'tarihi', 'Karaman', '1200', '150', '4', '2', '1', 'wifi,kahvalti,bahce,mutfak', '0', '2026-03-16 08:43:02'),
('53', '6', 'Ani Harabeleri''ne yakın Baltık mimarisi ev', 'Yörenin dokusunu yansıtan, özenle restore edilmiş tarihi bir ev. Baltık mimarisiyle yapılmış tarihi bir binada; Ani''ye 45 dakika.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'tarihi', 'Kars', '1500', '200', '4', '2', '1', 'wifi,kahvalti,bahce,mutfak', '1', '2026-03-23 08:43:02'),
('54', '1', 'Ilıca Şelalesi yakınında dağ evi', 'Doğanın içinde, şömine başında sıcak akşamlar geçirebileceğiniz bir dağ evi. Küre Dağları Milli Parkı ve Horma Kanyonu''na yakın.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'dag', 'Pınarbaşı, Kastamonu', '1600', '200', '6', '3', '2', 'somine,mutfak,otopark,mangal,bahce', '0', '2026-03-30 08:43:02'),
('55', '2', 'Talas''ta Erciyes manzaralı taş ev', 'Kalın taş duvarlarıyla yazın serin, kışın sıcak geleneksel bir ev. Erciyes Dağı manzaralı, restore edilmiş tarihi bir taş ev.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'tasev', 'Talas, Kayseri', '2200', '250', '5', '2', '2', 'wifi,bahce,mutfak,somine,otopark', '1', '2026-04-06 08:43:02'),
('56', '3', 'Kırıkkale merkezde ferah daire', 'Şehri keşfetmek için konumu ve konforuyla ideal, modern bir daire. Şehir merkezinde, ulaşımı kolay ve ferah bir daire.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'sehir', 'Kırıkkale', '1200', '150', '3', '1', '1', 'wifi,klima,mutfak,calisma,tv,camasir', '0', '2026-04-13 08:43:02'),
('57', '4', 'İğneada longoz ormanında bungalov', 'Çiftler için tasarlanmış, huzurlu ve romantik bir bungalov. Longoz ormanları ve İğneada sahiline birkaç dakika.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'bungalov', 'Demirköy, Kırklareli', '2200', '250', '2', '1', '1', 'wifi,jakuzi,kahvalti,otopark,bahce', '1', '2026-04-20 08:43:02'),
('58', '5', 'Terme Kaplıcaları''na yakın termal ev', 'Çiftler için tasarlanmış, huzurlu ve romantik bir bungalov. Şifalı termal sulara yakın, dinlendirici bir hafta sonu evi.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'bungalov', 'Kırşehir', '1400', '150', '2', '1', '1', 'wifi,jakuzi,kahvalti,otopark,bahce', '0', '2026-04-27 08:43:02'),
('59', '6', 'Kilis''te avlulu taş ev', 'Yörenin dokusunu yansıtan, özenle restore edilmiş tarihi bir ev. Tarihi çarşıya yakın, serin avlulu geleneksel bir taş ev.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'tarihi', 'Kilis', '1100', '150', '4', '2', '1', 'wifi,kahvalti,bahce,mutfak', '1', '2026-05-04 08:43:02'),
('60', '1', 'Kartepe''de orman manzaralı dağ evi', 'Doğanın içinde, şömine başında sıcak akşamlar geçirebileceğiniz bir dağ evi. İstanbul''a yakın; kayak merkezine ve Maşukiye''ye kısa mesafe.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'dag', 'Kartepe, Kocaeli', '2700', '300', '6', '3', '2', 'somine,mutfak,otopark,mangal,bahce', '0', '2026-05-11 08:43:02'),
('61', '2', 'Mevlana Müzesi''ne yakın daire', 'Şehri keşfetmek için konumu ve konforuyla ideal, modern bir daire. Mevlana Müzesi ve tarihi çarşıya yürüme mesafesinde.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'sehir', 'Karatay, Konya', '1800', '200', '3', '1', '1', 'wifi,klima,mutfak,calisma,tv,camasir', '1', '2026-05-18 08:43:02'),
('62', '3', 'Aizanoi Antik Kenti yakınında köy evi', 'Yörenin dokusunu yansıtan, özenle restore edilmiş tarihi bir ev. Zeus Tapınağı''nın bulunduğu Aizanoi antik kentine yürüme mesafesinde.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'tarihi', 'Çavdarhisar, Kütahya', '1300', '150', '4', '2', '1', 'wifi,kahvalti,bahce,mutfak', '0', '2026-05-25 08:43:02'),
('63', '4', 'Kayısı bahçeleri içinde bağ evi', 'Şehrin gürültüsünden uzak, bahçesinde sabah kahvesi içebileceğiniz bir doğa evi. Kayısı bahçelerinin ortasında, mevsiminde ağaçtan kayısı.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'doga', 'Yeşilyurt, Malatya', '1500', '200', '4', '2', '1', 'bahce,mangal,otopark,evcil,kahvalti', '1', '2026-06-01 08:43:02'),
('64', '5', 'Kula''da peri bacaları yakınında taş ev', 'Kalın taş duvarlarıyla yazın serin, kışın sıcak geleneksel bir ev. Kula Jeoparkı''nın volkanik manzarası içinde tarihi bir ev.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'tasev', 'Kula, Manisa', '1600', '200', '5', '2', '2', 'wifi,bahce,mutfak,somine,otopark', '0', '2026-06-08 08:43:02'),
('65', '6', 'Mezopotamya manzaralı taş konak', 'Yörenin dokusunu yansıtan, özenle restore edilmiş tarihi bir ev. Terasından Mezopotamya ovasını izleyebileceğiniz bir konak.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'tarihi', 'Artuklu, Mardin', '2600', '300', '4', '2', '1', 'wifi,kahvalti,bahce,mutfak', '1', '2026-06-15 08:43:02'),
('66', '1', 'Kızkalesi manzaralı sahil evi', 'Deniz havasını içinize çekeceğiniz, aydınlık ve ferah bir sahil evi. Denizin ortasındaki Kızkalesi''ne bakan, plaja sıfır bir ev.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'sahil', 'Erdemli, Mersin', '2400', '300', '4', '2', '1', 'wifi,manzara,klima,mutfak,camasir', '0', '2026-06-22 08:43:02'),
('67', '2', 'Muş Ovası''nda bahçeli ev', 'Şehrin gürültüsünden uzak, bahçesinde sabah kahvesi içebileceğiniz bir doğa evi. Baharda Muş lalelerinin açtığı ovada, sakin bir köy evi.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'doga', 'Muş', '1100', '150', '4', '2', '1', 'bahce,mangal,otopark,evcil,kahvalti', '1', '2026-06-29 08:43:02'),
('68', '3', 'Aladağlar eteğinde dağ evi', 'Doğanın içinde, şömine başında sıcak akşamlar geçirebileceğiniz bir dağ evi. Aladağlar Milli Parkı''nda tırmanış ve trekking için ideal.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'dag', 'Çamardı, Niğde', '1500', '200', '6', '3', '2', 'somine,mutfak,otopark,mangal,bahce', '0', '2026-07-06 08:43:02'),
('69', '4', 'Boztepe manzaralı deniz evi', 'Deniz havasını içinize çekeceğiniz, aydınlık ve ferah bir sahil evi. Teleferikle Boztepe''ye çıkıp şehri ve denizi seyredin.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'sahil', 'Altınordu, Ordu', '2000', '250', '4', '2', '1', 'wifi,manzara,klima,mutfak,camasir', '1', '2026-07-13 08:43:02'),
('70', '5', 'Karatepe yakınında orman evi', 'Şehrin gürültüsünden uzak, bahçesinde sabah kahvesi içebileceğiniz bir doğa evi. Karatepe-Aslantaş Milli Parkı''nın ormanları içinde.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'doga', 'Kadirli, Osmaniye', '1300', '150', '4', '2', '1', 'bahce,mangal,otopark,evcil,kahvalti', '0', '2026-07-20 08:43:02'),
('71', '6', 'Ayder Yaylası''nda ahşap bungalov', 'Çiftler için tasarlanmış, huzurlu ve romantik bir bungalov. Ayder kaplıcalarına ve yayla yürüyüşlerine yakın ahşap bungalov.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'bungalov', 'Çamlıhemşin, Rize', '2600', '300', '2', '1', '1', 'wifi,jakuzi,kahvalti,otopark,bahce', '1', '2026-07-27 08:43:02'),
('72', '1', 'Atakum sahilinde deniz manzaralı daire', 'Deniz havasını içinize çekeceğiniz, aydınlık ve ferah bir sahil evi. Sahil yürüyüş yoluna ve kafelere birkaç adım.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'sahil', 'Atakum, Samsun', '2000', '250', '4', '2', '1', 'wifi,manzara,klima,mutfak,camasir', '0', '2026-08-03 08:43:02'),
('73', '2', 'Tillo''da tarihi taş ev', 'Yörenin dokusunu yansıtan, özenle restore edilmiş tarihi bir ev. Işık olayıyla bilinen Tillo''da, tarihi dokunun içinde.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'tarihi', 'Tillo, Siirt', '1100', '150', '4', '2', '1', 'wifi,kahvalti,bahce,mutfak', '1', '2026-08-10 08:43:02'),
('74', '3', 'Hamsilos Koyu''na yakın sahil evi', 'Deniz havasını içinize çekeceğiniz, aydınlık ve ferah bir sahil evi. Türkiye''nin tek fiyordu Hamsilos Koyu''na birkaç dakika.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'sahil', 'Sinop', '2300', '300', '4', '2', '1', 'wifi,manzara,klima,mutfak,camasir', '0', '2026-08-17 08:43:02'),
('75', '4', 'Divriği Ulu Camii''ne yakın konak', 'Yörenin dokusunu yansıtan, özenle restore edilmiş tarihi bir ev. UNESCO mirası Divriği Ulu Camii ve Darüşşifası''na yakın.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'tarihi', 'Divriği, Sivas', '1300', '150', '4', '2', '1', 'wifi,kahvalti,bahce,mutfak', '1', '2026-08-24 08:43:02'),
('76', '5', 'Balıklıgöl''e yakın taş konak', 'Yörenin dokusunu yansıtan, özenle restore edilmiş tarihi bir ev. Balıklıgöl''e yürüme mesafesinde; Göbeklitepe''ye 20 dakika.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'tarihi', 'Eyyübiye, Şanlıurfa', '1800', '200', '4', '2', '1', 'wifi,kahvalti,bahce,mutfak', '0', '2026-08-31 08:43:02'),
('77', '6', 'Cizre''de Dicle kıyısında ev', 'Yörenin dokusunu yansıtan, özenle restore edilmiş tarihi bir ev. Dicle Nehri kıyısında, tarihi Cizre''yi keşfetmek için.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'tarihi', 'Cizre, Şırnak', '1100', '150', '4', '2', '1', 'wifi,kahvalti,bahce,mutfak', '1', '2026-09-07 08:43:02'),
('78', '1', 'Şarköy''de bağ ve deniz manzaralı ev', 'Deniz havasını içinize çekeceğiniz, aydınlık ve ferah bir sahil evi. Bağ evleri ve şarap rotası üzerinde, Marmara manzaralı.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'sahil', 'Şarköy, Tekirdağ', '2300', '300', '4', '2', '1', 'wifi,manzara,klima,mutfak,camasir', '0', '2026-09-14 08:43:02'),
('79', '2', 'Tokat''ta tarihi konak', 'Yörenin dokusunu yansıtan, özenle restore edilmiş tarihi bir ev. Latifoğlu Konağı ve tarihi Saat Kulesi''ne yakın.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'tarihi', 'Tokat', '1500', '200', '4', '2', '1', 'wifi,kahvalti,bahce,mutfak', '1', '2026-09-21 08:43:02'),
('80', '3', 'Sümela yolunda dere kenarı ev', 'Doğanın içinde, şömine başında sıcak akşamlar geçirebileceğiniz bir dağ evi. Sümela Manastırı''na 15 dakika, Altındere vadisinde.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'dag', 'Maçka, Trabzon', '2100', '250', '6', '3', '2', 'somine,mutfak,otopark,mangal,bahce', '0', '2026-09-28 08:43:02'),
('81', '4', 'Munzur Vadisi''nde dağ evi', 'Şehrin gürültüsünden uzak, bahçesinde sabah kahvesi içebileceğiniz bir doğa evi. Munzur Vadisi Milli Parkı''nın kaynak sularına yakın.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'doga', 'Ovacık, Tunceli', '1400', '150', '4', '2', '1', 'bahce,mangal,otopark,evcil,kahvalti', '1', '2026-10-05 08:43:02'),
('82', '5', 'Ulubey Kanyonu manzaralı köy evi', 'Şehrin gürültüsünden uzak, bahçesinde sabah kahvesi içebileceğiniz bir doğa evi. Dünyanın en uzun kanyonlarından Ulubey Kanyonu''na yakın.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'doga', 'Ulubey, Uşak', '1300', '150', '4', '2', '1', 'bahce,mangal,otopark,evcil,kahvalti', '0', '2026-10-12 08:43:02'),
('83', '6', 'Van Gölü kıyısında göl evi', 'Deniz havasını içinize çekeceğiniz, aydınlık ve ferah bir sahil evi. Göl kıyısında; Akdamar Adası teknelerine kısa mesafe.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'sahil', 'Edremit, Van', '1700', '200', '4', '2', '1', 'wifi,manzara,klima,mutfak,camasir', '1', '2026-10-19 08:43:02'),
('84', '1', 'Termal kaplıcalarına yakın orman evi', 'Çiftler için tasarlanmış, huzurlu ve romantik bir bungalov. Tarihi Termal kaplıcalarına yürüme mesafesinde, orman içinde.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'bungalov', 'Termal, Yalova', '2200', '250', '2', '1', '1', 'wifi,jakuzi,kahvalti,otopark,bahce', '0', '2026-10-26 08:43:02'),
('85', '2', 'Çamlık Milli Parkı''nda ahşap ev', 'Doğanın içinde, şömine başında sıcak akşamlar geçirebileceğiniz bir dağ evi. Türkiye''nin ilk milli parkı Yozgat Çamlığı''nın içinde.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'dag', 'Yozgat', '1300', '150', '6', '3', '2', 'somine,mutfak,otopark,mangal,bahce', '1', '2026-11-02 08:43:02'),
('86', '3', 'Ereğli''de deniz manzaralı daire', 'Deniz havasını içinize çekeceğiniz, aydınlık ve ferah bir sahil evi. Cehennemağzı Mağaraları ve sahile yakın, deniz manzaralı.

Ev sahibi, bölgede gezilecek yerler ve yöresel lezzetler için önerilerini memnuniyetle paylaşır. Giriş saati 14:00, çıkış saati 11:00''dir.', 'sahil', 'Ereğli, Zonguldak', '1700', '200', '4', '2', '1', 'wifi,manzara,klima,mutfak,camasir', '0', '2026-11-09 08:43:02');

INSERT INTO images (listing_id, path) VALUES
('1', 'https://images.unsplash.com/photo-1641128324972-af3212f0f6bd?auto=format&fit=crop&w=1200&q=70'),
('1', 'https://images.unsplash.com/photo-1505691938895-1758d7feb511?auto=format&fit=crop&w=1200&q=70'),
('1', 'https://images.unsplash.com/photo-1631049307264-da0ec9d70304?auto=format&fit=crop&w=1200&q=70'),
('1', 'https://images.unsplash.com/photo-1540518614846-7eded433c457?auto=format&fit=crop&w=1200&q=70'),
('2', 'https://images.unsplash.com/photo-1582268611958-ebfd161ef9cf?auto=format&fit=crop&w=1200&q=70'),
('2', 'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?auto=format&fit=crop&w=1200&q=70'),
('2', 'https://images.unsplash.com/photo-1586023492125-27b2c045efd7?auto=format&fit=crop&w=1200&q=70'),
('3', 'https://images.unsplash.com/photo-1613490493576-7fde63acd811?auto=format&fit=crop&w=1200&q=70'),
('3', 'https://images.unsplash.com/photo-1580587771525-78b9dba3b914?auto=format&fit=crop&w=1200&q=70'),
('3', 'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?auto=format&fit=crop&w=1200&q=70'),
('3', 'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?auto=format&fit=crop&w=1200&q=70'),
('3', 'https://images.unsplash.com/photo-1512917774080-9991f1c4c750?auto=format&fit=crop&w=1200&q=70'),
('4', 'https://images.unsplash.com/photo-1499793983690-e29da59ef1c2?auto=format&fit=crop&w=1200&q=70'),
('4', 'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?auto=format&fit=crop&w=1200&q=70'),
('4', 'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?auto=format&fit=crop&w=1200&q=70'),
('5', 'https://images.unsplash.com/photo-1570129477492-45c003edd2be?auto=format&fit=crop&w=1200&q=70'),
('5', 'https://images.unsplash.com/photo-1564013799919-ab600027ffc6?auto=format&fit=crop&w=1200&q=70'),
('5', 'https://images.unsplash.com/photo-1484154218962-a197022b5858?auto=format&fit=crop&w=1200&q=70'),
('5', 'https://images.unsplash.com/photo-1556020685-ae41abfc9365?auto=format&fit=crop&w=1200&q=70'),
('6', 'https://images.unsplash.com/photo-1493809842364-78817add7ffb?auto=format&fit=crop&w=1200&q=70'),
('6', 'https://images.unsplash.com/photo-1560448204-e02f11c3d0e2?auto=format&fit=crop&w=1200&q=70'),
('6', 'https://images.unsplash.com/photo-1505693416388-ac5ce068fe85?auto=format&fit=crop&w=1200&q=70'),
('7', 'https://images.unsplash.com/photo-1449844908441-8829872d2607?auto=format&fit=crop&w=1200&q=70'),
('7', 'https://images.unsplash.com/photo-1510798831971-661eb04b3739?auto=format&fit=crop&w=1200&q=70'),
('7', 'https://images.unsplash.com/photo-1542718610-a1d656d1884c?auto=format&fit=crop&w=1200&q=70'),
('8', 'https://images.unsplash.com/photo-1475855581690-80accde3ae2b?auto=format&fit=crop&w=1200&q=70'),
('8', 'https://images.unsplash.com/photo-1524231757912-21f4fe3a7200?auto=format&fit=crop&w=1200&q=70'),
('8', 'https://images.unsplash.com/photo-1416331108676-a22ccb276e35?auto=format&fit=crop&w=1200&q=70'),
('9', 'https://images.unsplash.com/photo-1533105079780-92b9be482077?auto=format&fit=crop&w=1200&q=70'),
('9', 'https://images.unsplash.com/photo-1501183638710-841dd1904471?auto=format&fit=crop&w=1200&q=70'),
('9', 'https://images.unsplash.com/photo-1544984243-ec57ea16fe25?auto=format&fit=crop&w=1200&q=70'),
('10', 'https://images.unsplash.com/photo-1571896349842-33c89424de2d?auto=format&fit=crop&w=1200&q=70'),
('10', 'https://images.unsplash.com/photo-1566073771259-6a8506099945?auto=format&fit=crop&w=1200&q=70'),
('10', 'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?auto=format&fit=crop&w=1200&q=70'),
('10', 'https://images.unsplash.com/photo-1568605114967-8130f3a36994?auto=format&fit=crop&w=1200&q=70'),
('11', 'https://images.unsplash.com/photo-1527030280862-64139fba04ca?auto=format&fit=crop&w=1200&q=70'),
('11', 'https://images.unsplash.com/photo-1518780664697-55e3ad937233?auto=format&fit=crop&w=1200&q=70'),
('11', 'https://images.unsplash.com/photo-1595521624992-48a59aef95e3?auto=format&fit=crop&w=1200&q=70'),
('12', 'https://images.unsplash.com/photo-1551882547-ff40c63fe5fa?auto=format&fit=crop&w=1200&q=70'),
('12', 'https://images.unsplash.com/photo-1524549207884-e7d1130ae2f3?auto=format&fit=crop&w=1200&q=70'),
('12', 'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?auto=format&fit=crop&w=1200&q=70'),
('13', 'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?auto=format&fit=crop&w=1200&q=70'),
('13', 'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?auto=format&fit=crop&w=1200&q=70'),
('13', 'https://images.unsplash.com/photo-1586023492125-27b2c045efd7?auto=format&fit=crop&w=1200&q=70'),
('14', 'https://images.unsplash.com/photo-1510798831971-661eb04b3739?auto=format&fit=crop&w=1200&q=70'),
('14', 'https://images.unsplash.com/photo-1449844908441-8829872d2607?auto=format&fit=crop&w=1200&q=70'),
('14', 'https://images.unsplash.com/photo-1416331108676-a22ccb276e35?auto=format&fit=crop&w=1200&q=70'),
('15', 'https://images.unsplash.com/photo-1493809842364-78817add7ffb?auto=format&fit=crop&w=1200&q=70'),
('15', 'https://images.unsplash.com/photo-1560448204-e02f11c3d0e2?auto=format&fit=crop&w=1200&q=70'),
('15', 'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?auto=format&fit=crop&w=1200&q=70');

INSERT INTO images (listing_id, path) VALUES
('16', 'https://images.unsplash.com/photo-1501183638710-841dd1904471?auto=format&fit=crop&w=1200&q=70'),
('16', 'https://images.unsplash.com/photo-1544984243-ec57ea16fe25?auto=format&fit=crop&w=1200&q=70'),
('16', 'https://images.unsplash.com/photo-1551882547-ff40c63fe5fa?auto=format&fit=crop&w=1200&q=70'),
('17', 'https://images.unsplash.com/photo-1416331108676-a22ccb276e35?auto=format&fit=crop&w=1200&q=70'),
('17', 'https://images.unsplash.com/photo-1505691938895-1758d7feb511?auto=format&fit=crop&w=1200&q=70'),
('17', 'https://images.unsplash.com/photo-1475855581690-80accde3ae2b?auto=format&fit=crop&w=1200&q=70'),
('18', 'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?auto=format&fit=crop&w=1200&q=70'),
('18', 'https://images.unsplash.com/photo-1641128324972-af3212f0f6bd?auto=format&fit=crop&w=1200&q=70'),
('18', 'https://images.unsplash.com/photo-1582268611958-ebfd161ef9cf?auto=format&fit=crop&w=1200&q=70'),
('19', 'https://images.unsplash.com/photo-1570129477492-45c003edd2be?auto=format&fit=crop&w=1200&q=70'),
('19', 'https://images.unsplash.com/photo-1518780664697-55e3ad937233?auto=format&fit=crop&w=1200&q=70'),
('19', 'https://images.unsplash.com/photo-1595521624992-48a59aef95e3?auto=format&fit=crop&w=1200&q=70'),
('20', 'https://images.unsplash.com/photo-1582268611958-ebfd161ef9cf?auto=format&fit=crop&w=1200&q=70'),
('20', 'https://images.unsplash.com/photo-1527030280862-64139fba04ca?auto=format&fit=crop&w=1200&q=70'),
('20', 'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?auto=format&fit=crop&w=1200&q=70'),
('21', 'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?auto=format&fit=crop&w=1200&q=70'),
('21', 'https://images.unsplash.com/photo-1484154218962-a197022b5858?auto=format&fit=crop&w=1200&q=70'),
('21', 'https://images.unsplash.com/photo-1493809842364-78817add7ffb?auto=format&fit=crop&w=1200&q=70'),
('22', 'https://images.unsplash.com/photo-1416331108676-a22ccb276e35?auto=format&fit=crop&w=1200&q=70'),
('22', 'https://images.unsplash.com/photo-1449844908441-8829872d2607?auto=format&fit=crop&w=1200&q=70'),
('22', 'https://images.unsplash.com/photo-1510798831971-661eb04b3739?auto=format&fit=crop&w=1200&q=70'),
('23', 'https://images.unsplash.com/photo-1449844908441-8829872d2607?auto=format&fit=crop&w=1200&q=70'),
('23', 'https://images.unsplash.com/photo-1510798831971-661eb04b3739?auto=format&fit=crop&w=1200&q=70'),
('23', 'https://images.unsplash.com/photo-1542718610-a1d656d1884c?auto=format&fit=crop&w=1200&q=70'),
('24', 'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?auto=format&fit=crop&w=1200&q=70'),
('24', 'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?auto=format&fit=crop&w=1200&q=70'),
('24', 'https://images.unsplash.com/photo-1505693416388-ac5ce068fe85?auto=format&fit=crop&w=1200&q=70'),
('25', 'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?auto=format&fit=crop&w=1200&q=70'),
('25', 'https://images.unsplash.com/photo-1505693416388-ac5ce068fe85?auto=format&fit=crop&w=1200&q=70'),
('25', 'https://images.unsplash.com/photo-1499793983690-e29da59ef1c2?auto=format&fit=crop&w=1200&q=70'),
('26', 'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?auto=format&fit=crop&w=1200&q=70'),
('26', 'https://images.unsplash.com/photo-1641128324972-af3212f0f6bd?auto=format&fit=crop&w=1200&q=70'),
('26', 'https://images.unsplash.com/photo-1582268611958-ebfd161ef9cf?auto=format&fit=crop&w=1200&q=70'),
('27', 'https://images.unsplash.com/photo-1641128324972-af3212f0f6bd?auto=format&fit=crop&w=1200&q=70'),
('27', 'https://images.unsplash.com/photo-1582268611958-ebfd161ef9cf?auto=format&fit=crop&w=1200&q=70'),
('27', 'https://images.unsplash.com/photo-1527030280862-64139fba04ca?auto=format&fit=crop&w=1200&q=70'),
('28', 'https://images.unsplash.com/photo-1518780664697-55e3ad937233?auto=format&fit=crop&w=1200&q=70'),
('28', 'https://images.unsplash.com/photo-1595521624992-48a59aef95e3?auto=format&fit=crop&w=1200&q=70'),
('28', 'https://images.unsplash.com/photo-1564013799919-ab600027ffc6?auto=format&fit=crop&w=1200&q=70'),
('29', 'https://images.unsplash.com/photo-1542718610-a1d656d1884c?auto=format&fit=crop&w=1200&q=70'),
('29', 'https://images.unsplash.com/photo-1416331108676-a22ccb276e35?auto=format&fit=crop&w=1200&q=70'),
('29', 'https://images.unsplash.com/photo-1449844908441-8829872d2607?auto=format&fit=crop&w=1200&q=70'),
('30', 'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?auto=format&fit=crop&w=1200&q=70'),
('30', 'https://images.unsplash.com/photo-1641128324972-af3212f0f6bd?auto=format&fit=crop&w=1200&q=70'),
('30', 'https://images.unsplash.com/photo-1582268611958-ebfd161ef9cf?auto=format&fit=crop&w=1200&q=70'),
('31', 'https://images.unsplash.com/photo-1475855581690-80accde3ae2b?auto=format&fit=crop&w=1200&q=70'),
('31', 'https://images.unsplash.com/photo-1524231757912-21f4fe3a7200?auto=format&fit=crop&w=1200&q=70'),
('31', 'https://images.unsplash.com/photo-1416331108676-a22ccb276e35?auto=format&fit=crop&w=1200&q=70'),
('32', 'https://images.unsplash.com/photo-1582268611958-ebfd161ef9cf?auto=format&fit=crop&w=1200&q=70'),
('32', 'https://images.unsplash.com/photo-1527030280862-64139fba04ca?auto=format&fit=crop&w=1200&q=70');

INSERT INTO images (listing_id, path) VALUES
('32', 'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?auto=format&fit=crop&w=1200&q=70'),
('33', 'https://images.unsplash.com/photo-1542718610-a1d656d1884c?auto=format&fit=crop&w=1200&q=70'),
('33', 'https://images.unsplash.com/photo-1416331108676-a22ccb276e35?auto=format&fit=crop&w=1200&q=70'),
('33', 'https://images.unsplash.com/photo-1449844908441-8829872d2607?auto=format&fit=crop&w=1200&q=70'),
('34', 'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?auto=format&fit=crop&w=1200&q=70'),
('34', 'https://images.unsplash.com/photo-1641128324972-af3212f0f6bd?auto=format&fit=crop&w=1200&q=70'),
('34', 'https://images.unsplash.com/photo-1582268611958-ebfd161ef9cf?auto=format&fit=crop&w=1200&q=70'),
('35', 'https://images.unsplash.com/photo-1475855581690-80accde3ae2b?auto=format&fit=crop&w=1200&q=70'),
('35', 'https://images.unsplash.com/photo-1524231757912-21f4fe3a7200?auto=format&fit=crop&w=1200&q=70'),
('35', 'https://images.unsplash.com/photo-1416331108676-a22ccb276e35?auto=format&fit=crop&w=1200&q=70'),
('36', 'https://images.unsplash.com/photo-1582268611958-ebfd161ef9cf?auto=format&fit=crop&w=1200&q=70'),
('36', 'https://images.unsplash.com/photo-1527030280862-64139fba04ca?auto=format&fit=crop&w=1200&q=70'),
('36', 'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?auto=format&fit=crop&w=1200&q=70'),
('37', 'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?auto=format&fit=crop&w=1200&q=70'),
('37', 'https://images.unsplash.com/photo-1505693416388-ac5ce068fe85?auto=format&fit=crop&w=1200&q=70'),
('37', 'https://images.unsplash.com/photo-1499793983690-e29da59ef1c2?auto=format&fit=crop&w=1200&q=70'),
('38', 'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?auto=format&fit=crop&w=1200&q=70'),
('38', 'https://images.unsplash.com/photo-1641128324972-af3212f0f6bd?auto=format&fit=crop&w=1200&q=70'),
('38', 'https://images.unsplash.com/photo-1582268611958-ebfd161ef9cf?auto=format&fit=crop&w=1200&q=70'),
('39', 'https://images.unsplash.com/photo-1641128324972-af3212f0f6bd?auto=format&fit=crop&w=1200&q=70'),
('39', 'https://images.unsplash.com/photo-1582268611958-ebfd161ef9cf?auto=format&fit=crop&w=1200&q=70'),
('39', 'https://images.unsplash.com/photo-1527030280862-64139fba04ca?auto=format&fit=crop&w=1200&q=70'),
('40', 'https://images.unsplash.com/photo-1582268611958-ebfd161ef9cf?auto=format&fit=crop&w=1200&q=70'),
('40', 'https://images.unsplash.com/photo-1527030280862-64139fba04ca?auto=format&fit=crop&w=1200&q=70'),
('40', 'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?auto=format&fit=crop&w=1200&q=70'),
('41', 'https://images.unsplash.com/photo-1542718610-a1d656d1884c?auto=format&fit=crop&w=1200&q=70'),
('41', 'https://images.unsplash.com/photo-1416331108676-a22ccb276e35?auto=format&fit=crop&w=1200&q=70'),
('41', 'https://images.unsplash.com/photo-1449844908441-8829872d2607?auto=format&fit=crop&w=1200&q=70'),
('42', 'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?auto=format&fit=crop&w=1200&q=70'),
('42', 'https://images.unsplash.com/photo-1641128324972-af3212f0f6bd?auto=format&fit=crop&w=1200&q=70'),
('42', 'https://images.unsplash.com/photo-1582268611958-ebfd161ef9cf?auto=format&fit=crop&w=1200&q=70'),
('43', 'https://images.unsplash.com/photo-1641128324972-af3212f0f6bd?auto=format&fit=crop&w=1200&q=70'),
('43', 'https://images.unsplash.com/photo-1582268611958-ebfd161ef9cf?auto=format&fit=crop&w=1200&q=70'),
('43', 'https://images.unsplash.com/photo-1527030280862-64139fba04ca?auto=format&fit=crop&w=1200&q=70'),
('44', 'https://images.unsplash.com/photo-1510798831971-661eb04b3739?auto=format&fit=crop&w=1200&q=70'),
('44', 'https://images.unsplash.com/photo-1542718610-a1d656d1884c?auto=format&fit=crop&w=1200&q=70'),
('44', 'https://images.unsplash.com/photo-1416331108676-a22ccb276e35?auto=format&fit=crop&w=1200&q=70'),
('45', 'https://images.unsplash.com/photo-1542718610-a1d656d1884c?auto=format&fit=crop&w=1200&q=70'),
('45', 'https://images.unsplash.com/photo-1416331108676-a22ccb276e35?auto=format&fit=crop&w=1200&q=70'),
('45', 'https://images.unsplash.com/photo-1449844908441-8829872d2607?auto=format&fit=crop&w=1200&q=70'),
('46', 'https://images.unsplash.com/photo-1416331108676-a22ccb276e35?auto=format&fit=crop&w=1200&q=70'),
('46', 'https://images.unsplash.com/photo-1449844908441-8829872d2607?auto=format&fit=crop&w=1200&q=70'),
('46', 'https://images.unsplash.com/photo-1510798831971-661eb04b3739?auto=format&fit=crop&w=1200&q=70'),
('47', 'https://images.unsplash.com/photo-1641128324972-af3212f0f6bd?auto=format&fit=crop&w=1200&q=70'),
('47', 'https://images.unsplash.com/photo-1582268611958-ebfd161ef9cf?auto=format&fit=crop&w=1200&q=70'),
('47', 'https://images.unsplash.com/photo-1527030280862-64139fba04ca?auto=format&fit=crop&w=1200&q=70'),
('48', 'https://images.unsplash.com/photo-1501183638710-841dd1904471?auto=format&fit=crop&w=1200&q=70'),
('48', 'https://images.unsplash.com/photo-1544984243-ec57ea16fe25?auto=format&fit=crop&w=1200&q=70'),
('48', 'https://images.unsplash.com/photo-1551882547-ff40c63fe5fa?auto=format&fit=crop&w=1200&q=70'),
('49', 'https://images.unsplash.com/photo-1595521624992-48a59aef95e3?auto=format&fit=crop&w=1200&q=70');

INSERT INTO images (listing_id, path) VALUES
('49', 'https://images.unsplash.com/photo-1564013799919-ab600027ffc6?auto=format&fit=crop&w=1200&q=70'),
('49', 'https://images.unsplash.com/photo-1570129477492-45c003edd2be?auto=format&fit=crop&w=1200&q=70'),
('50', 'https://images.unsplash.com/photo-1551882547-ff40c63fe5fa?auto=format&fit=crop&w=1200&q=70'),
('50', 'https://images.unsplash.com/photo-1533105079780-92b9be482077?auto=format&fit=crop&w=1200&q=70'),
('50', 'https://images.unsplash.com/photo-1501183638710-841dd1904471?auto=format&fit=crop&w=1200&q=70'),
('51', 'https://images.unsplash.com/photo-1641128324972-af3212f0f6bd?auto=format&fit=crop&w=1200&q=70'),
('51', 'https://images.unsplash.com/photo-1582268611958-ebfd161ef9cf?auto=format&fit=crop&w=1200&q=70'),
('51', 'https://images.unsplash.com/photo-1527030280862-64139fba04ca?auto=format&fit=crop&w=1200&q=70'),
('52', 'https://images.unsplash.com/photo-1582268611958-ebfd161ef9cf?auto=format&fit=crop&w=1200&q=70'),
('52', 'https://images.unsplash.com/photo-1527030280862-64139fba04ca?auto=format&fit=crop&w=1200&q=70'),
('52', 'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?auto=format&fit=crop&w=1200&q=70'),
('53', 'https://images.unsplash.com/photo-1527030280862-64139fba04ca?auto=format&fit=crop&w=1200&q=70'),
('53', 'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?auto=format&fit=crop&w=1200&q=70'),
('53', 'https://images.unsplash.com/photo-1641128324972-af3212f0f6bd?auto=format&fit=crop&w=1200&q=70'),
('54', 'https://images.unsplash.com/photo-1416331108676-a22ccb276e35?auto=format&fit=crop&w=1200&q=70'),
('54', 'https://images.unsplash.com/photo-1449844908441-8829872d2607?auto=format&fit=crop&w=1200&q=70'),
('54', 'https://images.unsplash.com/photo-1510798831971-661eb04b3739?auto=format&fit=crop&w=1200&q=70'),
('55', 'https://images.unsplash.com/photo-1570129477492-45c003edd2be?auto=format&fit=crop&w=1200&q=70'),
('55', 'https://images.unsplash.com/photo-1518780664697-55e3ad937233?auto=format&fit=crop&w=1200&q=70'),
('55', 'https://images.unsplash.com/photo-1595521624992-48a59aef95e3?auto=format&fit=crop&w=1200&q=70'),
('56', 'https://images.unsplash.com/photo-1560448204-e02f11c3d0e2?auto=format&fit=crop&w=1200&q=70'),
('56', 'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?auto=format&fit=crop&w=1200&q=70'),
('56', 'https://images.unsplash.com/photo-1484154218962-a197022b5858?auto=format&fit=crop&w=1200&q=70'),
('57', 'https://images.unsplash.com/photo-1416331108676-a22ccb276e35?auto=format&fit=crop&w=1200&q=70'),
('57', 'https://images.unsplash.com/photo-1505691938895-1758d7feb511?auto=format&fit=crop&w=1200&q=70'),
('57', 'https://images.unsplash.com/photo-1475855581690-80accde3ae2b?auto=format&fit=crop&w=1200&q=70'),
('58', 'https://images.unsplash.com/photo-1505691938895-1758d7feb511?auto=format&fit=crop&w=1200&q=70'),
('58', 'https://images.unsplash.com/photo-1475855581690-80accde3ae2b?auto=format&fit=crop&w=1200&q=70'),
('58', 'https://images.unsplash.com/photo-1524231757912-21f4fe3a7200?auto=format&fit=crop&w=1200&q=70'),
('59', 'https://images.unsplash.com/photo-1641128324972-af3212f0f6bd?auto=format&fit=crop&w=1200&q=70'),
('59', 'https://images.unsplash.com/photo-1582268611958-ebfd161ef9cf?auto=format&fit=crop&w=1200&q=70'),
('59', 'https://images.unsplash.com/photo-1527030280862-64139fba04ca?auto=format&fit=crop&w=1200&q=70'),
('60', 'https://images.unsplash.com/photo-1510798831971-661eb04b3739?auto=format&fit=crop&w=1200&q=70'),
('60', 'https://images.unsplash.com/photo-1542718610-a1d656d1884c?auto=format&fit=crop&w=1200&q=70'),
('60', 'https://images.unsplash.com/photo-1416331108676-a22ccb276e35?auto=format&fit=crop&w=1200&q=70'),
('61', 'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?auto=format&fit=crop&w=1200&q=70'),
('61', 'https://images.unsplash.com/photo-1484154218962-a197022b5858?auto=format&fit=crop&w=1200&q=70'),
('61', 'https://images.unsplash.com/photo-1493809842364-78817add7ffb?auto=format&fit=crop&w=1200&q=70'),
('62', 'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?auto=format&fit=crop&w=1200&q=70'),
('62', 'https://images.unsplash.com/photo-1641128324972-af3212f0f6bd?auto=format&fit=crop&w=1200&q=70'),
('62', 'https://images.unsplash.com/photo-1582268611958-ebfd161ef9cf?auto=format&fit=crop&w=1200&q=70'),
('63', 'https://images.unsplash.com/photo-1533105079780-92b9be482077?auto=format&fit=crop&w=1200&q=70'),
('63', 'https://images.unsplash.com/photo-1501183638710-841dd1904471?auto=format&fit=crop&w=1200&q=70'),
('63', 'https://images.unsplash.com/photo-1544984243-ec57ea16fe25?auto=format&fit=crop&w=1200&q=70'),
('64', 'https://images.unsplash.com/photo-1518780664697-55e3ad937233?auto=format&fit=crop&w=1200&q=70'),
('64', 'https://images.unsplash.com/photo-1595521624992-48a59aef95e3?auto=format&fit=crop&w=1200&q=70'),
('64', 'https://images.unsplash.com/photo-1564013799919-ab600027ffc6?auto=format&fit=crop&w=1200&q=70'),
('65', 'https://images.unsplash.com/photo-1527030280862-64139fba04ca?auto=format&fit=crop&w=1200&q=70'),
('65', 'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?auto=format&fit=crop&w=1200&q=70'),
('65', 'https://images.unsplash.com/photo-1641128324972-af3212f0f6bd?auto=format&fit=crop&w=1200&q=70');

INSERT INTO images (listing_id, path) VALUES
('66', 'https://images.unsplash.com/photo-1505693416388-ac5ce068fe85?auto=format&fit=crop&w=1200&q=70'),
('66', 'https://images.unsplash.com/photo-1499793983690-e29da59ef1c2?auto=format&fit=crop&w=1200&q=70'),
('66', 'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?auto=format&fit=crop&w=1200&q=70'),
('67', 'https://images.unsplash.com/photo-1533105079780-92b9be482077?auto=format&fit=crop&w=1200&q=70'),
('67', 'https://images.unsplash.com/photo-1501183638710-841dd1904471?auto=format&fit=crop&w=1200&q=70'),
('67', 'https://images.unsplash.com/photo-1544984243-ec57ea16fe25?auto=format&fit=crop&w=1200&q=70'),
('68', 'https://images.unsplash.com/photo-1510798831971-661eb04b3739?auto=format&fit=crop&w=1200&q=70'),
('68', 'https://images.unsplash.com/photo-1542718610-a1d656d1884c?auto=format&fit=crop&w=1200&q=70'),
('68', 'https://images.unsplash.com/photo-1416331108676-a22ccb276e35?auto=format&fit=crop&w=1200&q=70'),
('69', 'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?auto=format&fit=crop&w=1200&q=70'),
('69', 'https://images.unsplash.com/photo-1505693416388-ac5ce068fe85?auto=format&fit=crop&w=1200&q=70'),
('69', 'https://images.unsplash.com/photo-1499793983690-e29da59ef1c2?auto=format&fit=crop&w=1200&q=70'),
('70', 'https://images.unsplash.com/photo-1551882547-ff40c63fe5fa?auto=format&fit=crop&w=1200&q=70'),
('70', 'https://images.unsplash.com/photo-1533105079780-92b9be482077?auto=format&fit=crop&w=1200&q=70'),
('70', 'https://images.unsplash.com/photo-1501183638710-841dd1904471?auto=format&fit=crop&w=1200&q=70'),
('71', 'https://images.unsplash.com/photo-1475855581690-80accde3ae2b?auto=format&fit=crop&w=1200&q=70'),
('71', 'https://images.unsplash.com/photo-1524231757912-21f4fe3a7200?auto=format&fit=crop&w=1200&q=70'),
('71', 'https://images.unsplash.com/photo-1416331108676-a22ccb276e35?auto=format&fit=crop&w=1200&q=70'),
('72', 'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?auto=format&fit=crop&w=1200&q=70'),
('72', 'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?auto=format&fit=crop&w=1200&q=70'),
('72', 'https://images.unsplash.com/photo-1505693416388-ac5ce068fe85?auto=format&fit=crop&w=1200&q=70'),
('73', 'https://images.unsplash.com/photo-1527030280862-64139fba04ca?auto=format&fit=crop&w=1200&q=70'),
('73', 'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?auto=format&fit=crop&w=1200&q=70'),
('73', 'https://images.unsplash.com/photo-1641128324972-af3212f0f6bd?auto=format&fit=crop&w=1200&q=70'),
('74', 'https://images.unsplash.com/photo-1505693416388-ac5ce068fe85?auto=format&fit=crop&w=1200&q=70'),
('74', 'https://images.unsplash.com/photo-1499793983690-e29da59ef1c2?auto=format&fit=crop&w=1200&q=70'),
('74', 'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?auto=format&fit=crop&w=1200&q=70'),
('75', 'https://images.unsplash.com/photo-1641128324972-af3212f0f6bd?auto=format&fit=crop&w=1200&q=70'),
('75', 'https://images.unsplash.com/photo-1582268611958-ebfd161ef9cf?auto=format&fit=crop&w=1200&q=70'),
('75', 'https://images.unsplash.com/photo-1527030280862-64139fba04ca?auto=format&fit=crop&w=1200&q=70'),
('76', 'https://images.unsplash.com/photo-1582268611958-ebfd161ef9cf?auto=format&fit=crop&w=1200&q=70'),
('76', 'https://images.unsplash.com/photo-1527030280862-64139fba04ca?auto=format&fit=crop&w=1200&q=70'),
('76', 'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?auto=format&fit=crop&w=1200&q=70'),
('77', 'https://images.unsplash.com/photo-1527030280862-64139fba04ca?auto=format&fit=crop&w=1200&q=70'),
('77', 'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?auto=format&fit=crop&w=1200&q=70'),
('77', 'https://images.unsplash.com/photo-1641128324972-af3212f0f6bd?auto=format&fit=crop&w=1200&q=70'),
('78', 'https://images.unsplash.com/photo-1505693416388-ac5ce068fe85?auto=format&fit=crop&w=1200&q=70'),
('78', 'https://images.unsplash.com/photo-1499793983690-e29da59ef1c2?auto=format&fit=crop&w=1200&q=70'),
('78', 'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?auto=format&fit=crop&w=1200&q=70'),
('79', 'https://images.unsplash.com/photo-1641128324972-af3212f0f6bd?auto=format&fit=crop&w=1200&q=70'),
('79', 'https://images.unsplash.com/photo-1582268611958-ebfd161ef9cf?auto=format&fit=crop&w=1200&q=70'),
('79', 'https://images.unsplash.com/photo-1527030280862-64139fba04ca?auto=format&fit=crop&w=1200&q=70'),
('80', 'https://images.unsplash.com/photo-1510798831971-661eb04b3739?auto=format&fit=crop&w=1200&q=70'),
('80', 'https://images.unsplash.com/photo-1542718610-a1d656d1884c?auto=format&fit=crop&w=1200&q=70'),
('80', 'https://images.unsplash.com/photo-1416331108676-a22ccb276e35?auto=format&fit=crop&w=1200&q=70'),
('81', 'https://images.unsplash.com/photo-1544984243-ec57ea16fe25?auto=format&fit=crop&w=1200&q=70'),
('81', 'https://images.unsplash.com/photo-1551882547-ff40c63fe5fa?auto=format&fit=crop&w=1200&q=70'),
('81', 'https://images.unsplash.com/photo-1533105079780-92b9be482077?auto=format&fit=crop&w=1200&q=70'),
('82', 'https://images.unsplash.com/photo-1551882547-ff40c63fe5fa?auto=format&fit=crop&w=1200&q=70'),
('82', 'https://images.unsplash.com/photo-1533105079780-92b9be482077?auto=format&fit=crop&w=1200&q=70');

INSERT INTO images (listing_id, path) VALUES
('82', 'https://images.unsplash.com/photo-1501183638710-841dd1904471?auto=format&fit=crop&w=1200&q=70'),
('83', 'https://images.unsplash.com/photo-1499793983690-e29da59ef1c2?auto=format&fit=crop&w=1200&q=70'),
('83', 'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?auto=format&fit=crop&w=1200&q=70'),
('83', 'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?auto=format&fit=crop&w=1200&q=70'),
('84', 'https://images.unsplash.com/photo-1524231757912-21f4fe3a7200?auto=format&fit=crop&w=1200&q=70'),
('84', 'https://images.unsplash.com/photo-1416331108676-a22ccb276e35?auto=format&fit=crop&w=1200&q=70'),
('84', 'https://images.unsplash.com/photo-1505691938895-1758d7feb511?auto=format&fit=crop&w=1200&q=70'),
('85', 'https://images.unsplash.com/photo-1542718610-a1d656d1884c?auto=format&fit=crop&w=1200&q=70'),
('85', 'https://images.unsplash.com/photo-1416331108676-a22ccb276e35?auto=format&fit=crop&w=1200&q=70'),
('85', 'https://images.unsplash.com/photo-1449844908441-8829872d2607?auto=format&fit=crop&w=1200&q=70'),
('86', 'https://images.unsplash.com/photo-1505693416388-ac5ce068fe85?auto=format&fit=crop&w=1200&q=70'),
('86', 'https://images.unsplash.com/photo-1499793983690-e29da59ef1c2?auto=format&fit=crop&w=1200&q=70'),
('86', 'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?auto=format&fit=crop&w=1200&q=70');

INSERT INTO bookings (id, listing_id, user_id, check_in, check_out, guests, total, payment_method, status, created_at) VALUES
('1', '1', '8', '2026-11-06', '2026-11-10', '2', '14784', 'kart', 'onaylandi', '2026-10-17 08:43:02'),
('2', '1', '9', '2026-10-06', '2026-10-08', '2', '7616', 'kart', 'onaylandi', '2026-09-16 08:43:02'),
('3', '2', '9', '2026-11-08', '2026-11-10', '2', '10752', 'kart', 'onaylandi', '2026-10-19 08:43:02'),
('4', '2', '10', '2026-10-04', '2026-10-06', '2', '10752', 'giriste', 'onaylandi', '2026-09-14 08:43:02'),
('5', '2', '11', '2026-09-02', '2026-09-07', '2', '25872', 'kart', 'onaylandi', '2026-08-13 08:43:02'),
('6', '2', '8', '2026-07-28', '2026-07-31', '2', '15792', 'kart', 'onaylandi', '2026-07-08 08:43:02'),
('7', '3', '10', '2026-11-05', '2026-11-09', '2', '57680', 'kart', 'onaylandi', '2026-10-16 08:43:02'),
('8', '3', '11', '2026-10-03', '2026-10-06', '2', '43680', 'giriste', 'onaylandi', '2026-09-13 08:43:02'),
('9', '3', '8', '2026-08-31', '2026-09-04', '2', '57680', 'kart', 'onaylandi', '2026-08-11 08:43:02'),
('10', '4', '11', '2026-11-11', '2026-11-16', '2', '21672', 'havale', 'onaylandi', '2026-10-22 08:43:02'),
('11', '4', '8', '2026-10-06', '2026-10-09', '2', '13160', 'kart', 'onaylandi', '2026-09-16 08:43:02'),
('12', '4', '9', '2026-08-29', '2026-09-03', '2', '21672', 'havale', 'onaylandi', '2026-08-09 08:43:02'),
('13', '4', '10', '2026-08-01', '2026-08-04', '2', '13160', 'kart', 'onaylandi', '2026-07-12 08:43:02'),
('14', '5', '8', '2026-11-07', '2026-11-11', '2', '23856', 'giriste', 'onaylandi', '2026-10-18 08:43:02'),
('15', '5', '9', '2026-10-09', '2026-10-12', '2', '18032', 'kart', 'onaylandi', '2026-09-19 08:43:02'),
('16', '5', '10', '2026-08-28', '2026-08-30', '2', '12208', 'giriste', 'onaylandi', '2026-08-08 08:43:02'),
('17', '6', '9', '2026-11-06', '2026-11-08', '2', '6832', 'kart', 'onaylandi', '2026-10-17 08:43:02'),
('18', '6', '10', '2026-10-07', '2026-10-09', '2', '6832', 'giriste', 'onaylandi', '2026-09-17 08:43:02'),
('19', '6', '11', '2026-08-31', '2026-09-02', '2', '6832', 'giriste', 'onaylandi', '2026-08-11 08:43:02'),
('20', '7', '10', '2026-11-04', '2026-11-06', '2', '8288', 'kart', 'onaylandi', '2026-10-15 08:43:02'),
('21', '7', '11', '2026-10-01', '2026-10-04', '2', '12208', 'kart', 'onaylandi', '2026-09-11 08:43:02'),
('22', '7', '8', '2026-08-27', '2026-09-01', '2', '20048', 'kart', 'onaylandi', '2026-08-07 08:43:02'),
('23', '7', '9', '2026-07-31', '2026-08-05', '2', '20048', 'havale', 'onaylandi', '2026-07-11 08:43:02'),
('24', '8', '11', '2026-11-10', '2026-11-13', '2', '9352', 'kart', 'onaylandi', '2026-10-21 08:43:02'),
('25', '8', '8', '2026-09-30', '2026-10-03', '2', '9352', 'giriste', 'onaylandi', '2026-09-10 08:43:02'),
('26', '8', '9', '2026-09-01', '2026-09-04', '2', '9352', 'havale', 'onaylandi', '2026-08-12 08:43:02'),
('27', '9', '8', '2026-11-07', '2026-11-11', '2', '10976', 'giriste', 'onaylandi', '2026-10-18 08:43:02'),
('28', '9', '9', '2026-09-30', '2026-10-04', '2', '10976', 'kart', 'onaylandi', '2026-09-10 08:43:02'),
('29', '10', '9', '2026-11-12', '2026-11-14', '2', '23296', 'havale', 'onaylandi', '2026-10-23 08:43:02'),
('30', '10', '10', '2026-10-03', '2026-10-06', '2', '34272', 'havale', 'onaylandi', '2026-09-13 08:43:02'),
('31', '11', '10', '2026-11-09', '2026-11-11', '2', '7728', 'havale', 'onaylandi', '2026-10-20 08:43:02'),
('32', '11', '11', '2026-10-03', '2026-10-07', '2', '15120', 'kart', 'onaylandi', '2026-09-13 08:43:02'),
('33', '12', '11', '2026-11-06', '2026-11-11', '2', '22232', 'kart', 'onaylandi', '2026-10-17 08:43:02'),
('34', '12', '8', '2026-10-08', '2026-10-10', '2', '9128', 'kart', 'onaylandi', '2026-09-18 08:43:02'),
('35', '13', '8', '2026-11-10', '2026-11-12', '2', '5208', 'giriste', 'onaylandi', '2026-10-21 08:43:02'),
('36', '13', '9', '2026-10-05', '2026-10-09', '2', '10136', 'kart', 'onaylandi', '2026-09-15 08:43:02'),
('37', '13', '10', '2026-09-03', '2026-09-05', '2', '5208', 'giriste', 'onaylandi', '2026-08-14 08:43:02'),
('38', '13', '11', '2026-07-23', '2026-07-26', '2', '7672', 'kart', 'onaylandi', '2026-07-03 08:43:02'),
('39', '14', '9', '2026-11-11', '2026-11-13', '2', '6104', 'kart', 'onaylandi', '2026-10-22 08:43:02'),
('40', '14', '10', '2026-10-08', '2026-10-13', '2', '14840', 'kart', 'onaylandi', '2026-09-18 08:43:02'),
('41', '14', '11', '2026-09-03', '2026-09-07', '2', '11928', 'havale', 'onaylandi', '2026-08-14 08:43:02'),
('42', '15', '10', '2026-11-09', '2026-11-11', '2', '4256', 'giriste', 'onaylandi', '2026-10-20 08:43:02'),
('43', '15', '11', '2026-10-09', '2026-10-13', '2', '8288', 'kart', 'onaylandi', '2026-09-19 08:43:02'),
('44', '15', '8', '2026-08-31', '2026-09-02', '2', '4256', 'giriste', 'onaylandi', '2026-08-11 08:43:02'),
('45', '16', '11', '2026-11-13', '2026-11-17', '2', '6944', 'havale', 'onaylandi', '2026-10-24 08:43:02'),
('46', '16', '8', '2026-10-05', '2026-10-09', '2', '6944', 'kart', 'onaylandi', '2026-09-15 08:43:02'),
('47', '16', '9', '2026-09-05', '2026-09-07', '2', '3584', 'kart', 'onaylandi', '2026-08-16 08:43:02'),
('48', '17', '8', '2026-11-09', '2026-11-12', '2', '9072', 'giriste', 'onaylandi', '2026-10-20 08:43:02'),
('49', '17', '9', '2026-10-05', '2026-10-07', '2', '6160', 'kart', 'onaylandi', '2026-09-15 08:43:02'),
('50', '18', '9', '2026-11-13', '2026-11-16', '2', '4872', 'kart', 'onaylandi', '2026-10-24 08:43:02');

INSERT INTO bookings (id, listing_id, user_id, check_in, check_out, guests, total, payment_method, status, created_at) VALUES
('51', '18', '10', '2026-10-02', '2026-10-07', '2', '8008', 'kart', 'onaylandi', '2026-09-12 08:43:02'),
('52', '18', '11', '2026-09-01', '2026-09-06', '2', '8008', 'kart', 'onaylandi', '2026-08-12 08:43:02'),
('53', '18', '8', '2026-07-26', '2026-07-31', '2', '8008', 'kart', 'onaylandi', '2026-07-06 08:43:02'),
('54', '19', '10', '2026-11-08', '2026-11-12', '2', '8792', 'kart', 'onaylandi', '2026-10-19 08:43:02'),
('55', '19', '11', '2026-10-01', '2026-10-06', '2', '10920', 'giriste', 'onaylandi', '2026-09-11 08:43:02'),
('56', '19', '8', '2026-08-29', '2026-09-02', '2', '8792', 'kart', 'onaylandi', '2026-08-09 08:43:02'),
('57', '20', '11', '2026-11-10', '2026-11-13', '2', '8064', 'havale', 'onaylandi', '2026-10-21 08:43:02'),
('58', '20', '8', '2026-09-30', '2026-10-02', '2', '5488', 'giriste', 'onaylandi', '2026-09-10 08:43:02'),
('59', '21', '8', '2026-11-04', '2026-11-09', '2', '12040', 'kart', 'onaylandi', '2026-10-15 08:43:02'),
('60', '21', '9', '2026-10-03', '2026-10-07', '2', '9688', 'giriste', 'onaylandi', '2026-09-13 08:43:02'),
('61', '21', '10', '2026-09-05', '2026-09-08', '2', '7336', 'kart', 'onaylandi', '2026-08-16 08:43:02'),
('62', '21', '11', '2026-07-28', '2026-07-31', '2', '7336', 'havale', 'onaylandi', '2026-07-08 08:43:02'),
('63', '22', '9', '2026-11-05', '2026-11-09', '2', '6944', 'giriste', 'onaylandi', '2026-10-16 08:43:02'),
('64', '22', '10', '2026-10-01', '2026-10-04', '2', '5264', 'havale', 'onaylandi', '2026-09-11 08:43:02'),
('65', '22', '11', '2026-09-01', '2026-09-03', '2', '3584', 'kart', 'onaylandi', '2026-08-12 08:43:02'),
('66', '22', '8', '2026-07-22', '2026-07-25', '2', '5264', 'kart', 'onaylandi', '2026-07-02 08:43:02'),
('67', '23', '10', '2026-11-14', '2026-11-17', '2', '5936', 'kart', 'onaylandi', '2026-10-25 08:43:02'),
('68', '23', '11', '2026-10-01', '2026-10-03', '2', '4032', 'kart', 'onaylandi', '2026-09-11 08:43:02'),
('69', '24', '11', '2026-11-05', '2026-11-07', '2', '7112', 'kart', 'onaylandi', '2026-10-16 08:43:02'),
('70', '24', '8', '2026-10-02', '2026-10-04', '2', '7112', 'kart', 'onaylandi', '2026-09-12 08:43:02'),
('71', '25', '8', '2026-11-12', '2026-11-14', '2', '5936', 'kart', 'onaylandi', '2026-10-23 08:43:02'),
('72', '25', '9', '2026-10-06', '2026-10-10', '2', '11536', 'havale', 'onaylandi', '2026-09-16 08:43:02'),
('73', '25', '10', '2026-08-26', '2026-08-30', '2', '11536', 'havale', 'onaylandi', '2026-08-06 08:43:02'),
('74', '25', '11', '2026-07-24', '2026-07-26', '2', '5936', 'kart', 'onaylandi', '2026-07-04 08:43:02'),
('75', '26', '9', '2026-11-10', '2026-11-13', '2', '4536', 'kart', 'onaylandi', '2026-10-21 08:43:02'),
('76', '26', '10', '2026-10-03', '2026-10-05', '2', '3080', 'kart', 'onaylandi', '2026-09-13 08:43:02'),
('77', '26', '11', '2026-08-30', '2026-09-01', '2', '3080', 'kart', 'onaylandi', '2026-08-10 08:43:02'),
('78', '26', '8', '2026-07-29', '2026-08-02', '2', '5992', 'havale', 'onaylandi', '2026-07-09 08:43:02'),
('79', '27', '10', '2026-11-09', '2026-11-11', '2', '2856', 'havale', 'onaylandi', '2026-10-20 08:43:02'),
('80', '27', '11', '2026-10-05', '2026-10-09', '2', '5544', 'giriste', 'onaylandi', '2026-09-15 08:43:02'),
('81', '27', '8', '2026-09-05', '2026-09-10', '2', '6888', 'kart', 'onaylandi', '2026-08-16 08:43:02'),
('82', '28', '11', '2026-11-06', '2026-11-08', '2', '3808', 'giriste', 'onaylandi', '2026-10-17 08:43:02'),
('83', '28', '8', '2026-10-01', '2026-10-03', '2', '3808', 'kart', 'onaylandi', '2026-09-11 08:43:02'),
('84', '28', '9', '2026-09-01', '2026-09-04', '2', '5600', 'havale', 'onaylandi', '2026-08-12 08:43:02'),
('85', '29', '8', '2026-11-14', '2026-11-18', '2', '5992', 'kart', 'onaylandi', '2026-10-25 08:43:02'),
('86', '29', '9', '2026-10-06', '2026-10-11', '2', '7448', 'kart', 'onaylandi', '2026-09-16 08:43:02'),
('87', '30', '9', '2026-11-13', '2026-11-15', '2', '3304', 'kart', 'onaylandi', '2026-10-24 08:43:02'),
('88', '30', '10', '2026-10-05', '2026-10-07', '2', '3304', 'kart', 'onaylandi', '2026-09-15 08:43:02'),
('89', '30', '11', '2026-08-31', '2026-09-05', '2', '8008', 'kart', 'onaylandi', '2026-08-11 08:43:02'),
('90', '30', '8', '2026-07-27', '2026-07-29', '2', '3304', 'havale', 'onaylandi', '2026-07-07 08:43:02'),
('91', '31', '10', '2026-11-05', '2026-11-07', '2', '6664', 'giriste', 'onaylandi', '2026-10-16 08:43:02'),
('92', '31', '11', '2026-10-08', '2026-10-10', '2', '6664', 'kart', 'onaylandi', '2026-09-18 08:43:02'),
('93', '32', '11', '2026-11-05', '2026-11-10', '2', '12600', 'giriste', 'onaylandi', '2026-10-16 08:43:02'),
('94', '32', '8', '2026-10-02', '2026-10-05', '2', '7672', 'giriste', 'onaylandi', '2026-09-12 08:43:02'),
('95', '33', '8', '2026-11-05', '2026-11-10', '2', '13776', 'havale', 'onaylandi', '2026-10-16 08:43:02'),
('96', '33', '9', '2026-10-07', '2026-10-09', '2', '5712', 'kart', 'onaylandi', '2026-09-17 08:43:02'),
('97', '34', '9', '2026-11-12', '2026-11-14', '2', '3080', 'kart', 'onaylandi', '2026-10-23 08:43:02'),
('98', '34', '10', '2026-09-30', '2026-10-02', '2', '3080', 'kart', 'onaylandi', '2026-09-10 08:43:02'),
('99', '34', '11', '2026-09-05', '2026-09-10', '2', '7448', 'kart', 'onaylandi', '2026-08-16 08:43:02'),
('100', '34', '8', '2026-07-24', '2026-07-26', '2', '3080', 'kart', 'onaylandi', '2026-07-04 08:43:02');

INSERT INTO bookings (id, listing_id, user_id, check_in, check_out, guests, total, payment_method, status, created_at) VALUES
('101', '35', '10', '2026-11-14', '2026-11-17', '2', '8400', 'giriste', 'onaylandi', '2026-10-25 08:43:02'),
('102', '35', '11', '2026-10-08', '2026-10-12', '2', '11088', 'havale', 'onaylandi', '2026-09-18 08:43:02'),
('103', '35', '8', '2026-09-05', '2026-09-09', '2', '11088', 'giriste', 'onaylandi', '2026-08-16 08:43:02'),
('104', '36', '11', '2026-11-07', '2026-11-11', '2', '8288', 'giriste', 'onaylandi', '2026-10-18 08:43:02'),
('105', '36', '8', '2026-10-07', '2026-10-09', '2', '4256', 'kart', 'onaylandi', '2026-09-17 08:43:02'),
('106', '36', '9', '2026-08-30', '2026-09-01', '2', '4256', 'havale', 'onaylandi', '2026-08-10 08:43:02'),
('107', '36', '10', '2026-07-27', '2026-07-31', '2', '8288', 'giriste', 'onaylandi', '2026-07-07 08:43:02'),
('108', '37', '8', '2026-11-12', '2026-11-15', '2', '7000', 'kart', 'onaylandi', '2026-10-23 08:43:02'),
('109', '37', '9', '2026-10-07', '2026-10-10', '2', '7000', 'kart', 'onaylandi', '2026-09-17 08:43:02'),
('110', '37', '10', '2026-08-29', '2026-09-03', '2', '11480', 'havale', 'onaylandi', '2026-08-09 08:43:02'),
('111', '37', '11', '2026-08-01', '2026-08-04', '2', '7000', 'havale', 'onaylandi', '2026-07-12 08:43:02'),
('112', '38', '9', '2026-11-04', '2026-11-07', '2', '7000', 'kart', 'onaylandi', '2026-10-15 08:43:02'),
('113', '38', '10', '2026-10-10', '2026-10-13', '2', '7000', 'kart', 'onaylandi', '2026-09-20 08:43:02'),
('114', '39', '10', '2026-11-07', '2026-11-10', '2', '4872', 'kart', 'onaylandi', '2026-10-18 08:43:02'),
('115', '39', '11', '2026-10-06', '2026-10-11', '2', '8008', 'giriste', 'onaylandi', '2026-09-16 08:43:02'),
('116', '39', '8', '2026-08-29', '2026-09-01', '2', '4872', 'havale', 'onaylandi', '2026-08-09 08:43:02'),
('117', '39', '9', '2026-07-27', '2026-07-31', '2', '6440', 'kart', 'onaylandi', '2026-07-07 08:43:02'),
('118', '40', '11', '2026-11-05', '2026-11-08', '2', '5600', 'giriste', 'onaylandi', '2026-10-16 08:43:02'),
('119', '40', '8', '2026-10-08', '2026-10-10', '2', '3808', 'kart', 'onaylandi', '2026-09-18 08:43:02'),
('120', '40', '9', '2026-08-29', '2026-09-01', '2', '5600', 'giriste', 'onaylandi', '2026-08-09 08:43:02'),
('121', '41', '8', '2026-11-11', '2026-11-15', '2', '11984', 'kart', 'onaylandi', '2026-10-22 08:43:02'),
('122', '41', '9', '2026-10-10', '2026-10-15', '2', '14896', 'kart', 'onaylandi', '2026-09-20 08:43:02'),
('123', '41', '10', '2026-08-30', '2026-09-03', '2', '11984', 'kart', 'onaylandi', '2026-08-10 08:43:02'),
('124', '41', '11', '2026-07-23', '2026-07-25', '2', '6160', 'kart', 'onaylandi', '2026-07-03 08:43:02'),
('125', '42', '9', '2026-11-14', '2026-11-19', '2', '11480', 'kart', 'onaylandi', '2026-10-25 08:43:02'),
('126', '42', '10', '2026-10-08', '2026-10-11', '2', '7000', 'kart', 'onaylandi', '2026-09-18 08:43:02'),
('127', '42', '11', '2026-09-05', '2026-09-09', '2', '9240', 'giriste', 'onaylandi', '2026-08-16 08:43:02'),
('128', '42', '8', '2026-07-22', '2026-07-27', '2', '11480', 'kart', 'onaylandi', '2026-07-02 08:43:02'),
('129', '43', '10', '2026-11-10', '2026-11-14', '2', '8792', 'havale', 'onaylandi', '2026-10-21 08:43:02'),
('130', '43', '11', '2026-10-01', '2026-10-05', '2', '8792', 'havale', 'onaylandi', '2026-09-11 08:43:02'),
('131', '44', '11', '2026-11-11', '2026-11-14', '2', '5600', 'havale', 'onaylandi', '2026-10-22 08:43:02'),
('132', '44', '8', '2026-09-30', '2026-10-04', '2', '7392', 'kart', 'onaylandi', '2026-09-10 08:43:02'),
('133', '44', '9', '2026-08-26', '2026-08-29', '2', '5600', 'kart', 'onaylandi', '2026-08-06 08:43:02'),
('134', '44', '10', '2026-07-26', '2026-07-30', '2', '7392', 'giriste', 'onaylandi', '2026-07-06 08:43:02'),
('135', '45', '8', '2026-11-04', '2026-11-09', '2', '7448', 'kart', 'onaylandi', '2026-10-15 08:43:02'),
('136', '45', '9', '2026-10-02', '2026-10-07', '2', '7448', 'giriste', 'onaylandi', '2026-09-12 08:43:02'),
('137', '45', '10', '2026-08-31', '2026-09-05', '2', '7448', 'kart', 'onaylandi', '2026-08-11 08:43:02'),
('138', '45', '11', '2026-07-28', '2026-07-31', '2', '4536', 'kart', 'onaylandi', '2026-07-08 08:43:02'),
('139', '46', '9', '2026-11-05', '2026-11-09', '2', '5992', 'kart', 'onaylandi', '2026-10-16 08:43:02'),
('140', '46', '10', '2026-10-06', '2026-10-10', '2', '5992', 'kart', 'onaylandi', '2026-09-16 08:43:02'),
('141', '46', '11', '2026-08-30', '2026-09-01', '2', '3080', 'kart', 'onaylandi', '2026-08-10 08:43:02'),
('142', '47', '10', '2026-11-10', '2026-11-12', '2', '4536', 'havale', 'onaylandi', '2026-10-21 08:43:02'),
('143', '47', '11', '2026-10-07', '2026-10-10', '2', '6664', 'giriste', 'onaylandi', '2026-09-17 08:43:02'),
('144', '48', '11', '2026-11-11', '2026-11-16', '2', '6888', 'kart', 'onaylandi', '2026-10-22 08:43:02'),
('145', '48', '8', '2026-09-30', '2026-10-05', '2', '6888', 'giriste', 'onaylandi', '2026-09-10 08:43:02'),
('146', '48', '9', '2026-09-03', '2026-09-07', '2', '5544', 'havale', 'onaylandi', '2026-08-14 08:43:02'),
('147', '49', '8', '2026-11-05', '2026-11-07', '2', '4760', 'giriste', 'onaylandi', '2026-10-16 08:43:02'),
('148', '49', '9', '2026-10-02', '2026-10-04', '2', '4760', 'giriste', 'onaylandi', '2026-09-12 08:43:02'),
('149', '50', '9', '2026-11-08', '2026-11-10', '2', '3304', 'kart', 'onaylandi', '2026-10-19 08:43:02'),
('150', '50', '10', '2026-10-03', '2026-10-06', '2', '4872', 'kart', 'onaylandi', '2026-09-13 08:43:02');

INSERT INTO bookings (id, listing_id, user_id, check_in, check_out, guests, total, payment_method, status, created_at) VALUES
('151', '50', '11', '2026-09-05', '2026-09-09', '2', '6440', 'kart', 'onaylandi', '2026-08-16 08:43:02'),
('152', '51', '10', '2026-11-10', '2026-11-14', '2', '11088', 'kart', 'onaylandi', '2026-10-21 08:43:02'),
('153', '51', '11', '2026-10-09', '2026-10-12', '2', '8400', 'giriste', 'onaylandi', '2026-09-19 08:43:02'),
('154', '51', '8', '2026-09-05', '2026-09-07', '2', '5712', 'kart', 'onaylandi', '2026-08-16 08:43:02'),
('155', '52', '11', '2026-11-06', '2026-11-08', '2', '2856', 'giriste', 'onaylandi', '2026-10-17 08:43:02'),
('156', '52', '8', '2026-09-30', '2026-10-04', '2', '5544', 'kart', 'onaylandi', '2026-09-10 08:43:02'),
('157', '52', '9', '2026-08-27', '2026-08-29', '2', '2856', 'kart', 'onaylandi', '2026-08-07 08:43:02'),
('158', '52', '10', '2026-07-23', '2026-07-28', '2', '6888', 'kart', 'onaylandi', '2026-07-03 08:43:02'),
('159', '53', '8', '2026-11-06', '2026-11-08', '2', '3584', 'kart', 'onaylandi', '2026-10-17 08:43:02'),
('160', '53', '9', '2026-10-07', '2026-10-10', '2', '5264', 'kart', 'onaylandi', '2026-09-17 08:43:02'),
('161', '54', '9', '2026-11-06', '2026-11-11', '2', '9184', 'kart', 'onaylandi', '2026-10-17 08:43:02'),
('162', '54', '10', '2026-10-02', '2026-10-07', '2', '9184', 'kart', 'onaylandi', '2026-09-12 08:43:02'),
('163', '55', '10', '2026-11-09', '2026-11-14', '2', '12600', 'kart', 'onaylandi', '2026-10-20 08:43:02'),
('164', '55', '11', '2026-10-01', '2026-10-03', '2', '5208', 'giriste', 'onaylandi', '2026-09-11 08:43:02'),
('165', '55', '8', '2026-08-30', '2026-09-01', '2', '5208', 'kart', 'onaylandi', '2026-08-10 08:43:02'),
('166', '56', '11', '2026-11-14', '2026-11-16', '2', '2856', 'giriste', 'onaylandi', '2026-10-25 08:43:02'),
('167', '56', '8', '2026-10-04', '2026-10-06', '2', '2856', 'giriste', 'onaylandi', '2026-09-14 08:43:02'),
('168', '56', '9', '2026-09-01', '2026-09-05', '2', '5544', 'kart', 'onaylandi', '2026-08-12 08:43:02'),
('169', '57', '8', '2026-11-10', '2026-11-15', '2', '12600', 'kart', 'onaylandi', '2026-10-21 08:43:02'),
('170', '57', '9', '2026-10-07', '2026-10-09', '2', '5208', 'havale', 'onaylandi', '2026-09-17 08:43:02'),
('171', '57', '10', '2026-09-01', '2026-09-03', '2', '5208', 'havale', 'onaylandi', '2026-08-12 08:43:02'),
('172', '57', '11', '2026-08-01', '2026-08-06', '2', '12600', 'kart', 'onaylandi', '2026-07-12 08:43:02'),
('173', '58', '9', '2026-11-10', '2026-11-12', '2', '3304', 'kart', 'onaylandi', '2026-10-21 08:43:02'),
('174', '58', '10', '2026-10-04', '2026-10-08', '2', '6440', 'kart', 'onaylandi', '2026-09-14 08:43:02'),
('175', '59', '10', '2026-11-09', '2026-11-14', '2', '6328', 'kart', 'onaylandi', '2026-10-20 08:43:02'),
('176', '59', '11', '2026-10-10', '2026-10-12', '2', '2632', 'kart', 'onaylandi', '2026-09-20 08:43:02'),
('177', '59', '8', '2026-09-02', '2026-09-07', '2', '6328', 'kart', 'onaylandi', '2026-08-13 08:43:02'),
('178', '60', '11', '2026-11-09', '2026-11-14', '2', '15456', 'giriste', 'onaylandi', '2026-10-20 08:43:02'),
('179', '60', '8', '2026-10-08', '2026-10-11', '2', '9408', 'kart', 'onaylandi', '2026-09-18 08:43:02'),
('180', '60', '9', '2026-09-01', '2026-09-04', '2', '9408', 'kart', 'onaylandi', '2026-08-12 08:43:02'),
('181', '60', '10', '2026-07-29', '2026-08-02', '2', '12432', 'havale', 'onaylandi', '2026-07-09 08:43:02'),
('182', '61', '8', '2026-11-11', '2026-11-13', '2', '4256', 'giriste', 'onaylandi', '2026-10-22 08:43:02'),
('183', '61', '9', '2026-10-06', '2026-10-10', '2', '8288', 'kart', 'onaylandi', '2026-09-16 08:43:02'),
('184', '61', '10', '2026-08-28', '2026-09-02', '2', '10304', 'havale', 'onaylandi', '2026-08-08 08:43:02'),
('185', '62', '9', '2026-11-07', '2026-11-11', '2', '5992', 'havale', 'onaylandi', '2026-10-18 08:43:02'),
('186', '62', '10', '2026-10-04', '2026-10-06', '2', '3080', 'kart', 'onaylandi', '2026-09-14 08:43:02'),
('187', '63', '10', '2026-11-11', '2026-11-13', '2', '3584', 'kart', 'onaylandi', '2026-10-22 08:43:02'),
('188', '63', '11', '2026-10-03', '2026-10-06', '2', '5264', 'giriste', 'onaylandi', '2026-09-13 08:43:02'),
('189', '63', '8', '2026-09-03', '2026-09-07', '2', '6944', 'havale', 'onaylandi', '2026-08-14 08:43:02'),
('190', '64', '11', '2026-11-12', '2026-11-16', '2', '7392', 'kart', 'onaylandi', '2026-10-23 08:43:02'),
('191', '64', '8', '2026-10-03', '2026-10-06', '2', '5600', 'kart', 'onaylandi', '2026-09-13 08:43:02'),
('192', '65', '8', '2026-11-09', '2026-11-13', '2', '11984', 'giriste', 'onaylandi', '2026-10-20 08:43:02'),
('193', '65', '9', '2026-10-03', '2026-10-05', '2', '6160', 'kart', 'onaylandi', '2026-09-13 08:43:02'),
('194', '65', '10', '2026-09-04', '2026-09-08', '2', '11984', 'kart', 'onaylandi', '2026-08-15 08:43:02'),
('195', '66', '9', '2026-11-11', '2026-11-15', '2', '11088', 'kart', 'onaylandi', '2026-10-22 08:43:02'),
('196', '66', '10', '2026-10-02', '2026-10-04', '2', '5712', 'havale', 'onaylandi', '2026-09-12 08:43:02'),
('197', '66', '11', '2026-09-02', '2026-09-04', '2', '5712', 'havale', 'onaylandi', '2026-08-13 08:43:02'),
('198', '67', '10', '2026-11-10', '2026-11-15', '2', '6328', 'kart', 'onaylandi', '2026-10-21 08:43:02'),
('199', '67', '11', '2026-10-07', '2026-10-10', '2', '3864', 'havale', 'onaylandi', '2026-09-17 08:43:02'),
('200', '67', '8', '2026-09-03', '2026-09-07', '2', '5096', 'kart', 'onaylandi', '2026-08-14 08:43:02');

INSERT INTO bookings (id, listing_id, user_id, check_in, check_out, guests, total, payment_method, status, created_at) VALUES
('201', '68', '11', '2026-11-13', '2026-11-15', '2', '3584', 'giriste', 'onaylandi', '2026-10-24 08:43:02'),
('202', '68', '8', '2026-10-02', '2026-10-06', '2', '6944', 'kart', 'onaylandi', '2026-09-12 08:43:02'),
('203', '68', '9', '2026-08-29', '2026-09-02', '2', '6944', 'kart', 'onaylandi', '2026-08-09 08:43:02'),
('204', '69', '8', '2026-11-14', '2026-11-18', '2', '9240', 'havale', 'onaylandi', '2026-10-25 08:43:02'),
('205', '69', '9', '2026-10-07', '2026-10-11', '2', '9240', 'kart', 'onaylandi', '2026-09-17 08:43:02'),
('206', '70', '9', '2026-11-08', '2026-11-10', '2', '3080', 'kart', 'onaylandi', '2026-10-19 08:43:02'),
('207', '70', '10', '2026-10-08', '2026-10-11', '2', '4536', 'havale', 'onaylandi', '2026-09-18 08:43:02'),
('208', '70', '11', '2026-09-02', '2026-09-05', '2', '4536', 'kart', 'onaylandi', '2026-08-13 08:43:02'),
('209', '71', '10', '2026-11-04', '2026-11-06', '2', '6160', 'kart', 'onaylandi', '2026-10-15 08:43:02'),
('210', '71', '11', '2026-10-05', '2026-10-07', '2', '6160', 'kart', 'onaylandi', '2026-09-15 08:43:02'),
('211', '71', '8', '2026-08-31', '2026-09-04', '2', '11984', 'giriste', 'onaylandi', '2026-08-11 08:43:02'),
('212', '72', '11', '2026-11-05', '2026-11-08', '2', '7000', 'kart', 'onaylandi', '2026-10-16 08:43:02'),
('213', '72', '8', '2026-09-30', '2026-10-04', '2', '9240', 'kart', 'onaylandi', '2026-09-10 08:43:02'),
('214', '72', '9', '2026-08-28', '2026-09-02', '2', '11480', 'kart', 'onaylandi', '2026-08-08 08:43:02'),
('215', '72', '10', '2026-07-26', '2026-07-29', '2', '7000', 'kart', 'onaylandi', '2026-07-06 08:43:02'),
('216', '73', '8', '2026-11-07', '2026-11-10', '2', '3864', 'kart', 'onaylandi', '2026-10-18 08:43:02'),
('217', '73', '9', '2026-10-01', '2026-10-04', '2', '3864', 'kart', 'onaylandi', '2026-09-11 08:43:02'),
('218', '73', '10', '2026-08-26', '2026-08-29', '2', '3864', 'kart', 'onaylandi', '2026-08-06 08:43:02'),
('219', '73', '11', '2026-08-01', '2026-08-03', '2', '2632', 'havale', 'onaylandi', '2026-07-12 08:43:02'),
('220', '74', '9', '2026-11-14', '2026-11-18', '2', '10640', 'havale', 'onaylandi', '2026-10-25 08:43:02'),
('221', '74', '10', '2026-10-09', '2026-10-11', '2', '5488', 'kart', 'onaylandi', '2026-09-19 08:43:02'),
('222', '74', '11', '2026-09-04', '2026-09-07', '2', '8064', 'giriste', 'onaylandi', '2026-08-15 08:43:02'),
('223', '75', '10', '2026-11-12', '2026-11-14', '2', '3080', 'havale', 'onaylandi', '2026-10-23 08:43:02'),
('224', '75', '11', '2026-10-04', '2026-10-09', '2', '7448', 'giriste', 'onaylandi', '2026-09-14 08:43:02'),
('225', '76', '11', '2026-11-12', '2026-11-15', '2', '6272', 'giriste', 'onaylandi', '2026-10-23 08:43:02'),
('226', '76', '8', '2026-10-08', '2026-10-10', '2', '4256', 'kart', 'onaylandi', '2026-09-18 08:43:02'),
('227', '76', '9', '2026-08-28', '2026-08-30', '2', '4256', 'kart', 'onaylandi', '2026-08-08 08:43:02'),
('228', '77', '8', '2026-11-07', '2026-11-12', '2', '6328', 'kart', 'onaylandi', '2026-10-18 08:43:02'),
('229', '77', '9', '2026-10-09', '2026-10-12', '2', '3864', 'havale', 'onaylandi', '2026-09-19 08:43:02'),
('230', '77', '10', '2026-09-04', '2026-09-09', '2', '6328', 'kart', 'onaylandi', '2026-08-15 08:43:02'),
('231', '77', '11', '2026-07-25', '2026-07-29', '2', '5096', 'giriste', 'onaylandi', '2026-07-05 08:43:02'),
('232', '78', '9', '2026-11-12', '2026-11-16', '2', '10640', 'giriste', 'onaylandi', '2026-10-23 08:43:02'),
('233', '78', '10', '2026-10-03', '2026-10-07', '2', '10640', 'giriste', 'onaylandi', '2026-09-13 08:43:02'),
('234', '78', '11', '2026-09-03', '2026-09-08', '2', '13216', 'kart', 'onaylandi', '2026-08-14 08:43:02'),
('235', '79', '10', '2026-11-07', '2026-11-10', '2', '5264', 'havale', 'onaylandi', '2026-10-18 08:43:02'),
('236', '79', '11', '2026-10-05', '2026-10-10', '2', '8624', 'havale', 'onaylandi', '2026-09-15 08:43:02'),
('237', '80', '11', '2026-11-10', '2026-11-13', '2', '7336', 'kart', 'onaylandi', '2026-10-21 08:43:02'),
('238', '80', '8', '2026-10-02', '2026-10-06', '2', '9688', 'kart', 'onaylandi', '2026-09-12 08:43:02'),
('239', '80', '9', '2026-08-27', '2026-08-29', '2', '4984', 'kart', 'onaylandi', '2026-08-07 08:43:02'),
('240', '81', '8', '2026-11-11', '2026-11-16', '2', '8008', 'kart', 'onaylandi', '2026-10-22 08:43:02'),
('241', '81', '9', '2026-10-09', '2026-10-14', '2', '8008', 'kart', 'onaylandi', '2026-09-19 08:43:02'),
('242', '82', '9', '2026-11-08', '2026-11-12', '2', '5992', 'kart', 'onaylandi', '2026-10-19 08:43:02'),
('243', '82', '10', '2026-10-01', '2026-10-05', '2', '5992', 'havale', 'onaylandi', '2026-09-11 08:43:02'),
('244', '82', '11', '2026-08-28', '2026-09-01', '2', '5992', 'havale', 'onaylandi', '2026-08-08 08:43:02'),
('245', '82', '8', '2026-07-23', '2026-07-28', '2', '7448', 'kart', 'onaylandi', '2026-07-03 08:43:02'),
('246', '83', '10', '2026-11-11', '2026-11-15', '2', '7840', 'giriste', 'onaylandi', '2026-10-22 08:43:02'),
('247', '83', '11', '2026-10-06', '2026-10-09', '2', '5936', 'kart', 'onaylandi', '2026-09-16 08:43:02'),
('248', '83', '8', '2026-08-30', '2026-09-03', '2', '7840', 'kart', 'onaylandi', '2026-08-10 08:43:02'),
('249', '83', '9', '2026-07-30', '2026-08-01', '2', '4032', 'havale', 'onaylandi', '2026-07-10 08:43:02'),
('250', '84', '11', '2026-11-04', '2026-11-08', '2', '10136', 'giriste', 'onaylandi', '2026-10-15 08:43:02');

INSERT INTO bookings (id, listing_id, user_id, check_in, check_out, guests, total, payment_method, status, created_at) VALUES
('251', '84', '8', '2026-10-04', '2026-10-06', '2', '5208', 'kart', 'onaylandi', '2026-09-14 08:43:02'),
('252', '84', '9', '2026-08-30', '2026-09-01', '2', '5208', 'kart', 'onaylandi', '2026-08-10 08:43:02'),
('253', '85', '8', '2026-11-12', '2026-11-15', '2', '4536', 'kart', 'onaylandi', '2026-10-23 08:43:02'),
('254', '85', '9', '2026-10-08', '2026-10-10', '2', '3080', 'giriste', 'onaylandi', '2026-09-18 08:43:02'),
('255', '5', '7', '2026-12-12', '2026-12-15', '4', '18032', 'kart', 'onaylandi', '2026-11-22 08:43:02'),
('256', '1', '7', '2027-01-11', '2027-01-14', '2', '11200', 'kart', 'onaylandi', '2026-12-22 08:43:02'),
('257', '2', '7', '2027-02-07', '2027-02-11', '3', '20832', 'kart', 'beklemede', '2027-01-18 08:43:02'),
('258', '6', '7', '2027-01-23', '2027-01-25', '2', '6832', 'havale', 'iptal', '2027-01-03 08:43:02'),
('259', '12', '8', '2027-01-18', '2027-01-23', '3', '22232', 'kart', 'beklemede', '2026-12-29 08:43:02'),
('260', '8', '9', '2027-01-02', '2027-01-04', '2', '6328', 'kart', 'onaylandi', '2026-12-13 08:43:02'),
('261', '1', '11', '2027-02-02', '2027-02-04', '2', '7616', 'kart', 'onaylandi', '2027-01-13 08:43:02');

INSERT INTO reviews (listing_id, user_id, rating, comment, created_at) VALUES
('1', '8', '5', 'Manzara inanılmaz, ev tertemiz ve konumu mükemmel. Hayatımızın en güzel tatillerinden biriydi.', '2026-11-12 08:43:02'),
('1', '9', '5', 'Huzurlu, sakin ve çok konforlu. Tam aradığımız gibi bir yerdi, herkese tavsiye ederim.', '2026-10-12 08:43:02'),
('2', '9', '4', 'Çok keyifli bir konaklamaydı. Sadece internet zaman zaman yavaşladı, onun dışında her şey harikaydı.', '2026-11-14 08:43:02'),
('2', '10', '5', 'Fotoğraflardan bile güzeldi! Ev sahibi çok ilgiliydi, her şeyi düşünmüşler. Kesinlikle tekrar geleceğiz.', '2026-10-10 08:43:02'),
('2', '11', '5', 'Fotoğraflardan bile güzeldi! Ev sahibi çok ilgiliydi, her şeyi düşünmüşler. Kesinlikle tekrar geleceğiz.', '2026-09-08 08:43:02'),
('2', '8', '5', 'Fotoğraflardan bile güzeldi! Ev sahibi çok ilgiliydi, her şeyi düşünmüşler. Kesinlikle tekrar geleceğiz.', '2026-08-03 08:43:02'),
('3', '10', '5', 'Huzurlu, sakin ve çok konforlu. Tam aradığımız gibi bir yerdi, herkese tavsiye ederim.', '2026-11-11 08:43:02'),
('3', '11', '4', 'Çok keyifli bir konaklamaydı. Sadece internet zaman zaman yavaşladı, onun dışında her şey harikaydı.', '2026-10-09 08:43:02'),
('3', '8', '5', 'Fotoğraflardan bile güzeldi! Ev sahibi çok ilgiliydi, her şeyi düşünmüşler. Kesinlikle tekrar geleceğiz.', '2026-09-06 08:43:02'),
('4', '11', '4', 'Konum ve temizlik çok iyiydi. Mutfak biraz daha donanımlı olabilirdi ama genel olarak çok memnun kaldık.', '2026-11-17 08:43:02'),
('4', '8', '5', 'Huzurlu, sakin ve çok konforlu. Tam aradığımız gibi bir yerdi, herkese tavsiye ederim.', '2026-10-12 08:43:02'),
('4', '9', '4', 'Konum ve temizlik çok iyiydi. Mutfak biraz daha donanımlı olabilirdi ama genel olarak çok memnun kaldık.', '2026-09-04 08:43:02'),
('4', '10', '3', 'Ev güzel ama yola biraz uzak, araçsız gelmek zor. Yine de manzara her şeye değer.', '2026-08-07 08:43:02'),
('5', '8', '4', 'Çok keyifli bir konaklamaydı. Sadece internet zaman zaman yavaşladı, onun dışında her şey harikaydı.', '2026-11-13 08:43:02'),
('5', '9', '5', 'Her detay özenle hazırlanmış. Kahvaltı harikaydı, ev sahibinin önerileri de çok işimize yaradı.', '2026-10-15 08:43:02'),
('5', '10', '4', 'Konum ve temizlik çok iyiydi. Mutfak biraz daha donanımlı olabilirdi ama genel olarak çok memnun kaldık.', '2026-09-03 08:43:02'),
('6', '9', '5', 'Her detay özenle hazırlanmış. Kahvaltı harikaydı, ev sahibinin önerileri de çok işimize yaradı.', '2026-11-12 08:43:02'),
('6', '10', '4', 'Konum ve temizlik çok iyiydi. Mutfak biraz daha donanımlı olabilirdi ama genel olarak çok memnun kaldık.', '2026-10-13 08:43:02'),
('6', '11', '4', 'Konum ve temizlik çok iyiydi. Mutfak biraz daha donanımlı olabilirdi ama genel olarak çok memnun kaldık.', '2026-09-06 08:43:02'),
('7', '10', '5', 'Huzurlu, sakin ve çok konforlu. Tam aradığımız gibi bir yerdi, herkese tavsiye ederim.', '2026-11-10 08:43:02'),
('7', '11', '4', 'Çok keyifli bir konaklamaydı. Sadece internet zaman zaman yavaşladı, onun dışında her şey harikaydı.', '2026-10-07 08:43:02'),
('7', '8', '5', 'Huzurlu, sakin ve çok konforlu. Tam aradığımız gibi bir yerdi, herkese tavsiye ederim.', '2026-09-02 08:43:02'),
('7', '9', '5', 'Manzara inanılmaz, ev tertemiz ve konumu mükemmel. Hayatımızın en güzel tatillerinden biriydi.', '2026-08-06 08:43:02'),
('8', '11', '4', 'Çok keyifli bir konaklamaydı. Sadece internet zaman zaman yavaşladı, onun dışında her şey harikaydı.', '2026-11-16 08:43:02'),
('8', '8', '5', 'Fotoğraflardan bile güzeldi! Ev sahibi çok ilgiliydi, her şeyi düşünmüşler. Kesinlikle tekrar geleceğiz.', '2026-10-06 08:43:02'),
('8', '9', '4', 'Çok keyifli bir konaklamaydı. Sadece internet zaman zaman yavaşladı, onun dışında her şey harikaydı.', '2026-09-07 08:43:02'),
('9', '8', '4', 'Konum ve temizlik çok iyiydi. Mutfak biraz daha donanımlı olabilirdi ama genel olarak çok memnun kaldık.', '2026-11-13 08:43:02'),
('9', '9', '5', 'Fotoğraflardan bile güzeldi! Ev sahibi çok ilgiliydi, her şeyi düşünmüşler. Kesinlikle tekrar geleceğiz.', '2026-10-06 08:43:02'),
('10', '9', '4', 'Konum ve temizlik çok iyiydi. Mutfak biraz daha donanımlı olabilirdi ama genel olarak çok memnun kaldık.', '2026-11-18 08:43:02'),
('10', '10', '5', 'Her detay özenle hazırlanmış. Kahvaltı harikaydı, ev sahibinin önerileri de çok işimize yaradı.', '2026-10-09 08:43:02'),
('11', '10', '4', 'Çok keyifli bir konaklamaydı. Sadece internet zaman zaman yavaşladı, onun dışında her şey harikaydı.', '2026-11-15 08:43:02'),
('11', '11', '3', 'Ev güzel ama yola biraz uzak, araçsız gelmek zor. Yine de manzara her şeye değer.', '2026-10-09 08:43:02'),
('12', '11', '5', 'Fotoğraflardan bile güzeldi! Ev sahibi çok ilgiliydi, her şeyi düşünmüşler. Kesinlikle tekrar geleceğiz.', '2026-11-12 08:43:02'),
('12', '8', '5', 'Huzurlu, sakin ve çok konforlu. Tam aradığımız gibi bir yerdi, herkese tavsiye ederim.', '2026-10-14 08:43:02'),
('13', '8', '5', 'Her detay özenle hazırlanmış. Kahvaltı harikaydı, ev sahibinin önerileri de çok işimize yaradı.', '2026-11-16 08:43:02'),
('13', '9', '4', 'Çok keyifli bir konaklamaydı. Sadece internet zaman zaman yavaşladı, onun dışında her şey harikaydı.', '2026-10-11 08:43:02'),
('13', '10', '5', 'Manzara inanılmaz, ev tertemiz ve konumu mükemmel. Hayatımızın en güzel tatillerinden biriydi.', '2026-09-09 08:43:02'),
('13', '11', '4', 'Güzel ve rahat bir ev. Girişte küçük bir gecikme yaşadık ama ev sahibi hemen ilgilendi.', '2026-07-29 08:43:02'),
('14', '9', '5', 'Manzara inanılmaz, ev tertemiz ve konumu mükemmel. Hayatımızın en güzel tatillerinden biriydi.', '2026-11-17 08:43:02'),
('14', '10', '5', 'Manzara inanılmaz, ev tertemiz ve konumu mükemmel. Hayatımızın en güzel tatillerinden biriydi.', '2026-10-14 08:43:02'),
('14', '11', '4', 'Konum ve temizlik çok iyiydi. Mutfak biraz daha donanımlı olabilirdi ama genel olarak çok memnun kaldık.', '2026-09-09 08:43:02'),
('15', '10', '5', 'Fotoğraflardan bile güzeldi! Ev sahibi çok ilgiliydi, her şeyi düşünmüşler. Kesinlikle tekrar geleceğiz.', '2026-11-15 08:43:02'),
('15', '11', '5', 'Huzurlu, sakin ve çok konforlu. Tam aradığımız gibi bir yerdi, herkese tavsiye ederim.', '2026-10-15 08:43:02'),
('15', '8', '5', 'Manzara inanılmaz, ev tertemiz ve konumu mükemmel. Hayatımızın en güzel tatillerinden biriydi.', '2026-09-06 08:43:02'),
('16', '11', '5', 'Her detay özenle hazırlanmış. Kahvaltı harikaydı, ev sahibinin önerileri de çok işimize yaradı.', '2026-11-19 08:43:02'),
('16', '8', '4', 'Çok keyifli bir konaklamaydı. Sadece internet zaman zaman yavaşladı, onun dışında her şey harikaydı.', '2026-10-11 08:43:02'),
('16', '9', '4', 'Güzel ve rahat bir ev. Girişte küçük bir gecikme yaşadık ama ev sahibi hemen ilgilendi.', '2026-09-11 08:43:02'),
('17', '8', '5', 'Huzurlu, sakin ve çok konforlu. Tam aradığımız gibi bir yerdi, herkese tavsiye ederim.', '2026-11-15 08:43:02'),
('17', '9', '4', 'Güzel ve rahat bir ev. Girişte küçük bir gecikme yaşadık ama ev sahibi hemen ilgilendi.', '2026-10-11 08:43:02'),
('18', '9', '5', 'Huzurlu, sakin ve çok konforlu. Tam aradığımız gibi bir yerdi, herkese tavsiye ederim.', '2026-11-19 08:43:02');

INSERT INTO reviews (listing_id, user_id, rating, comment, created_at) VALUES
('18', '10', '3', 'Ev güzel ama yola biraz uzak, araçsız gelmek zor. Yine de manzara her şeye değer.', '2026-10-08 08:43:02'),
('18', '11', '5', 'Fotoğraflardan bile güzeldi! Ev sahibi çok ilgiliydi, her şeyi düşünmüşler. Kesinlikle tekrar geleceğiz.', '2026-09-07 08:43:02'),
('18', '8', '4', 'Çok keyifli bir konaklamaydı. Sadece internet zaman zaman yavaşladı, onun dışında her şey harikaydı.', '2026-08-01 08:43:02'),
('19', '10', '5', 'Manzara inanılmaz, ev tertemiz ve konumu mükemmel. Hayatımızın en güzel tatillerinden biriydi.', '2026-11-14 08:43:02'),
('19', '11', '5', 'Fotoğraflardan bile güzeldi! Ev sahibi çok ilgiliydi, her şeyi düşünmüşler. Kesinlikle tekrar geleceğiz.', '2026-10-07 08:43:02'),
('19', '8', '4', 'Çok keyifli bir konaklamaydı. Sadece internet zaman zaman yavaşladı, onun dışında her şey harikaydı.', '2026-09-04 08:43:02'),
('20', '11', '4', 'Konum ve temizlik çok iyiydi. Mutfak biraz daha donanımlı olabilirdi ama genel olarak çok memnun kaldık.', '2026-11-16 08:43:02'),
('20', '8', '5', 'Fotoğraflardan bile güzeldi! Ev sahibi çok ilgiliydi, her şeyi düşünmüşler. Kesinlikle tekrar geleceğiz.', '2026-10-06 08:43:02'),
('21', '8', '4', 'Güzel ve rahat bir ev. Girişte küçük bir gecikme yaşadık ama ev sahibi hemen ilgilendi.', '2026-11-10 08:43:02'),
('21', '9', '3', 'Ev güzel ama yola biraz uzak, araçsız gelmek zor. Yine de manzara her şeye değer.', '2026-10-09 08:43:02'),
('21', '10', '4', 'Çok keyifli bir konaklamaydı. Sadece internet zaman zaman yavaşladı, onun dışında her şey harikaydı.', '2026-09-11 08:43:02'),
('21', '11', '5', 'Manzara inanılmaz, ev tertemiz ve konumu mükemmel. Hayatımızın en güzel tatillerinden biriydi.', '2026-08-03 08:43:02'),
('22', '9', '4', 'Konum ve temizlik çok iyiydi. Mutfak biraz daha donanımlı olabilirdi ama genel olarak çok memnun kaldık.', '2026-11-11 08:43:02'),
('22', '10', '3', 'Ev güzel ama yola biraz uzak, araçsız gelmek zor. Yine de manzara her şeye değer.', '2026-10-07 08:43:02'),
('22', '11', '4', 'Konum ve temizlik çok iyiydi. Mutfak biraz daha donanımlı olabilirdi ama genel olarak çok memnun kaldık.', '2026-09-07 08:43:02'),
('22', '8', '5', 'Manzara inanılmaz, ev tertemiz ve konumu mükemmel. Hayatımızın en güzel tatillerinden biriydi.', '2026-07-28 08:43:02'),
('23', '10', '5', 'Manzara inanılmaz, ev tertemiz ve konumu mükemmel. Hayatımızın en güzel tatillerinden biriydi.', '2026-11-20 08:43:02'),
('23', '11', '4', 'Çok keyifli bir konaklamaydı. Sadece internet zaman zaman yavaşladı, onun dışında her şey harikaydı.', '2026-10-07 08:43:02'),
('24', '11', '5', 'Huzurlu, sakin ve çok konforlu. Tam aradığımız gibi bir yerdi, herkese tavsiye ederim.', '2026-11-11 08:43:02'),
('24', '8', '3', 'Ev güzel ama yola biraz uzak, araçsız gelmek zor. Yine de manzara her şeye değer.', '2026-10-08 08:43:02'),
('25', '8', '5', 'Huzurlu, sakin ve çok konforlu. Tam aradığımız gibi bir yerdi, herkese tavsiye ederim.', '2026-11-18 08:43:02'),
('25', '9', '5', 'Fotoğraflardan bile güzeldi! Ev sahibi çok ilgiliydi, her şeyi düşünmüşler. Kesinlikle tekrar geleceğiz.', '2026-10-12 08:43:02'),
('25', '10', '5', 'Huzurlu, sakin ve çok konforlu. Tam aradığımız gibi bir yerdi, herkese tavsiye ederim.', '2026-09-01 08:43:02'),
('25', '11', '5', 'Her detay özenle hazırlanmış. Kahvaltı harikaydı, ev sahibinin önerileri de çok işimize yaradı.', '2026-07-30 08:43:02'),
('26', '9', '5', 'Fotoğraflardan bile güzeldi! Ev sahibi çok ilgiliydi, her şeyi düşünmüşler. Kesinlikle tekrar geleceğiz.', '2026-11-16 08:43:02'),
('26', '10', '3', 'Ev güzel ama yola biraz uzak, araçsız gelmek zor. Yine de manzara her şeye değer.', '2026-10-09 08:43:02'),
('26', '11', '5', 'Manzara inanılmaz, ev tertemiz ve konumu mükemmel. Hayatımızın en güzel tatillerinden biriydi.', '2026-09-05 08:43:02'),
('26', '8', '3', 'Ev güzel ama yola biraz uzak, araçsız gelmek zor. Yine de manzara her şeye değer.', '2026-08-04 08:43:02'),
('27', '10', '4', 'Güzel ve rahat bir ev. Girişte küçük bir gecikme yaşadık ama ev sahibi hemen ilgilendi.', '2026-11-15 08:43:02'),
('27', '11', '5', 'Manzara inanılmaz, ev tertemiz ve konumu mükemmel. Hayatımızın en güzel tatillerinden biriydi.', '2026-10-11 08:43:02'),
('27', '8', '4', 'Konum ve temizlik çok iyiydi. Mutfak biraz daha donanımlı olabilirdi ama genel olarak çok memnun kaldık.', '2026-09-11 08:43:02'),
('28', '11', '5', 'Manzara inanılmaz, ev tertemiz ve konumu mükemmel. Hayatımızın en güzel tatillerinden biriydi.', '2026-11-12 08:43:02'),
('28', '8', '5', 'Manzara inanılmaz, ev tertemiz ve konumu mükemmel. Hayatımızın en güzel tatillerinden biriydi.', '2026-10-07 08:43:02'),
('28', '9', '3', 'Ev güzel ama yola biraz uzak, araçsız gelmek zor. Yine de manzara her şeye değer.', '2026-09-07 08:43:02'),
('29', '8', '5', 'Fotoğraflardan bile güzeldi! Ev sahibi çok ilgiliydi, her şeyi düşünmüşler. Kesinlikle tekrar geleceğiz.', '2026-11-20 08:43:02'),
('29', '9', '4', 'Güzel ve rahat bir ev. Girişte küçük bir gecikme yaşadık ama ev sahibi hemen ilgilendi.', '2026-10-12 08:43:02'),
('30', '9', '5', 'Manzara inanılmaz, ev tertemiz ve konumu mükemmel. Hayatımızın en güzel tatillerinden biriydi.', '2026-11-19 08:43:02'),
('30', '10', '4', 'Çok keyifli bir konaklamaydı. Sadece internet zaman zaman yavaşladı, onun dışında her şey harikaydı.', '2026-10-11 08:43:02'),
('30', '11', '4', 'Güzel ve rahat bir ev. Girişte küçük bir gecikme yaşadık ama ev sahibi hemen ilgilendi.', '2026-09-06 08:43:02'),
('30', '8', '4', 'Konum ve temizlik çok iyiydi. Mutfak biraz daha donanımlı olabilirdi ama genel olarak çok memnun kaldık.', '2026-08-02 08:43:02'),
('31', '10', '5', 'Manzara inanılmaz, ev tertemiz ve konumu mükemmel. Hayatımızın en güzel tatillerinden biriydi.', '2026-11-11 08:43:02'),
('31', '11', '5', 'Fotoğraflardan bile güzeldi! Ev sahibi çok ilgiliydi, her şeyi düşünmüşler. Kesinlikle tekrar geleceğiz.', '2026-10-14 08:43:02'),
('32', '11', '4', 'Konum ve temizlik çok iyiydi. Mutfak biraz daha donanımlı olabilirdi ama genel olarak çok memnun kaldık.', '2026-11-11 08:43:02'),
('32', '8', '4', 'Güzel ve rahat bir ev. Girişte küçük bir gecikme yaşadık ama ev sahibi hemen ilgilendi.', '2026-10-08 08:43:02'),
('33', '8', '4', 'Çok keyifli bir konaklamaydı. Sadece internet zaman zaman yavaşladı, onun dışında her şey harikaydı.', '2026-11-11 08:43:02'),
('33', '9', '5', 'Fotoğraflardan bile güzeldi! Ev sahibi çok ilgiliydi, her şeyi düşünmüşler. Kesinlikle tekrar geleceğiz.', '2026-10-13 08:43:02'),
('34', '9', '5', 'Her detay özenle hazırlanmış. Kahvaltı harikaydı, ev sahibinin önerileri de çok işimize yaradı.', '2026-11-18 08:43:02'),
('34', '10', '5', 'Her detay özenle hazırlanmış. Kahvaltı harikaydı, ev sahibinin önerileri de çok işimize yaradı.', '2026-10-06 08:43:02'),
('34', '11', '4', 'Çok keyifli bir konaklamaydı. Sadece internet zaman zaman yavaşladı, onun dışında her şey harikaydı.', '2026-09-11 08:43:02'),
('34', '8', '4', 'Çok keyifli bir konaklamaydı. Sadece internet zaman zaman yavaşladı, onun dışında her şey harikaydı.', '2026-07-30 08:43:02');

INSERT INTO reviews (listing_id, user_id, rating, comment, created_at) VALUES
('35', '10', '4', 'Konum ve temizlik çok iyiydi. Mutfak biraz daha donanımlı olabilirdi ama genel olarak çok memnun kaldık.', '2026-11-20 08:43:02'),
('35', '11', '3', 'Ev güzel ama yola biraz uzak, araçsız gelmek zor. Yine de manzara her şeye değer.', '2026-10-14 08:43:02'),
('35', '8', '3', 'Ev güzel ama yola biraz uzak, araçsız gelmek zor. Yine de manzara her şeye değer.', '2026-09-11 08:43:02'),
('36', '11', '3', 'Ev güzel ama yola biraz uzak, araçsız gelmek zor. Yine de manzara her şeye değer.', '2026-11-13 08:43:02'),
('36', '8', '5', 'Fotoğraflardan bile güzeldi! Ev sahibi çok ilgiliydi, her şeyi düşünmüşler. Kesinlikle tekrar geleceğiz.', '2026-10-13 08:43:02'),
('36', '9', '4', 'Konum ve temizlik çok iyiydi. Mutfak biraz daha donanımlı olabilirdi ama genel olarak çok memnun kaldık.', '2026-09-05 08:43:02'),
('36', '10', '5', 'Fotoğraflardan bile güzeldi! Ev sahibi çok ilgiliydi, her şeyi düşünmüşler. Kesinlikle tekrar geleceğiz.', '2026-08-02 08:43:02'),
('37', '8', '5', 'Huzurlu, sakin ve çok konforlu. Tam aradığımız gibi bir yerdi, herkese tavsiye ederim.', '2026-11-18 08:43:02'),
('37', '9', '5', 'Her detay özenle hazırlanmış. Kahvaltı harikaydı, ev sahibinin önerileri de çok işimize yaradı.', '2026-10-13 08:43:02'),
('37', '10', '3', 'Ev güzel ama yola biraz uzak, araçsız gelmek zor. Yine de manzara her şeye değer.', '2026-09-04 08:43:02'),
('37', '11', '4', 'Güzel ve rahat bir ev. Girişte küçük bir gecikme yaşadık ama ev sahibi hemen ilgilendi.', '2026-08-07 08:43:02'),
('38', '9', '3', 'Ev güzel ama yola biraz uzak, araçsız gelmek zor. Yine de manzara her şeye değer.', '2026-11-10 08:43:02'),
('38', '10', '4', 'Güzel ve rahat bir ev. Girişte küçük bir gecikme yaşadık ama ev sahibi hemen ilgilendi.', '2026-10-16 08:43:02'),
('39', '10', '5', 'Manzara inanılmaz, ev tertemiz ve konumu mükemmel. Hayatımızın en güzel tatillerinden biriydi.', '2026-11-13 08:43:02'),
('39', '11', '5', 'Her detay özenle hazırlanmış. Kahvaltı harikaydı, ev sahibinin önerileri de çok işimize yaradı.', '2026-10-12 08:43:02'),
('39', '8', '3', 'Ev güzel ama yola biraz uzak, araçsız gelmek zor. Yine de manzara her şeye değer.', '2026-09-04 08:43:02'),
('39', '9', '4', 'Konum ve temizlik çok iyiydi. Mutfak biraz daha donanımlı olabilirdi ama genel olarak çok memnun kaldık.', '2026-08-02 08:43:02'),
('40', '11', '5', 'Fotoğraflardan bile güzeldi! Ev sahibi çok ilgiliydi, her şeyi düşünmüşler. Kesinlikle tekrar geleceğiz.', '2026-11-11 08:43:02'),
('40', '8', '5', 'Fotoğraflardan bile güzeldi! Ev sahibi çok ilgiliydi, her şeyi düşünmüşler. Kesinlikle tekrar geleceğiz.', '2026-10-14 08:43:02'),
('40', '9', '5', 'Huzurlu, sakin ve çok konforlu. Tam aradığımız gibi bir yerdi, herkese tavsiye ederim.', '2026-09-04 08:43:02'),
('41', '8', '5', 'Huzurlu, sakin ve çok konforlu. Tam aradığımız gibi bir yerdi, herkese tavsiye ederim.', '2026-11-17 08:43:02'),
('41', '9', '5', 'Fotoğraflardan bile güzeldi! Ev sahibi çok ilgiliydi, her şeyi düşünmüşler. Kesinlikle tekrar geleceğiz.', '2026-10-16 08:43:02'),
('41', '10', '5', 'Manzara inanılmaz, ev tertemiz ve konumu mükemmel. Hayatımızın en güzel tatillerinden biriydi.', '2026-09-05 08:43:02'),
('41', '11', '4', 'Konum ve temizlik çok iyiydi. Mutfak biraz daha donanımlı olabilirdi ama genel olarak çok memnun kaldık.', '2026-07-29 08:43:02'),
('42', '9', '4', 'Konum ve temizlik çok iyiydi. Mutfak biraz daha donanımlı olabilirdi ama genel olarak çok memnun kaldık.', '2026-11-20 08:43:02'),
('42', '10', '5', 'Huzurlu, sakin ve çok konforlu. Tam aradığımız gibi bir yerdi, herkese tavsiye ederim.', '2026-10-14 08:43:02'),
('42', '11', '3', 'Ev güzel ama yola biraz uzak, araçsız gelmek zor. Yine de manzara her şeye değer.', '2026-09-11 08:43:02'),
('42', '8', '4', 'Çok keyifli bir konaklamaydı. Sadece internet zaman zaman yavaşladı, onun dışında her şey harikaydı.', '2026-07-28 08:43:02'),
('43', '10', '3', 'Ev güzel ama yola biraz uzak, araçsız gelmek zor. Yine de manzara her şeye değer.', '2026-11-16 08:43:02'),
('43', '11', '4', 'Çok keyifli bir konaklamaydı. Sadece internet zaman zaman yavaşladı, onun dışında her şey harikaydı.', '2026-10-07 08:43:02'),
('44', '11', '3', 'Ev güzel ama yola biraz uzak, araçsız gelmek zor. Yine de manzara her şeye değer.', '2026-11-17 08:43:02'),
('44', '8', '3', 'Ev güzel ama yola biraz uzak, araçsız gelmek zor. Yine de manzara her şeye değer.', '2026-10-06 08:43:02'),
('44', '9', '5', 'Her detay özenle hazırlanmış. Kahvaltı harikaydı, ev sahibinin önerileri de çok işimize yaradı.', '2026-09-01 08:43:02'),
('44', '10', '5', 'Fotoğraflardan bile güzeldi! Ev sahibi çok ilgiliydi, her şeyi düşünmüşler. Kesinlikle tekrar geleceğiz.', '2026-08-01 08:43:02'),
('45', '8', '4', 'Çok keyifli bir konaklamaydı. Sadece internet zaman zaman yavaşladı, onun dışında her şey harikaydı.', '2026-11-10 08:43:02'),
('45', '9', '4', 'Güzel ve rahat bir ev. Girişte küçük bir gecikme yaşadık ama ev sahibi hemen ilgilendi.', '2026-10-08 08:43:02'),
('45', '10', '5', 'Her detay özenle hazırlanmış. Kahvaltı harikaydı, ev sahibinin önerileri de çok işimize yaradı.', '2026-09-06 08:43:02'),
('45', '11', '3', 'Ev güzel ama yola biraz uzak, araçsız gelmek zor. Yine de manzara her şeye değer.', '2026-08-03 08:43:02'),
('46', '9', '3', 'Ev güzel ama yola biraz uzak, araçsız gelmek zor. Yine de manzara her şeye değer.', '2026-11-11 08:43:02'),
('46', '10', '5', 'Huzurlu, sakin ve çok konforlu. Tam aradığımız gibi bir yerdi, herkese tavsiye ederim.', '2026-10-12 08:43:02'),
('46', '11', '5', 'Manzara inanılmaz, ev tertemiz ve konumu mükemmel. Hayatımızın en güzel tatillerinden biriydi.', '2026-09-05 08:43:02'),
('47', '10', '5', 'Fotoğraflardan bile güzeldi! Ev sahibi çok ilgiliydi, her şeyi düşünmüşler. Kesinlikle tekrar geleceğiz.', '2026-11-16 08:43:02'),
('47', '11', '3', 'Ev güzel ama yola biraz uzak, araçsız gelmek zor. Yine de manzara her şeye değer.', '2026-10-13 08:43:02'),
('48', '11', '5', 'Manzara inanılmaz, ev tertemiz ve konumu mükemmel. Hayatımızın en güzel tatillerinden biriydi.', '2026-11-17 08:43:02'),
('48', '8', '5', 'Fotoğraflardan bile güzeldi! Ev sahibi çok ilgiliydi, her şeyi düşünmüşler. Kesinlikle tekrar geleceğiz.', '2026-10-06 08:43:02'),
('48', '9', '4', 'Güzel ve rahat bir ev. Girişte küçük bir gecikme yaşadık ama ev sahibi hemen ilgilendi.', '2026-09-09 08:43:02'),
('49', '8', '5', 'Her detay özenle hazırlanmış. Kahvaltı harikaydı, ev sahibinin önerileri de çok işimize yaradı.', '2026-11-11 08:43:02'),
('49', '9', '4', 'Konum ve temizlik çok iyiydi. Mutfak biraz daha donanımlı olabilirdi ama genel olarak çok memnun kaldık.', '2026-10-08 08:43:02'),
('50', '9', '4', 'Konum ve temizlik çok iyiydi. Mutfak biraz daha donanımlı olabilirdi ama genel olarak çok memnun kaldık.', '2026-11-14 08:43:02'),
('50', '10', '4', 'Konum ve temizlik çok iyiydi. Mutfak biraz daha donanımlı olabilirdi ama genel olarak çok memnun kaldık.', '2026-10-09 08:43:02');

INSERT INTO reviews (listing_id, user_id, rating, comment, created_at) VALUES
('50', '11', '5', 'Manzara inanılmaz, ev tertemiz ve konumu mükemmel. Hayatımızın en güzel tatillerinden biriydi.', '2026-09-11 08:43:02'),
('51', '10', '5', 'Manzara inanılmaz, ev tertemiz ve konumu mükemmel. Hayatımızın en güzel tatillerinden biriydi.', '2026-11-16 08:43:02'),
('51', '11', '5', 'Huzurlu, sakin ve çok konforlu. Tam aradığımız gibi bir yerdi, herkese tavsiye ederim.', '2026-10-15 08:43:02'),
('51', '8', '5', 'Manzara inanılmaz, ev tertemiz ve konumu mükemmel. Hayatımızın en güzel tatillerinden biriydi.', '2026-09-11 08:43:02'),
('52', '11', '4', 'Konum ve temizlik çok iyiydi. Mutfak biraz daha donanımlı olabilirdi ama genel olarak çok memnun kaldık.', '2026-11-12 08:43:02'),
('52', '8', '4', 'Güzel ve rahat bir ev. Girişte küçük bir gecikme yaşadık ama ev sahibi hemen ilgilendi.', '2026-10-06 08:43:02'),
('52', '9', '5', 'Huzurlu, sakin ve çok konforlu. Tam aradığımız gibi bir yerdi, herkese tavsiye ederim.', '2026-09-02 08:43:02'),
('52', '10', '4', 'Çok keyifli bir konaklamaydı. Sadece internet zaman zaman yavaşladı, onun dışında her şey harikaydı.', '2026-07-29 08:43:02'),
('53', '8', '4', 'Konum ve temizlik çok iyiydi. Mutfak biraz daha donanımlı olabilirdi ama genel olarak çok memnun kaldık.', '2026-11-12 08:43:02'),
('53', '9', '4', 'Güzel ve rahat bir ev. Girişte küçük bir gecikme yaşadık ama ev sahibi hemen ilgilendi.', '2026-10-13 08:43:02'),
('54', '9', '5', 'Her detay özenle hazırlanmış. Kahvaltı harikaydı, ev sahibinin önerileri de çok işimize yaradı.', '2026-11-12 08:43:02'),
('54', '10', '3', 'Ev güzel ama yola biraz uzak, araçsız gelmek zor. Yine de manzara her şeye değer.', '2026-10-08 08:43:02'),
('55', '10', '5', 'Huzurlu, sakin ve çok konforlu. Tam aradığımız gibi bir yerdi, herkese tavsiye ederim.', '2026-11-15 08:43:02'),
('55', '11', '5', 'Huzurlu, sakin ve çok konforlu. Tam aradığımız gibi bir yerdi, herkese tavsiye ederim.', '2026-10-07 08:43:02'),
('55', '8', '4', 'Güzel ve rahat bir ev. Girişte küçük bir gecikme yaşadık ama ev sahibi hemen ilgilendi.', '2026-09-05 08:43:02'),
('56', '11', '4', 'Güzel ve rahat bir ev. Girişte küçük bir gecikme yaşadık ama ev sahibi hemen ilgilendi.', '2026-11-20 08:43:02'),
('56', '8', '3', 'Ev güzel ama yola biraz uzak, araçsız gelmek zor. Yine de manzara her şeye değer.', '2026-10-10 08:43:02'),
('56', '9', '3', 'Ev güzel ama yola biraz uzak, araçsız gelmek zor. Yine de manzara her şeye değer.', '2026-09-07 08:43:02'),
('57', '8', '4', 'Çok keyifli bir konaklamaydı. Sadece internet zaman zaman yavaşladı, onun dışında her şey harikaydı.', '2026-11-16 08:43:02'),
('57', '9', '5', 'Her detay özenle hazırlanmış. Kahvaltı harikaydı, ev sahibinin önerileri de çok işimize yaradı.', '2026-10-13 08:43:02'),
('57', '10', '5', 'Fotoğraflardan bile güzeldi! Ev sahibi çok ilgiliydi, her şeyi düşünmüşler. Kesinlikle tekrar geleceğiz.', '2026-09-07 08:43:02'),
('57', '11', '5', 'Manzara inanılmaz, ev tertemiz ve konumu mükemmel. Hayatımızın en güzel tatillerinden biriydi.', '2026-08-07 08:43:02'),
('58', '9', '5', 'Her detay özenle hazırlanmış. Kahvaltı harikaydı, ev sahibinin önerileri de çok işimize yaradı.', '2026-11-16 08:43:02'),
('58', '10', '5', 'Huzurlu, sakin ve çok konforlu. Tam aradığımız gibi bir yerdi, herkese tavsiye ederim.', '2026-10-10 08:43:02'),
('59', '10', '4', 'Konum ve temizlik çok iyiydi. Mutfak biraz daha donanımlı olabilirdi ama genel olarak çok memnun kaldık.', '2026-11-15 08:43:02'),
('59', '11', '5', 'Her detay özenle hazırlanmış. Kahvaltı harikaydı, ev sahibinin önerileri de çok işimize yaradı.', '2026-10-16 08:43:02'),
('59', '8', '4', 'Güzel ve rahat bir ev. Girişte küçük bir gecikme yaşadık ama ev sahibi hemen ilgilendi.', '2026-09-08 08:43:02'),
('60', '11', '5', 'Her detay özenle hazırlanmış. Kahvaltı harikaydı, ev sahibinin önerileri de çok işimize yaradı.', '2026-11-15 08:43:02'),
('60', '8', '4', 'Çok keyifli bir konaklamaydı. Sadece internet zaman zaman yavaşladı, onun dışında her şey harikaydı.', '2026-10-14 08:43:02'),
('60', '9', '5', 'Manzara inanılmaz, ev tertemiz ve konumu mükemmel. Hayatımızın en güzel tatillerinden biriydi.', '2026-09-07 08:43:02'),
('60', '10', '4', 'Güzel ve rahat bir ev. Girişte küçük bir gecikme yaşadık ama ev sahibi hemen ilgilendi.', '2026-08-04 08:43:02'),
('61', '8', '5', 'Manzara inanılmaz, ev tertemiz ve konumu mükemmel. Hayatımızın en güzel tatillerinden biriydi.', '2026-11-17 08:43:02'),
('61', '9', '4', 'Güzel ve rahat bir ev. Girişte küçük bir gecikme yaşadık ama ev sahibi hemen ilgilendi.', '2026-10-12 08:43:02'),
('61', '10', '5', 'Huzurlu, sakin ve çok konforlu. Tam aradığımız gibi bir yerdi, herkese tavsiye ederim.', '2026-09-03 08:43:02'),
('62', '9', '5', 'Fotoğraflardan bile güzeldi! Ev sahibi çok ilgiliydi, her şeyi düşünmüşler. Kesinlikle tekrar geleceğiz.', '2026-11-13 08:43:02'),
('62', '10', '5', 'Her detay özenle hazırlanmış. Kahvaltı harikaydı, ev sahibinin önerileri de çok işimize yaradı.', '2026-10-10 08:43:02'),
('63', '10', '4', 'Çok keyifli bir konaklamaydı. Sadece internet zaman zaman yavaşladı, onun dışında her şey harikaydı.', '2026-11-17 08:43:02'),
('63', '11', '5', 'Huzurlu, sakin ve çok konforlu. Tam aradığımız gibi bir yerdi, herkese tavsiye ederim.', '2026-10-09 08:43:02'),
('63', '8', '4', 'Çok keyifli bir konaklamaydı. Sadece internet zaman zaman yavaşladı, onun dışında her şey harikaydı.', '2026-09-09 08:43:02'),
('64', '11', '4', 'Konum ve temizlik çok iyiydi. Mutfak biraz daha donanımlı olabilirdi ama genel olarak çok memnun kaldık.', '2026-11-18 08:43:02'),
('64', '8', '5', 'Her detay özenle hazırlanmış. Kahvaltı harikaydı, ev sahibinin önerileri de çok işimize yaradı.', '2026-10-09 08:43:02'),
('65', '8', '5', 'Huzurlu, sakin ve çok konforlu. Tam aradığımız gibi bir yerdi, herkese tavsiye ederim.', '2026-11-15 08:43:02'),
('65', '9', '5', 'Manzara inanılmaz, ev tertemiz ve konumu mükemmel. Hayatımızın en güzel tatillerinden biriydi.', '2026-10-09 08:43:02'),
('65', '10', '5', 'Fotoğraflardan bile güzeldi! Ev sahibi çok ilgiliydi, her şeyi düşünmüşler. Kesinlikle tekrar geleceğiz.', '2026-09-10 08:43:02'),
('66', '9', '5', 'Her detay özenle hazırlanmış. Kahvaltı harikaydı, ev sahibinin önerileri de çok işimize yaradı.', '2026-11-17 08:43:02'),
('66', '10', '4', 'Güzel ve rahat bir ev. Girişte küçük bir gecikme yaşadık ama ev sahibi hemen ilgilendi.', '2026-10-08 08:43:02'),
('66', '11', '5', 'Her detay özenle hazırlanmış. Kahvaltı harikaydı, ev sahibinin önerileri de çok işimize yaradı.', '2026-09-08 08:43:02'),
('67', '10', '5', 'Huzurlu, sakin ve çok konforlu. Tam aradığımız gibi bir yerdi, herkese tavsiye ederim.', '2026-11-16 08:43:02'),
('67', '11', '3', 'Ev güzel ama yola biraz uzak, araçsız gelmek zor. Yine de manzara her şeye değer.', '2026-10-13 08:43:02'),
('67', '8', '5', 'Huzurlu, sakin ve çok konforlu. Tam aradığımız gibi bir yerdi, herkese tavsiye ederim.', '2026-09-09 08:43:02');

INSERT INTO reviews (listing_id, user_id, rating, comment, created_at) VALUES
('68', '11', '5', 'Fotoğraflardan bile güzeldi! Ev sahibi çok ilgiliydi, her şeyi düşünmüşler. Kesinlikle tekrar geleceğiz.', '2026-11-19 08:43:02'),
('68', '8', '5', 'Manzara inanılmaz, ev tertemiz ve konumu mükemmel. Hayatımızın en güzel tatillerinden biriydi.', '2026-10-08 08:43:02'),
('68', '9', '5', 'Her detay özenle hazırlanmış. Kahvaltı harikaydı, ev sahibinin önerileri de çok işimize yaradı.', '2026-09-04 08:43:02'),
('69', '8', '4', 'Güzel ve rahat bir ev. Girişte küçük bir gecikme yaşadık ama ev sahibi hemen ilgilendi.', '2026-11-20 08:43:02'),
('69', '9', '5', 'Huzurlu, sakin ve çok konforlu. Tam aradığımız gibi bir yerdi, herkese tavsiye ederim.', '2026-10-13 08:43:02'),
('70', '9', '4', 'Konum ve temizlik çok iyiydi. Mutfak biraz daha donanımlı olabilirdi ama genel olarak çok memnun kaldık.', '2026-11-14 08:43:02'),
('70', '10', '5', 'Fotoğraflardan bile güzeldi! Ev sahibi çok ilgiliydi, her şeyi düşünmüşler. Kesinlikle tekrar geleceğiz.', '2026-10-14 08:43:02'),
('70', '11', '5', 'Her detay özenle hazırlanmış. Kahvaltı harikaydı, ev sahibinin önerileri de çok işimize yaradı.', '2026-09-08 08:43:02'),
('71', '10', '4', 'Çok keyifli bir konaklamaydı. Sadece internet zaman zaman yavaşladı, onun dışında her şey harikaydı.', '2026-11-10 08:43:02'),
('71', '11', '5', 'Fotoğraflardan bile güzeldi! Ev sahibi çok ilgiliydi, her şeyi düşünmüşler. Kesinlikle tekrar geleceğiz.', '2026-10-11 08:43:02'),
('71', '8', '4', 'Çok keyifli bir konaklamaydı. Sadece internet zaman zaman yavaşladı, onun dışında her şey harikaydı.', '2026-09-06 08:43:02'),
('72', '11', '5', 'Huzurlu, sakin ve çok konforlu. Tam aradığımız gibi bir yerdi, herkese tavsiye ederim.', '2026-11-11 08:43:02'),
('72', '8', '3', 'Ev güzel ama yola biraz uzak, araçsız gelmek zor. Yine de manzara her şeye değer.', '2026-10-06 08:43:02'),
('72', '9', '5', 'Her detay özenle hazırlanmış. Kahvaltı harikaydı, ev sahibinin önerileri de çok işimize yaradı.', '2026-09-03 08:43:02'),
('72', '10', '5', 'Her detay özenle hazırlanmış. Kahvaltı harikaydı, ev sahibinin önerileri de çok işimize yaradı.', '2026-08-01 08:43:02'),
('73', '8', '5', 'Huzurlu, sakin ve çok konforlu. Tam aradığımız gibi bir yerdi, herkese tavsiye ederim.', '2026-11-13 08:43:02'),
('73', '9', '4', 'Konum ve temizlik çok iyiydi. Mutfak biraz daha donanımlı olabilirdi ama genel olarak çok memnun kaldık.', '2026-10-07 08:43:02'),
('73', '10', '4', 'Çok keyifli bir konaklamaydı. Sadece internet zaman zaman yavaşladı, onun dışında her şey harikaydı.', '2026-09-01 08:43:02'),
('73', '11', '4', 'Çok keyifli bir konaklamaydı. Sadece internet zaman zaman yavaşladı, onun dışında her şey harikaydı.', '2026-08-07 08:43:02'),
('74', '9', '3', 'Ev güzel ama yola biraz uzak, araçsız gelmek zor. Yine de manzara her şeye değer.', '2026-11-20 08:43:02'),
('74', '10', '5', 'Huzurlu, sakin ve çok konforlu. Tam aradığımız gibi bir yerdi, herkese tavsiye ederim.', '2026-10-15 08:43:02'),
('74', '11', '5', 'Manzara inanılmaz, ev tertemiz ve konumu mükemmel. Hayatımızın en güzel tatillerinden biriydi.', '2026-09-10 08:43:02'),
('75', '10', '4', 'Çok keyifli bir konaklamaydı. Sadece internet zaman zaman yavaşladı, onun dışında her şey harikaydı.', '2026-11-18 08:43:02'),
('75', '11', '5', 'Huzurlu, sakin ve çok konforlu. Tam aradığımız gibi bir yerdi, herkese tavsiye ederim.', '2026-10-10 08:43:02'),
('76', '11', '5', 'Her detay özenle hazırlanmış. Kahvaltı harikaydı, ev sahibinin önerileri de çok işimize yaradı.', '2026-11-18 08:43:02'),
('76', '8', '3', 'Ev güzel ama yola biraz uzak, araçsız gelmek zor. Yine de manzara her şeye değer.', '2026-10-14 08:43:02'),
('76', '9', '4', 'Çok keyifli bir konaklamaydı. Sadece internet zaman zaman yavaşladı, onun dışında her şey harikaydı.', '2026-09-03 08:43:02'),
('77', '8', '4', 'Çok keyifli bir konaklamaydı. Sadece internet zaman zaman yavaşladı, onun dışında her şey harikaydı.', '2026-11-13 08:43:02'),
('77', '9', '3', 'Ev güzel ama yola biraz uzak, araçsız gelmek zor. Yine de manzara her şeye değer.', '2026-10-15 08:43:02'),
('77', '10', '4', 'Güzel ve rahat bir ev. Girişte küçük bir gecikme yaşadık ama ev sahibi hemen ilgilendi.', '2026-09-10 08:43:02'),
('77', '11', '5', 'Her detay özenle hazırlanmış. Kahvaltı harikaydı, ev sahibinin önerileri de çok işimize yaradı.', '2026-07-31 08:43:02'),
('78', '9', '4', 'Çok keyifli bir konaklamaydı. Sadece internet zaman zaman yavaşladı, onun dışında her şey harikaydı.', '2026-11-18 08:43:02'),
('78', '10', '5', 'Her detay özenle hazırlanmış. Kahvaltı harikaydı, ev sahibinin önerileri de çok işimize yaradı.', '2026-10-09 08:43:02'),
('78', '11', '3', 'Ev güzel ama yola biraz uzak, araçsız gelmek zor. Yine de manzara her şeye değer.', '2026-09-09 08:43:02'),
('79', '10', '5', 'Manzara inanılmaz, ev tertemiz ve konumu mükemmel. Hayatımızın en güzel tatillerinden biriydi.', '2026-11-13 08:43:02'),
('79', '11', '5', 'Fotoğraflardan bile güzeldi! Ev sahibi çok ilgiliydi, her şeyi düşünmüşler. Kesinlikle tekrar geleceğiz.', '2026-10-11 08:43:02'),
('80', '11', '4', 'Güzel ve rahat bir ev. Girişte küçük bir gecikme yaşadık ama ev sahibi hemen ilgilendi.', '2026-11-16 08:43:02'),
('80', '8', '5', 'Fotoğraflardan bile güzeldi! Ev sahibi çok ilgiliydi, her şeyi düşünmüşler. Kesinlikle tekrar geleceğiz.', '2026-10-08 08:43:02'),
('80', '9', '5', 'Manzara inanılmaz, ev tertemiz ve konumu mükemmel. Hayatımızın en güzel tatillerinden biriydi.', '2026-09-02 08:43:02'),
('81', '8', '4', 'Çok keyifli bir konaklamaydı. Sadece internet zaman zaman yavaşladı, onun dışında her şey harikaydı.', '2026-11-17 08:43:02'),
('81', '9', '3', 'Ev güzel ama yola biraz uzak, araçsız gelmek zor. Yine de manzara her şeye değer.', '2026-10-15 08:43:02'),
('82', '9', '5', 'Manzara inanılmaz, ev tertemiz ve konumu mükemmel. Hayatımızın en güzel tatillerinden biriydi.', '2026-11-14 08:43:02'),
('82', '10', '5', 'Huzurlu, sakin ve çok konforlu. Tam aradığımız gibi bir yerdi, herkese tavsiye ederim.', '2026-10-07 08:43:02'),
('82', '11', '3', 'Ev güzel ama yola biraz uzak, araçsız gelmek zor. Yine de manzara her şeye değer.', '2026-09-03 08:43:02'),
('82', '8', '5', 'Her detay özenle hazırlanmış. Kahvaltı harikaydı, ev sahibinin önerileri de çok işimize yaradı.', '2026-07-29 08:43:02'),
('83', '10', '3', 'Ev güzel ama yola biraz uzak, araçsız gelmek zor. Yine de manzara her şeye değer.', '2026-11-17 08:43:02'),
('83', '11', '3', 'Ev güzel ama yola biraz uzak, araçsız gelmek zor. Yine de manzara her şeye değer.', '2026-10-12 08:43:02'),
('83', '8', '3', 'Ev güzel ama yola biraz uzak, araçsız gelmek zor. Yine de manzara her şeye değer.', '2026-09-05 08:43:02'),
('83', '9', '5', 'Huzurlu, sakin ve çok konforlu. Tam aradığımız gibi bir yerdi, herkese tavsiye ederim.', '2026-08-05 08:43:02'),
('84', '11', '4', 'Çok keyifli bir konaklamaydı. Sadece internet zaman zaman yavaşladı, onun dışında her şey harikaydı.', '2026-11-10 08:43:02');

INSERT INTO reviews (listing_id, user_id, rating, comment, created_at) VALUES
('84', '8', '5', 'Manzara inanılmaz, ev tertemiz ve konumu mükemmel. Hayatımızın en güzel tatillerinden biriydi.', '2026-10-10 08:43:02'),
('84', '9', '4', 'Güzel ve rahat bir ev. Girişte küçük bir gecikme yaşadık ama ev sahibi hemen ilgilendi.', '2026-09-05 08:43:02'),
('85', '8', '5', 'Fotoğraflardan bile güzeldi! Ev sahibi çok ilgiliydi, her şeyi düşünmüşler. Kesinlikle tekrar geleceğiz.', '2026-11-18 08:43:02'),
('85', '9', '5', 'Huzurlu, sakin ve çok konforlu. Tam aradığımız gibi bir yerdi, herkese tavsiye ederim.', '2026-10-14 08:43:02');

INSERT INTO favorites (user_id, listing_id) VALUES
('7', '3'),
('7', '9'),
('7', '6');
