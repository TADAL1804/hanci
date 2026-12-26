<?php
require 'db.php';

$hata = '';

if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    $ad = trim($_POST['ad']);
    $email = trim($_POST['email']);
    $sifre = $_POST['sifre'];
    $rol = $_POST['rol'] == 'evsahibi' ? 'evsahibi' : 'misafir';

    $q = $db->prepare('SELECT COUNT(*) FROM users WHERE email = ?');
    $q->execute([$email]);

    if ($ad == '' || !filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $hata = 'Ad ve geçerli bir e-posta gir.';
    } elseif (strlen($sifre) < 6) {
        $hata = 'Şifre en az 6 karakter olmalı.';
    } elseif ($sifre != $_POST['sifre2']) {
        $hata = 'Şifreler aynı değil.';
    } elseif ($q->fetchColumn()) {
        $hata = 'Bu e-posta ile zaten kayıt olunmuş.';
    } else {
        $q = $db->prepare('INSERT INTO users (name, email, password, role) VALUES (?, ?, ?, ?)');
        $q->execute([$ad, $email, password_hash($sifre, PASSWORD_DEFAULT), $rol]);
        $_SESSION['user'] = ['id' => $db->lastInsertId(), 'name' => $ad, 'role' => $rol];
        header('Location: index.php');
        exit;
    }
}

$baslik = 'Kayıt ol - Hancı';
require 'header.php';
?>
<div class="kutu">
    <form method="post" class="panel form">
        <h1>Kayıt ol</h1>
        <?php if ($hata): ?>
            <div class="hata"><?= $hata ?></div>
        <?php endif; ?>
        <label for="ad">Ad soyad</label>
        <input type="text" id="ad" name="ad" value="<?= e($_POST['ad'] ?? '') ?>" required>
        <label for="email">E-posta</label>
        <input type="email" id="email" name="email" value="<?= e($_POST['email'] ?? '') ?>" required>
        <label for="sifre">Şifre</label>
        <input type="password" id="sifre" name="sifre" required>
        <label for="sifre2">Şifre tekrar</label>
        <input type="password" id="sifre2" name="sifre2" required>
        <label for="rol">Hesap türü</label>
        <select id="rol" name="rol">
            <option value="misafir">Misafir (ev kiralamak istiyorum)</option>
            <option value="evsahibi" <?= ($_POST['rol'] ?? '') == 'evsahibi' ? 'selected' : '' ?>>Ev sahibi (evimi kiraya vermek istiyorum)</option>
        </select>
        <button class="btn btn-mavi">Kayıt ol</button>
        <p>Zaten hesabın var mı? <a href="giris.php">Giriş yap</a></p>
    </form>
</div>
</body>
</html>
