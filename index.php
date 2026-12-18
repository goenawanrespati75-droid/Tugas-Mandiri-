
<?php
session_start();

if (!isset($_SESSION['id']) ||
    !isset($_SESSION['role']) ||
    $_SESSION['role'] !== 'petugas') {
    header("Location: login.php");
    exit;
}

include 'koneksi.php';

// Mengambil data transaksi
$transaksi = mysqli_query($koneksi, "
    SELECT
        p.id,
        b.judul,
        u.nama,
        p.tanggal_pinjam,
        p.tanggal_kembali
    FROM peminjaman p
    JOIN buku b ON p.id_buku = b.id
    JOIN users u ON p.id_peminjam = u.id
    ORDER BY p.id DESC
");

// Menghitung jumlah buku
$buku = mysqli_query($koneksi, "SELECT * FROM buku");
$jumlah_buku = mysqli_num_rows($buku);

// Menghitung jumlah pengguna
$users = mysqli_query($koneksi, "SELECT * FROM users");
$jumlah_users = mysqli_num_rows($users);

// Menghitung jumlah peminjaman
$peminjaman = mysqli_query($koneksi, "SELECT * FROM peminjaman");
$jumlah_peminjaman = mysqli_num_rows($peminjaman);

?>


<!DOCTYPE html>
<html lang="id">
<head>
<meta charset="UTF-8">
<title>Aplikasi Perpustakaan</title>
<style>

</style>
</head>
<body>

<header>
    <h1>PERPUSTAKAAN SEDERHANA</h1>
    <p>Sistem Informasi Peminjaman Buku</p>
    <hr>
</header>

<div class="container">
    <h2>Dashboard</h2>

    <a href="buku.php">Data Buku</a>
    <hr>

    <div class="cards"></div>

    <div class="cards">
        <div class="card">
            <h3>Total Buku</h3>
            <h2><?php echo $jumlah_buku; ?></h2>
            <hr>
        </div>

        <div class="card">
            <h3>Total Pengguna</h3>
            <h2><?php echo $jumlah_users; ?></h2>
            <hr>
        </div>

        <div class="card">
            <h3>Total Peminjaman</h3>
            <h2><?php echo $jumlah_peminjaman; ?></h2>
            <hr>

<h2>Transaksi Peminjaman Terbaru</h2>

<table border="1" cellpadding="10"
       cellspacing="0" width="100%">

<tr>
    <th>ID</th>
    <th>Nama Peminjam</th>
    <th>Judul Buku</th>
    <th>Tanggal Pinjam</th>
    <th>Tanggal Kembali</th>
    <th>Status</th>
</tr>

<?php while ($row = mysqli_fetch_assoc($transaksi)): ?>

<tr>
    <td><?= $row['id'] ?></td>

    <td>
        <?= htmlspecialchars($row['nama']) ?>
    </td>

    <td>
        <?= htmlspecialchars($row['judul']) ?>
    </td>

    <td><?= $row['tanggal_pinjam'] ?></td>

    <td>
        <?= $row['tanggal_kembali'] ?? 'Belum kembali' ?>
    </td>

    <td>
        <?= empty($row['tanggal_kembali'])
            ? 'Sedang dipinjam'
            : 'Sudah kembali' ?>
    </td>
</tr>

<?php endwhile; ?>

</table>

        </div>
    </div>
</div>

</body>
</html>
