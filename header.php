<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><?= e($baslik ?? 'Hancı') ?></title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
<div class="ust">
    <div class="kutu ust-ic">
        <a href="index.php" class="logo">Hancı</a>
        <div class="menu">
            <?php if (isset($_SESSION['user'])): ?>
                <?php if ($_SESSION['user']['role'] == 'evsahibi'): ?>
                    <a href="evsahibi.php">İlanlarım</a>
                <?php endif; ?>
                <a href="rezervasyonlarim.php">Rezervasyonlarım</a>
                <a href="favoriler.php">Favorilerim</a>
                <a href="cikis.php" class="beyaz">Çıkış</a>
            <?php else: ?>
                <a href="kayit.php">Kayıt ol</a>
                <a href="giris.php" class="beyaz">Giriş yap</a>
            <?php endif; ?>
        </div>
    </div>
</div>
