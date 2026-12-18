-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 18 Des 2026 pada 21.40
-- Versi server: 10.11.19-MariaDB
-- Versi PHP: 8.5.13

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Basis data: `perpustakaan_sederhana`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `buku`
--

CREATE TABLE `buku` (
  `id` int(11) NOT NULL,
  `judul` varchar(150) NOT NULL,
  `penulis` varchar(100) NOT NULL,
  `id_petugas` int(11) NOT NULL,
  `stok` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `buku`
--

INSERT INTO `buku` (`id`, `judul`, `penulis`, `id_petugas`, `stok`) VALUES
(1, 'Tanah Air', 'Arya Seloka', 2, 1),
(2, 'Society', 'Bambang', 5, 1),
(3, 'Bumi', 'Tere Liye', 5, 1),
(4, 'hahahihi', 'Ahmad Fuadi', 2, 1),
(5, 'Ayat-Ayat Cinta', 'Habiburrahman El Shirazy', 5, 1),
(6, 'tanah', 'Ahmad Tohari', 5, 1),
(19, 'Sido', 'Asep', 2, 2),
(20, 'racing', 'dadang', 2, 1),
(21, 'new', 'agung', 2, 2),
(22, 'tester', 'anis', 2, 3),
(23, 'tester', 'agung', 2, 3);

-- --------------------------------------------------------

--
-- Struktur dari tabel `peminjaman`
--

CREATE TABLE `peminjaman` (
  `id` int(11) NOT NULL,
  `id_buku` int(11) NOT NULL,
  `id_peminjam` int(11) NOT NULL,
  `tanggal_pinjam` datetime NOT NULL,
  `batas_kembali` datetime DEFAULT NULL,
  `tanggal_kembali` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `peminjaman`
--

INSERT INTO `peminjaman` (`id`, `id_buku`, `id_peminjam`, `tanggal_pinjam`, `batas_kembali`, `tanggal_kembali`) VALUES
(1, 1, 2, '2026-12-04 00:00:00', '2026-12-11 00:00:00', NULL),
(2, 5, 5, '2026-12-04 00:00:00', '2026-12-11 00:00:00', NULL),
(3, 1, 2, '2026-12-04 00:00:00', '2026-12-11 00:00:00', NULL),
(4, 3, 5, '2026-12-04 00:00:00', '2026-12-11 00:00:00', NULL),
(5, 4, 2, '2026-12-04 00:00:00', '2026-12-11 00:00:00', NULL),
(6, 1, 2, '2026-12-04 00:00:00', '2026-12-11 00:00:00', NULL),
(14, 23, 5, '2026-12-18 20:51:56', '2026-12-25 20:51:56', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `kode` varchar(50) DEFAULT NULL,
  `PASSWORD` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `role` enum('petugas','peminjam') DEFAULT 'peminjam'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `nama`, `username`, `email`, `kode`, `PASSWORD`, `created_at`, `role`) VALUES
(2, 'Rina', 'rina', 'rina@perpuslokal.com', 'PTG-01', '$2y$12$pd/QoxiTOHtHKBJQZK4//eM5nshNjlD6dM5kLu3v0GRCcrHavFbKO', '2026-12-03 17:20:22', 'petugas'),
(5, 'Andi', 'andi', 'andi@perpuslokal.com', 'ANG-01', '$2y$12$gvRC4P/Ls6MAnJYPMmKmXujLDLCT4LHw0.zbppenSoTVMn9X63suC', '2026-12-03 17:20:22', 'peminjam');

--
-- Indeks untuk tabel yang dibuang
--

--
-- Indeks untuk tabel `buku`
--
ALTER TABLE `buku`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_petugas` (`id_petugas`);

--
-- Indeks untuk tabel `peminjaman`
--
ALTER TABLE `peminjaman`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_buku_kembali` (`id_buku`,`tanggal_kembali`),
  ADD KEY `id_peminjam` (`id_peminjam`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `buku`
--
ALTER TABLE `buku`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT untuk tabel `peminjaman`
--
ALTER TABLE `peminjaman`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `buku`
--
ALTER TABLE `buku`
  ADD CONSTRAINT `buku_ibfk_1` FOREIGN KEY (`id_petugas`) REFERENCES `users` (`id`);

--
-- Ketidakleluasaan untuk tabel `peminjaman`
--
ALTER TABLE `peminjaman`
  ADD CONSTRAINT `peminjaman_ibfk_1` FOREIGN KEY (`id_buku`) REFERENCES `buku` (`id`),
  ADD CONSTRAINT `peminjaman_ibfk_2` FOREIGN KEY (`id_peminjam`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
