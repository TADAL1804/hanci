<?php
require 'db.php';
girisKontrol();

$q = $db->prepare('SELECT l.*, (SELECT path FROM images WHERE listing_id = l.id ORDER BY id LIMIT 1) AS resim FROM favorites f JOIN listings l ON l.id = f.listing_id WHERE f.user_id = ?');
$q->execute([$_SESSION['user']['id']]);
$ilanlar = $q->fetchAll();

$baslik = 'Favorilerim - Hancı';
require 'header.php';
?>
<div class="kutu">
    <h1>Favorilerim</h1>

    <?php if (!$ilanlar): ?>
        <div class="panel">Favori ilanın yok. Beğendiğin ilanlarda "Favorilere ekle" butonuna bas.</div>
    <?php endif; ?>

    <?php foreach ($ilanlar as $i): ?>
        <div class="ilan">
            <img src="<?= e($i['resim']) ?>" alt="">
            <div class="orta">
                <a href="ilan.php?id=<?= $i['id'] ?>" class="baslik"><?= e($i['title']) ?></a>
                <div class="gri" style="margin: 5px 0"><?= e($i['city']) ?> · <?= $i['max_guests'] ?> kişi</div>
            </div>
            <div class="sag">
                <div><span class="fiyat"><?= para($i['price']) ?></span><br><span class="gri kucuk">gecelik</span></div>
                <a href="ilan.php?id=<?= $i['id'] ?>" class="btn btn-kucuk">İncele</a>
            </div>
        </div>
    <?php endforeach; ?>
</div>
</body>
</html>
