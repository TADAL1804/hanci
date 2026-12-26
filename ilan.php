<?php
require 'db.php';

$id = (int)($_GET['id'] ?? 0);
$q = $db->prepare('SELECT l.*, u.name AS ev_sahibi, (SELECT COUNT(*) FROM listings WHERE host_id = l.host_id) AS ilan_sayisi FROM listings l JOIN users u ON u.id = l.host_id WHERE l.id = ?');
$q->execute([$id]);
$ilan = $q->fetch();

if (!$ilan) {
    header('Location: index.php');
    exit;
}

$user = $_SESSION['user'] ?? null;
$hata = '';
$mesaj = '';

$giris = $_POST['giris'] ?? $_GET['giris'] ?? '';
$cikis = $_POST['cikis'] ?? $_GET['cikis'] ?? '';
$kisi = (int)($_POST['kisi'] ?? $_GET['kisi'] ?? 1);
$odeme = $_POST['odeme'] ?? 'kart';

$gece = 0;
if ($giris != '' && $cikis != '' && $cikis > $giris) {
    $gece = (strtotime($cikis) - strtotime($giris)) / 86400;
}
$araToplam = $gece * $ilan['price'];
$temizlik = $gece > 0 ? $ilan['cleaning_fee'] : 0;
$hizmet = round(($araToplam + $temizlik) * 0.12);
$toplam = $araToplam + $temizlik + $hizmet;

if ($_SERVER['REQUEST_METHOD'] == 'POST' && $user) {
    if (isset($_POST['favori'])) {
        $q = $db->prepare('SELECT COUNT(*) FROM favorites WHERE user_id = ? AND listing_id = ?');
        $q->execute([$user['id'], $id]);
        if ($q->fetchColumn()) {
            $db->prepare('DELETE FROM favorites WHERE user_id = ? AND listing_id = ?')->execute([$user['id'], $id]);
        } else {
            $db->prepare('INSERT INTO favorites (user_id, listing_id) VALUES (?, ?)')->execute([$user['id'], $id]);
        }
        header("Location: ilan.php?id=$id");
        exit;
    }

    if (isset($_POST['yorum'])) {
        $puan = (int)$_POST['puan'];
        $yorum = trim($_POST['yorum']);
        $q = $db->prepare("SELECT COUNT(*) FROM bookings WHERE listing_id = ? AND user_id = ? AND status = 'onaylandi' AND check_out <= CURDATE()");
        $q->execute([$id, $user['id']]);
        if (!$q->fetchColumn()) {
            $hata = 'Sadece burada kalmış olanlar yorum yazabilir.';
        } elseif ($puan < 1 || $puan > 5 || $yorum == '') {
            $hata = 'Puan ve yorum boş olamaz.';
        } else {
            $db->prepare('INSERT INTO reviews (listing_id, user_id, rating, comment) VALUES (?, ?, ?, ?)')->execute([$id, $user['id'], $puan, $yorum]);
            header("Location: ilan.php?id=$id");
            exit;
        }
    }

    if (isset($_POST['rezervasyon'])) {
        $q = $db->prepare("SELECT COUNT(*) FROM bookings WHERE listing_id = ? AND status IN ('beklemede','onaylandi') AND check_in < ? AND check_out > ?");
        $q->execute([$id, $cikis, $giris]);

        if ($ilan['host_id'] == $user['id']) {
            $hata = 'Kendi ilanına rezervasyon yapamazsın.';
        } elseif ($gece < 1) {
            $hata = 'Çıkış tarihi giriş tarihinden sonra olmalı.';
        } elseif ($giris < date('Y-m-d')) {
            $hata = 'Geçmiş bir tarih seçemezsin.';
        } elseif ($kisi < 1 || $kisi > $ilan['max_guests']) {
            $hata = 'Bu ev en fazla ' . $ilan['max_guests'] . ' kişilik.';
        } elseif (!isset($odemeler[$odeme])) {
            $hata = 'Ödeme yöntemi seç.';
        } elseif ($q->fetchColumn()) {
            $hata = 'Bu tarihler dolu, başka tarih dene.';
        } else {
            $durum = $ilan['instant_book'] ? 'onaylandi' : 'beklemede';
            $q = $db->prepare('INSERT INTO bookings (listing_id, user_id, check_in, check_out, guests, total, payment_method, status) VALUES (?, ?, ?, ?, ?, ?, ?, ?)');
            $q->execute([$id, $user['id'], $giris, $cikis, $kisi, $toplam, $odeme, $durum]);
            header('Location: rezervasyonlarim.php?yeni=1');
            exit;
        }
    }
}

