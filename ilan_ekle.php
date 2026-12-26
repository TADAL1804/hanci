<?php
require 'db.php';
girisKontrol();

if ($_SESSION['user']['role'] != 'evsahibi') {
    header('Location: index.php');
    exit;
}

$userId = $_SESSION['user']['id'];
$id = (int)($_GET['id'] ?? 0);
$hata = '';

$ilan = [
    'title' => '', 'description' => '', 'category' => 'sahil', 'city' => '',
    'price' => '', 'cleaning_fee' => 0, 'max_guests' => 2, 'bedrooms' => 1,
    'bathrooms' => 1, 'amenities' => '', 'instant_book' => 0
];

if ($id) {
    $q = $db->prepare('SELECT * FROM listings WHERE id = ? AND host_id = ?');
    $q->execute([$id, $userId]);
    $ilan = $q->fetch();
    if (!$ilan) {
        header('Location: evsahibi.php');
        exit;
    }
}

if (isset($_POST['resim_sil'])) {
    $q = $db->prepare('SELECT i.* FROM images i JOIN listings l ON l.id = i.listing_id WHERE i.id = ? AND l.host_id = ?');
    $q->execute([$_POST['resim_sil'], $userId]);
    $r = $q->fetch();
    if ($r) {
        if (strpos($r['path'], 'uploads/') === 0 && file_exists($r['path'])) {
            unlink($r['path']);
        }
        $db->prepare('DELETE FROM images WHERE id = ?')->execute([$r['id']]);
    }
    header("Location: ilan_ekle.php?id=$id");
    exit;
}

if (isset($_POST['kaydet'])) {
    $ilan = [
        'title' => trim($_POST['title']),
        'description' => trim($_POST['description']),
        'category' => $_POST['category'],
        'city' => trim($_POST['city']),
        'price' => (int)$_POST['price'],
        'cleaning_fee' => (int)$_POST['cleaning_fee'],
        'max_guests' => (int)$_POST['max_guests'],
        'bedrooms' => (int)$_POST['bedrooms'],
        'bathrooms' => (int)$_POST['bathrooms'],
        'amenities' => implode(',', array_intersect($_POST['olanak'] ?? [], array_keys($olanaklar))),
        'instant_book' => isset($_POST['instant_book']) ? 1 : 0
    ];

    if ($ilan['title'] == '' || $ilan['description'] == '' || $ilan['city'] == '') {
        $hata = 'Başlık, açıklama ve şehir boş olamaz.';
    } elseif (!isset($kategoriler[$ilan['category']])) {
        $hata = 'Kategori seç.';
    } elseif ($ilan['price'] < 1 || $ilan['max_guests'] < 1 || $ilan['cleaning_fee'] < 0) {
        $hata = 'Fiyat ve kişi sayısı en az 1 olmalı.';
    } else {
        if ($id) {
            $q = $db->prepare('UPDATE listings SET title = ?, description = ?, category = ?, city = ?, price = ?, cleaning_fee = ?, max_guests = ?, bedrooms = ?, bathrooms = ?, amenities = ?, instant_book = ? WHERE id = ? AND host_id = ?');
            $q->execute([...array_values($ilan), $id, $userId]);
        } else {
            $q = $db->prepare('INSERT INTO listings (title, description, category, city, price, cleaning_fee, max_guests, bedrooms, bathrooms, amenities, instant_book, host_id) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)');
            $q->execute([...array_values($ilan), $userId]);
            $id = $db->lastInsertId();
        }

        if (!empty($_FILES['resimler']['name'][0])) {
            foreach ($_FILES['resimler']['tmp_name'] as $n => $tmp) {
                if ($_FILES['resimler']['error'][$n] != 0) {
                    continue;
                }
                $uzanti = strtolower(pathinfo($_FILES['resimler']['name'][$n], PATHINFO_EXTENSION));
                if (!in_array($uzanti, ['jpg', 'jpeg', 'png', 'webp']) || !getimagesize($tmp)) {
                    continue;
                }
                $dosya = 'uploads/' . uniqid() . '.' . $uzanti;
                move_uploaded_file($tmp, $dosya);
                $db->prepare('INSERT INTO images (listing_id, path) VALUES (?, ?)')->execute([$id, $dosya]);
            }
        }

        header('Location: evsahibi.php');
        exit;
    }
}

