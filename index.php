<?php
require 'db.php';

$sehir = trim($_GET['sehir'] ?? '');
$giris = $_GET['giris'] ?? '';
$cikis = $_GET['cikis'] ?? '';
$kisi = (int)($_GET['kisi'] ?? 0);
$kategori = $_GET['kategori'] ?? '';
$sayfa = max(1, (int)($_GET['sayfa'] ?? 1));

$where = [];
$params = [];

if ($sehir != '') {
    $where[] = '(l.city LIKE ? OR l.title LIKE ?)';
    $params[] = "%$sehir%";
    $params[] = "%$sehir%";
}
if (isset($kategoriler[$kategori])) {
    $where[] = 'l.category = ?';
    $params[] = $kategori;
}
if ($kisi > 0) {
    $where[] = 'l.max_guests >= ?';
    $params[] = $kisi;
}
if ($giris != '' && $cikis != '' && $giris < $cikis) {
    $where[] = "l.id NOT IN (SELECT listing_id FROM bookings WHERE status IN ('beklemede','onaylandi') AND check_in < ? AND check_out > ?)";
    $params[] = $cikis;
    $params[] = $giris;
}

$sql = 'FROM listings l';
if ($where) {
    $sql .= ' WHERE ' . implode(' AND ', $where);
}

$q = $db->prepare("SELECT COUNT(*) $sql");
$q->execute($params);
$toplam = $q->fetchColumn();
$sayfaSayisi = max(1, ceil($toplam / 10));
$baslangic = ($sayfa - 1) * 10;

$q = $db->prepare("SELECT l.*,
    (SELECT path FROM images WHERE listing_id = l.id ORDER BY id LIMIT 1) AS resim,
    (SELECT AVG(rating) FROM reviews WHERE listing_id = l.id) AS puan,
    (SELECT COUNT(*) FROM reviews WHERE listing_id = l.id) AS yorum_sayisi
    $sql ORDER BY yorum_sayisi DESC, l.id LIMIT 10 OFFSET $baslangic");
$q->execute($params);
$ilanlar = $q->fetchAll();

$link = $_GET;
unset($link['sayfa']);

require 'header.php';
?>
<div class="arama">
    <form method="get" class="kutu">
        <?php if ($kategori != ''): ?>
            <input type="hidden" name="kategori" value="<?= e($kategori) ?>">
        <?php endif; ?>
        <input type="text" name="sehir" placeholder="Nereye gidiyorsun?" value="<?= e($sehir) ?>">
        <input type="date" name="giris" title="Giriş tarihi" value="<?= e($giris) ?>">
        <input type="date" name="cikis" title="Çıkış tarihi" value="<?= e($cikis) ?>">
        <input type="number" name="kisi" min="1" placeholder="Kişi" value="<?= $kisi ?: '' ?>">
        <button class="btn">Ara</button>
    </form>
</div>

<div class="kutu">
    <div class="kategoriler">
        <?php $k = $link; unset($k['kategori']); ?>
        <a href="?<?= e(http_build_query($k)) ?>" class="<?= $kategori == '' ? 'secili' : '' ?>">Hepsi</a>
        <?php foreach ($kategoriler as $kod => $ad): ?>
            <?php $k['kategori'] = $kod; ?>
            <a href="?<?= e(http_build_query($k)) ?>" class="<?= $kategori == $kod ? 'secili' : '' ?>"><?= $ad ?></a>
        <?php endforeach; ?>
    </div>

    <p class="gri"><?= $toplam ?> ilan bulundu</p>

    <?php if (!$ilanlar): ?>
        <div class="panel">Aradığın kriterlere uygun ilan yok.</div>
    <?php endif; ?>

    <?php foreach ($ilanlar as $i): ?>
        <div class="ilan">
            <img src="<?= e($i['resim']) ?>" alt="">
            <div class="orta">
                <a href="ilan.php?id=<?= $i['id'] ?>" class="baslik"><?= e($i['title']) ?></a>
                <div class="gri" style="margin: 5px 0"><?= e($i['city']) ?> · <?= $i['max_guests'] ?> kişi</div>
                <?php if ($i['yorum_sayisi'] > 0): ?>
                    <div>★ <?= number_format($i['puan'], 1, ',', '') ?> <span class="gri kucuk">(<?= $i['yorum_sayisi'] ?> yorum)</span></div>
                <?php else: ?>
                    <div class="gri kucuk">Henüz yorum yok</div>
                <?php endif; ?>
            </div>
            <div class="sag">
                <div><span class="fiyat"><?= para($i['price']) ?></span><br><span class="gri kucuk">gecelik</span></div>
                <a href="ilan.php?id=<?= $i['id'] ?>" class="btn btn-kucuk">İncele</a>
            </div>
        </div>
    <?php endforeach; ?>

    <?php if ($sayfaSayisi > 1): ?>
        <div class="sayfalar">
            Sayfa:
            <?php for ($s = 1; $s <= $sayfaSayisi; $s++): ?>
                <?php if ($s == $sayfa): ?>
                    <b><?= $s ?></b>
                <?php else: ?>
                    <?php $link['sayfa'] = $s; ?>
                    <a href="?<?= e(http_build_query($link)) ?>"><?= $s ?></a>
                <?php endif; ?>
            <?php endfor; ?>
        </div>
    <?php endif; ?>
</div>
</body>
</html>
