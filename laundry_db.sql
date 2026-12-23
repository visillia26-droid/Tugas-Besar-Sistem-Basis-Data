-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Waktu pembuatan: 23 Des 2026 pada 03.34
-- Versi server: 8.4.3
-- Versi PHP: 8.3.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Basis data: `laundry_db`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `products`
--

CREATE TABLE `products` (
  `id` int UNSIGNED NOT NULL,
  `code` varchar(20) NOT NULL,
  `name` varchar(100) NOT NULL,
  `category` varchar(50) NOT NULL DEFAULT 'Umum',
  `unit` enum('kg','pcs','m2') NOT NULL DEFAULT 'kg',
  `price` decimal(12,2) NOT NULL DEFAULT '0.00',
  `duration_hours` int UNSIGNED NOT NULL DEFAULT '48',
  `description` text,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data untuk tabel `products`
--

INSERT INTO `products` (`id`, `code`, `name`, `category`, `unit`, `price`, `duration_hours`, `description`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'CK-001', 'Cuci Kiloan Reguler', 'Kiloan', 'kg', 6000.00, 72, 'Cuci dan lipat, 3 hari', 1, '2026-12-20 23:06:42', '2026-12-20 23:06:42'),
(2, 'CS-001', 'Cuci Setrika', 'Kiloan', 'kg', 8000.00, 48, 'Cuci, setrika, dan lipat, 2 hari', 1, '2026-12-20 23:06:42', '2026-12-20 23:06:42'),
(3, 'CS-002', 'Cuci Setrika Express', 'Kiloan', 'kg', 12000.00, 12, 'Selesai dalam 12 jam', 1, '2026-12-20 23:06:42', '2026-12-20 23:06:42'),
(4, 'ST-001', 'Setrika Saja', 'Kiloan', 'kg', 5000.00, 24, 'Setrika dan lipat', 1, '2026-12-20 23:06:42', '2026-12-20 23:06:42'),
(5, 'BC-001', 'Bed Cover', 'Satuan', 'pcs', 30000.00, 72, 'Bed cover ukuran standar', 1, '2026-12-20 23:06:42', '2026-12-20 23:06:42'),
(6, 'SP-001', 'Cuci Sepatu', 'Satuan', 'pcs', 35000.00, 72, 'Cuci sepatu semua jenis', 1, '2026-12-20 23:06:42', '2026-12-20 23:06:42'),
(7, 'KP-001', 'Karpet', 'Meter', 'm2', 15000.00, 96, 'Cuci karpet per meter persegi', 1, '2026-12-20 23:06:42', '2026-12-20 23:06:42');

-- --------------------------------------------------------

--
-- Struktur dari tabel `settings`
--

CREATE TABLE `settings` (
  `id` int UNSIGNED NOT NULL,
  `setting_key` varchar(60) NOT NULL,
  `setting_label` varchar(100) NOT NULL,
  `setting_value` text,
  `is_core` tinyint(1) NOT NULL DEFAULT '0',
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data untuk tabel `settings`
--

INSERT INTO `settings` (`id`, `setting_key`, `setting_label`, `setting_value`, `is_core`, `updated_at`) VALUES
(1, 'site_name', 'Nama Usaha', 'Laundry Bersih', 1, '2026-12-20 23:06:42'),
(2, 'site_tagline', 'Tagline', 'Bersih, Wangi, Tepat Waktu', 1, '2026-12-20 23:06:42'),
(3, 'site_address', 'Alamat', 'Jl. Contoh No. 1, Balikpapan', 1, '2026-12-20 23:06:42'),
(4, 'site_phone', 'Telepon / WhatsApp', '081234567890', 1, '2026-12-20 23:06:42'),
(5, 'site_email', 'Email', 'info@laundry.test', 1, '2026-12-20 23:06:42'),
(6, 'site_hours', 'Jam Operasional', 'Senin - Sabtu, 08.00 - 20.00', 1, '2026-12-20 23:06:42'),
(7, 'site_logo', 'Logo', '', 1, '2026-12-20 23:06:42'),
(8, 'site_favicon', 'Favicon', '', 1, '2026-12-20 23:06:42'),
(9, 'site_footer', 'Teks Footer', '© 2026 Laundry Bersih. Semua hak dilindungi.', 1, '2026-12-20 23:06:42'),
(10, 'currency_symbol', 'Simbol Mata Uang', 'Rp', 1, '2026-12-20 23:06:42'),
(11, 'invoice_prefix', 'Prefix Nomor Transaksi', 'LDR', 1, '2026-12-20 23:06:42'),
(12, 'invoice_footer', 'Catatan Kaki Nota', 'Terima kasih. Cucian yang tidak diambil lebih dari 30 hari di luar tanggung jawab kami.', 1, '2026-12-20 23:06:42');

-- --------------------------------------------------------

--
-- Struktur dari tabel `transactions`
--

CREATE TABLE `transactions` (
  `id` int UNSIGNED NOT NULL,
  `invoice_no` varchar(30) NOT NULL,
  `customer_name` varchar(100) NOT NULL,
  `customer_phone` varchar(20) DEFAULT NULL,
  `received_at` datetime NOT NULL,
  `estimated_done_at` datetime DEFAULT NULL,
  `subtotal` decimal(12,2) NOT NULL DEFAULT '0.00',
  `discount` decimal(12,2) NOT NULL DEFAULT '0.00',
  `total` decimal(12,2) NOT NULL DEFAULT '0.00',
  `paid_amount` decimal(12,2) NOT NULL DEFAULT '0.00',
  `payment_status` enum('belum_lunas','lunas') NOT NULL DEFAULT 'belum_lunas',
  `laundry_status` enum('diterima','diproses','selesai','diambil','dibatalkan') NOT NULL DEFAULT 'diterima',
  `notes` text,
  `user_id` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `transaction_items`
--

CREATE TABLE `transaction_items` (
  `id` int UNSIGNED NOT NULL,
  `transaction_id` int UNSIGNED NOT NULL,
  `product_id` int UNSIGNED NOT NULL,
  `product_name` varchar(100) NOT NULL,
  `unit` varchar(10) NOT NULL,
  `price` decimal(12,2) NOT NULL,
  `qty` decimal(10,2) NOT NULL,
  `subtotal` decimal(12,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` int UNSIGNED NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `role` enum('admin','kasir') NOT NULL DEFAULT 'admin',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `full_name`, `role`, `created_at`) VALUES
(1, 'admin', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'Administrator', 'admin', '2026-12-20 23:06:42');

--
-- Indeks untuk tabel yang dibuang
--

--
-- Indeks untuk tabel `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_products_code` (`code`);

--
-- Indeks untuk tabel `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_settings_key` (`setting_key`);

--
-- Indeks untuk tabel `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_transactions_invoice` (`invoice_no`),
  ADD KEY `idx_transactions_status` (`laundry_status`),
  ADD KEY `idx_transactions_received` (`received_at`),
  ADD KEY `fk_transactions_user` (`user_id`);

--
-- Indeks untuk tabel `transaction_items`
--
ALTER TABLE `transaction_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_items_transaction` (`transaction_id`),
  ADD KEY `fk_items_product` (`product_id`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_users_username` (`username`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `products`
--
ALTER TABLE `products`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT untuk tabel `settings`
--
ALTER TABLE `settings`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT untuk tabel `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `transaction_items`
--
ALTER TABLE `transaction_items`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `transactions`
--
ALTER TABLE `transactions`
  ADD CONSTRAINT `fk_transactions_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Ketidakleluasaan untuk tabel `transaction_items`
--
ALTER TABLE `transaction_items`
  ADD CONSTRAINT `fk_items_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `fk_items_transaction` FOREIGN KEY (`transaction_id`) REFERENCES `transactions` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