$q = $db->prepare('SELECT path FROM images WHERE listing_id = ? ORDER BY id LIMIT 3');
$q->execute([$id]);
$resimler = $q->fetchAll(PDO::FETCH_COLUMN);

$q = $db->prepare('SELECT r.*, u.name FROM reviews r JOIN users u ON u.id = r.user_id WHERE r.listing_id = ? ORDER BY r.created_at DESC');
$q->execute([$id]);
$yorumlar = $q->fetchAll();

$puanOrt = 0;
if ($yorumlar) {
    $puanOrt = array_sum(array_column($yorumlar, 'rating')) / count($yorumlar);
}

$favori = false;
if ($user) {
    $q = $db->prepare('SELECT COUNT(*) FROM favorites WHERE user_id = ? AND listing_id = ?');
    $q->execute([$user['id'], $id]);
    $favori = $q->fetchColumn() > 0;
}

$dolu = $db->prepare("SELECT check_in, check_out FROM bookings WHERE listing_id = ? AND status IN ('beklemede','onaylandi') AND check_out >= CURDATE() ORDER BY check_in LIMIT 5");
$dolu->execute([$id]);
$doluTarihler = $dolu->fetchAll();

$baslik = $ilan['title'] . ' - Hancı';
require 'header.php';
?>
<div class="kutu">
    <a href="index.php">← İlanlara dön</a>

    <div class="resimler">
        <?php foreach ($resimler as $r): ?>
            <img src="<?= e($r) ?>" alt="">
        <?php endforeach; ?>
    </div>

    <?php if ($hata): ?>
        <div class="hata"><?= e($hata) ?></div>
    <?php endif; ?>

    <div class="iki-kolon">
        <div class="sol">
            <h1><?= e($ilan['title']) ?></h1>
            <div class="gri">
                <?= e($ilan['city']) ?> · <?= $ilan['max_guests'] ?> kişi · <?= $ilan['bedrooms'] ?> yatak odası · <?= $ilan['bathrooms'] ?> banyo
                <?php if ($yorumlar): ?>
                    · ★ <?= number_format($puanOrt, 1, ',', '') ?>
                <?php endif; ?>
            </div>

            <?php if ($user): ?>
                <form method="post" style="margin-top: 10px">
                    <button name="favori" class="btn btn-gri btn-kucuk"><?= $favori ? '♥ Favorilerden çıkar' : '♡ Favorilere ekle' ?></button>
                </form>
            <?php endif; ?>

            <p style="line-height: 1.6"><?= nl2br(e($ilan['description'])) ?></p>

            <h3>Olanaklar</h3>
            <?php
            $liste = [];
            foreach (explode(',', $ilan['amenities']) as $o) {
                if (isset($olanaklar[$o])) {
                    $liste[] = $olanaklar[$o];
                }
            }
            ?>
            <p><?= $liste ? implode(', ', $liste) : 'Belirtilmemiş' ?></p>

            <h3>Ev sahibi</h3>
            <p><?= e($ilan['ev_sahibi']) ?> (<?= $ilan['ilan_sayisi'] ?> ilan)</p>

            <h3>Yorumlar (<?= count($yorumlar) ?>)</h3>
            <?php if (!$yorumlar): ?>
                <p class="gri">Henüz yorum yok.</p>
            <?php endif; ?>
            <?php foreach ($yorumlar as $y): ?>
                <div class="yorum">
                    <b><?= e($y['name']) ?></b>
                    <span class="yildiz"><?= str_repeat('★', $y['rating']) ?></span>
                    <span class="gri kucuk"><?= tarih($y['created_at']) ?></span><br>
                    <span style="line-height: 1.6"><?= e($y['comment']) ?></span>
                </div>
            <?php endforeach; ?>

            <?php if ($user): ?>
                <form method="post" class="panel" style="margin-top: 14px">
                    <b>Yorum yaz</b>
                    <p class="gri kucuk" style="margin: 4px 0 10px">Burada kaldıysan yorum yazabilirsin.</p>
                    <select name="puan">
                        <option value="5">5 yıldız</option>
                        <option value="4">4 yıldız</option>
                        <option value="3">3 yıldız</option>
                        <option value="2">2 yıldız</option>
                        <option value="1">1 yıldız</option>
                    </select>
                    <textarea name="yorum" rows="3" style="margin: 8px 0"></textarea>
                    <button class="btn btn-mavi btn-kucuk">Gönder</button>
                </form>
            <?php endif; ?>
        </div>

        <form method="post" class="rez-kutu">
            <div style="font-size: 22px; font-weight: bold; color: #1f6f8b"><?= para($ilan['price']) ?> <span class="gri" style="font-size: 14px; font-weight: normal">/ gece</span></div>
            <?php if ($ilan['instant_book']): ?>
                <div class="kucuk" style="color: #1d5e2b; margin-top: 4px">Anında onay</div>
            <?php endif; ?>
            <hr style="border: 0; border-top: 1px solid #ddd; margin: 12px 0 4px">

            <label for="giris">Giriş</label>
            <input type="date" id="giris" name="giris" value="<?= e($giris) ?>" required>
            <label for="cikis">Çıkış</label>
            <input type="date" id="cikis" name="cikis" value="<?= e($cikis) ?>" required>
            <label for="kisi">Kişi</label>
            <input type="number" id="kisi" name="kisi" min="1" max="<?= $ilan['max_guests'] ?>" value="<?= $kisi ?>">
            <label for="odeme">Ödeme yöntemi</label>
            <select id="odeme" name="odeme">
                <?php foreach ($odemeler as $kod => $ad): ?>
                    <option value="<?= $kod ?>" <?= $odeme == $kod ? 'selected' : '' ?>><?= $ad ?></option>
                <?php endforeach; ?>
            </select>

            <?php if ($gece > 0): ?>
                <div style="margin-top: 14px">
                    <p><?= $gece ?> gece: <?= para($araToplam) ?></p>
                    <p>Temizlik: <?= para($temizlik) ?></p>
                    <p>Hizmet bedeli: <?= para($hizmet) ?></p>
                    <p style="font-size: 18px"><b>Toplam: <?= para($toplam) ?></b></p>
                </div>
            <?php endif; ?>

            <?php if ($user): ?>
                <button name="rezervasyon" class="btn">Rezervasyon yap</button>
            <?php else: ?>
                <a href="giris.php" class="btn">Rezervasyon için giriş yap</a>
            <?php endif; ?>
            <button formmethod="get" formaction="ilan.php" name="id" value="<?= $id ?>" class="btn btn-gri btn-kucuk" style="margin-top: 8px">Fiyatı hesapla</button>

            <?php if ($doluTarihler): ?>
                <p class="gri kucuk" style="margin-top: 14px">Dolu tarihler:</p>
                <?php foreach ($doluTarihler as $d): ?>
                    <p class="gri kucuk"><?= tarih($d['check_in']) ?> - <?= tarih($d['check_out']) ?></p>
                <?php endforeach; ?>
            <?php endif; ?>
        </form>
    </div>
</div>
</body>
</html>
