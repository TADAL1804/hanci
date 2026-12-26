<?php
require 'db.php';
girisKontrol();

if ($_SESSION['user']['role'] != 'evsahibi') {
    header('Location: index.php');
    exit;
}

$userId = $_SESSION['user']['id'];

if (isset($_POST['onayla']) || isset($_POST['reddet'])) {
    $durum = isset($_POST['onayla']) ? 'onaylandi' : 'reddedildi';
    $bookingId = $_POST['onayla'] ?? $_POST['reddet'];
    $q = $db->prepare("UPDATE bookings b JOIN listings l ON l.id = b.listing_id SET b.status = ? WHERE b.id = ? AND l.host_id = ? AND b.status = 'beklemede'");
    $q->execute([$durum, $bookingId, $userId]);
    header('Location: evsahibi.php');
    exit;
}

if (isset($_POST['sil'])) {
    $q = $db->prepare('SELECT path FROM images WHERE listing_id = (SELECT id FROM listings WHERE id = ? AND host_id = ?)');
    $q->execute([$_POST['sil'], $userId]);
    foreach ($q->fetchAll(PDO::FETCH_COLUMN) as $p) {
        if (strpos($p, 'uploads/') === 0 && file_exists($p)) {
            unlink($p);
        }
    }
    $db->prepare('DELETE FROM listings WHERE id = ? AND host_id = ?')->execute([$_POST['sil'], $userId]);
    header('Location: evsahibi.php');
    exit;
}

$q = $db->prepare("SELECT l.*,
    (SELECT COUNT(*) FROM bookings WHERE listing_id = l.id AND status = 'onaylandi') AS rez_sayisi,
    (SELECT COALESCE(SUM(total), 0) FROM bookings WHERE listing_id = l.id AND status = 'onaylandi') AS kazanc
    FROM listings l WHERE l.host_id = ? ORDER BY l.id DESC");
$q->execute([$userId]);
$ilanlar = $q->fetchAll();

$q = $db->prepare("SELECT b.*, l.title, u.name FROM bookings b JOIN listings l ON l.id = b.listing_id JOIN users u ON u.id = b.user_id WHERE l.host_id = ? AND b.check_out >= CURDATE() ORDER BY b.status = 'beklemede' DESC, b.check_in");
$q->execute([$userId]);
$gelenler = $q->fetchAll();

$baslik = 'İlanlarım - Hancı';
require 'header.php';
?>
<div class="kutu">
    <div style="display: flex; flex-wrap: wrap; justify-content: space-between; align-items: center; gap: 10px">
        <h1>İlanlarım</h1>
        <a href="ilan_ekle.php" class="btn">+ Yeni ilan</a>
    </div>

    <h3>Gelen rezervasyonlar</h3>
    <?php if (!$gelenler): ?>
        <div class="panel">Yaklaşan rezervasyon yok.</div>
    <?php else: ?>
        <div class="tablo">
            <table>
                <tr>
                    <th>Misafir</th>
                    <th>Ev</th>
                    <th>Tarih</th>
                    <th>Kişi</th>
                    <th>Tutar</th>
                    <th>Durum</th>
                </tr>
                <?php foreach ($gelenler as $g): ?>
                    <tr>
                        <td><?= e($g['name']) ?></td>
                        <td><?= e($g['title']) ?></td>
                        <td><?= tarih($g['check_in']) ?> - <?= tarih($g['check_out']) ?></td>
                        <td><?= $g['guests'] ?></td>
                        <td><?= para($g['total']) ?></td>
                        <td>
                            <?php if ($g['status'] == 'beklemede'): ?>
                                <form method="post" style="display: flex; gap: 6px">
                                    <button name="onayla" value="<?= $g['id'] ?>" class="btn btn-mavi btn-kucuk">Onayla</button>
                                    <button name="reddet" value="<?= $g['id'] ?>" class="btn btn-gri btn-kucuk">Reddet</button>
                                </form>
                            <?php else: ?>
                                <?= $durumlar[$g['status']] ?>
                            <?php endif; ?>
                        </td>
                    </tr>
                <?php endforeach; ?>
            </table>
        </div>
    <?php endif; ?>

    <h3>Evlerim (<?= count($ilanlar) ?>)</h3>
    <?php if (!$ilanlar): ?>
        <div class="panel">Henüz ilanın yok.</div>
    <?php else: ?>
        <div class="tablo">
            <table>
                <tr>
                    <th>İlan</th>
                    <th>Gecelik</th>
                    <th>Rezervasyon</th>
                    <th>Kazanç</th>
                    <th></th>
                </tr>
                <?php foreach ($ilanlar as $i): ?>
                    <tr>
                        <td><a href="ilan.php?id=<?= $i['id'] ?>"><?= e($i['title']) ?></a><br><span class="gri kucuk"><?= e($i['city']) ?></span></td>
                        <td><?= para($i['price']) ?></td>
                        <td><?= $i['rez_sayisi'] ?></td>
                        <td><?= para($i['kazanc']) ?></td>
                        <td>
                            <form method="post" style="display: flex; gap: 6px">
                                <a href="ilan_ekle.php?id=<?= $i['id'] ?>" class="btn btn-mavi btn-kucuk">Düzenle</a>
                                <button name="sil" value="<?= $i['id'] ?>" class="btn btn-gri btn-kucuk">Sil</button>
                            </form>
                        </td>
                    </tr>
                <?php endforeach; ?>
            </table>
        </div>
    <?php endif; ?>
</div>
</body>
</html>
