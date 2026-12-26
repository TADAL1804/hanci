<?php
require 'db.php';

$hata = '';

if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    $q = $db->prepare('SELECT * FROM users WHERE email = ?');
    $q->execute([trim($_POST['email'])]);
    $u = $q->fetch();

    if ($u && password_verify($_POST['sifre'], $u['password'])) {
        $_SESSION['user'] = ['id' => $u['id'], 'name' => $u['name'], 'role' => $u['role']];
        header('Location: index.php');
        exit;
    }
    $hata = 'E-posta veya şifre yanlış.';
}

$baslik = 'Giriş yap - Hancı';
require 'header.php';
?>
<div class="kutu">
    <form method="post" class="panel form">
        <h1>Giriş yap</h1>
        <?php if ($hata): ?>
            <div class="hata"><?= $hata ?></div>
        <?php endif; ?>
        <label for="email">E-posta</label>
        <input type="email" id="email" name="email" value="<?= e($_POST['email'] ?? '') ?>" required>
        <label for="sifre">Şifre</label>
        <input type="password" id="sifre" name="sifre" required>
        <button class="btn btn-mavi">Giriş yap</button>
        <p>Hesabın yok mu? <a href="kayit.php">Kayıt ol</a></p>
    </form>
</div>
</body>
</html>
