<?php
session_start();
date_default_timezone_set('Europe/Istanbul');

$db = new PDO('mysql:host=localhost;dbname=hanci;charset=utf8mb4', 'root', '');
$db->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
$db->setAttribute(PDO::ATTR_DEFAULT_FETCH_MODE, PDO::FETCH_ASSOC);

$kategoriler = [
    'sahil' => 'Sahil',
    'dag' => 'Dağ evi',
    'sehir' => 'Şehir',
    'tarihi' => 'Tarihi',
    'villa' => 'Villa',
    'bungalov' => 'Bungalov',
    'doga' => 'Doğa',
    'tasev' => 'Taş ev'
];

$olanaklar = [
    'wifi' => 'Wi-Fi',
    'mutfak' => 'Mutfak',
    'klima' => 'Klima',
    'otopark' => 'Otopark',
    'havuz' => 'Havuz',
    'camasir' => 'Çamaşır makinesi',
    'tv' => 'TV',
    'calisma' => 'Çalışma alanı',
    'somine' => 'Şömine',
    'jakuzi' => 'Jakuzi',
    'evcil' => 'Evcil hayvan',
    'manzara' => 'Deniz manzarası',
    'bahce' => 'Bahçe',
    'mangal' => 'Mangal',
    'kahvalti' => 'Kahvaltı'
];

$odemeler = [
    'kart' => 'Kredi kartı',
    'havale' => 'Havale / EFT',
    'giriste' => 'Girişte ödeme'
];

$durumlar = [
    'beklemede' => 'Onay bekliyor',
    'onaylandi' => 'Onaylandı',
    'reddedildi' => 'Reddedildi',
    'iptal' => 'İptal edildi'
];

function e($s)
{
    return htmlspecialchars((string)$s, ENT_QUOTES, 'UTF-8');
}

function para($n)
{
    return number_format($n, 0, ',', '.') . ' ₺';
}

function tarih($t)
{
    return date('d.m.Y', strtotime($t));
}

function girisKontrol()
{
    if (!isset($_SESSION['user'])) {
        header('Location: giris.php');
        exit;
    }
}