$resimler = [];
if ($id) {
    $q = $db->prepare('SELECT * FROM images WHERE listing_id = ? ORDER BY id');
    $q->execute([$id]);
    $resimler = $q->fetchAll();
}

$secili = explode(',', $ilan['amenities']);

$baslik = ($id ? 'İlanı düzenle' : 'Yeni ilan') . ' - Hancı';
require 'header.php';
?>
<div class="kutu">
    <a href="evsahibi.php">← İlanlarım</a>
    <h1 style="margin-top: 10px"><?= $id ? 'İlanı düzenle' : 'Yeni ilan' ?></h1>

    <?php if ($hata): ?>
        <div class="hata"><?= $hata ?></div>
    <?php endif; ?>

    <form method="post" enctype="multipart/form-data" class="panel" style="max-width: 700px">
        <div class="rez-kutu" style="border: 0; padding: 0">
            <label for="title">Başlık</label>
            <input type="text" id="title" name="title" value="<?= e($ilan['title']) ?>" required>

            <label for="description">Açıklama</label>
            <textarea id="description" name="description" rows="6" required><?= e($ilan['description']) ?></textarea>

            <div class="satir">
                <div>
                    <label for="city">Şehir / ilçe</label>
                    <input type="text" id="city" name="city" placeholder="örn. Kaş, Antalya" value="<?= e($ilan['city']) ?>" required>
                </div>
                <div>
                    <label for="category">Kategori</label>
                    <select id="category" name="category">
                        <?php foreach ($kategoriler as $kod => $ad): ?>
                            <option value="<?= $kod ?>" <?= $ilan['category'] == $kod ? 'selected' : '' ?>><?= $ad ?></option>
                        <?php endforeach; ?>
                    </select>
                </div>
            </div>

            <div class="satir">
                <div>
                    <label for="price">Gecelik fiyat (₺)</label>
                    <input type="number" id="price" name="price" min="1" value="<?= e($ilan['price']) ?>" required>
                </div>
                <div>
                    <label for="cleaning_fee">Temizlik ücreti (₺)</label>
                    <input type="number" id="cleaning_fee" name="cleaning_fee" min="0" value="<?= e($ilan['cleaning_fee']) ?>">
                </div>
            </div>

            <div class="satir">
                <div>
                    <label for="max_guests">Kişi</label>
                    <input type="number" id="max_guests" name="max_guests" min="1" value="<?= e($ilan['max_guests']) ?>">
                </div>
                <div>
                    <label for="bedrooms">Yatak odası</label>
                    <input type="number" id="bedrooms" name="bedrooms" min="0" value="<?= e($ilan['bedrooms']) ?>">
                </div>
                <div>
                    <label for="bathrooms">Banyo</label>
                    <input type="number" id="bathrooms" name="bathrooms" min="0" value="<?= e($ilan['bathrooms']) ?>">
                </div>
            </div>

            <label>Olanaklar</label>
            <div class="secenekler">
                <?php foreach ($olanaklar as $kod => $ad): ?>
                    <label><input type="checkbox" name="olanak[]" value="<?= $kod ?>" <?= in_array($kod, $secili) ? 'checked' : '' ?>> <?= $ad ?></label>
                <?php endforeach; ?>
            </div>

            <label style="font-weight: normal; margin-top: 14px"><input type="checkbox" name="instant_book" style="width: auto" <?= $ilan['instant_book'] ? 'checked' : '' ?>> Anında onay (rezervasyonlar otomatik onaylansın)</label>

            <label for="resimler">Resim ekle</label>
            <input type="file" id="resimler" name="resimler[]" accept="image/*" multiple>

            <button name="kaydet" class="btn">Kaydet</button>
        </div>
    </form>

    <?php if ($resimler): ?>
        <h3>Resimler</h3>
        <form method="post" style="display: flex; flex-wrap: wrap; gap: 10px">
            <?php foreach ($resimler as $r): ?>
                <div style="text-align: center">
                    <img src="<?= e($r['path']) ?>" alt="" style="width: 150px; height: 100px; object-fit: cover; background: #cfd8dc; display: block; margin-bottom: 4px">
                    <button name="resim_sil" value="<?= $r['id'] ?>" class="btn btn-gri btn-kucuk">Sil</button>
                </div>
            <?php endforeach; ?>
        </form>
    <?php endif; ?>
</div>
</body>
</html>
