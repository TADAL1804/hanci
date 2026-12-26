<?php
require 'db.php';
girisKontrol();

$userId = $_SESSION['user']['id'];

if (isset($_POST['iptal'])) {
    $q = $db->prepare("UPDATE bookings SET status = 'iptal' WHERE id = ? AND user_id = ? AND status IN ('beklemede','onaylandi') AND check_in > CURDATE()");
    $q->execute([$_POST['iptal'], $userId]);
    header('Location: rezervasyonlarim.php');
    exit;
}

$q = $db->prepare('SELECT b.*, l.title, l.city FROM bookings b JOIN listings l ON l.id = b.listing_id WHERE b.user_id = ? ORDER BY b.check_in DESC');
$q->execute([$userId]);
$rezervasyonlar = $q->fetchAll();

$baslik = 'Rezervasyonlarım - Hancı';
require 'header.php';
?>
<div class="kutu">
    <h1>Rezervasyonlarım</h1>

    <?php if (isset($_GET['yeni'])): ?>
        <div class="basari">Rezervasyonun alındı.</div>
    <?php endif; ?>

    <?php if (!$rezervasyonlar): ?>
        <div class="panel">Henüz rezervasyonun yok. <a href="index.php">İlanlara göz at</a></div>
    <?php else: ?>
        <div class="tablo">
            <table>
                <tr>
                    <th>Ev</th>
                    <th>Tarih</th>
                    <th>Kişi</th>
                    <th>Tutar</th>
                    <th>Ödeme</th>
                    <th>Durum</th>
                    <th></th>
                </tr>
                <?php foreach ($rezervasyonlar as $r): ?>
                    <tr>
                        <td><a href="ilan.php?id=<?= $r['listing_id'] ?>"><?= e($r['title']) ?></a><br><span class="gri kucuk"><?= e($r['city']) ?></span></td>
                        <td><?= tarih($r['check_in']) ?> - <?= tarih($r['check_out']) ?></td>
                        <td><?= $r['guests'] ?></td>
                        <td><?= para($r['total']) ?></td>
                        <td><?= $odemeler[$r['payment_method']] ?? $r['payment_method'] ?></td>
                        <td><?= $durumlar[$r['status']] ?></td>
                        <td>
                            <?php if (in_array($r['status'], ['beklemede', 'onaylandi']) && $r['check_in'] > date('Y-m-d')): ?>
                                <form method="post">
                                    <button name="iptal" value="<?= $r['id'] ?>" class="btn btn-gri btn-kucuk">İptal et</button>
                                </form>
                            <?php endif; ?>
                        </td>
                    </tr>
                <?php endforeach; ?>
            </table>
        </div>
    <?php endif; ?>
</div>
</body>
</html>
