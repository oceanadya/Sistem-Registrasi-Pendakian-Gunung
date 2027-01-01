USE db_Pendakian;

INSERT INTO Gunung (nama_gunung, lokasi, ketinggian_mdpl, tarif_per_orang) VALUES
('Gunung Merbabu', 'Jawa Tengah', 3145, 35000),
('Gunung Sindoro', 'Jawa Tengah', 3153, 30000),
('Gunung Prau', 'Jawa Tengah', 2565, 25000),
('Gunung Lawu', 'Jawa Tengah - Jawa Timur', 3265, 30000);

INSERT INTO Jalur (nama_jalur, panjang_jalur_km, estimasi_durasi_jam, tingkat_kesulitan, status_jalur, id_gunung) VALUES
('Selo', 7.50, 6, 'Sedang', 'Buka', 1),
('Suwanting', 9.00, 8, 'Sulit', 'Buka', 1),
('Kledung', 6.00, 6, 'Sedang', 'Buka', 2),
('Patak Banteng', 4.50, 3, 'Mudah', 'Buka', 3),
('Cemoro Sewu', 8.00, 7, 'Sedang', 'Buka', 4);

-- kuota jalur Suwanting (id 2) sengaja kecil agar query "kuota hampir penuh" punya hasil
INSERT INTO Kuota_Harian (tanggal, kuota_maksimal, sisa_kuota, id_jalur) VALUES
('2026-10-10', 100, 97, 1),
('2026-11-14', 100, 98, 1),
('2026-11-15', 5, 1, 2),
('2026-10-24', 80, 78, 3),
('2026-11-21', 150, 147, 4),
('2026-12-05', 100, 95, 5),
('2026-12-12', 50, 50, 2);

INSERT INTO Pendaki (nik, nama_pendaki, jenis_kelamin, tanggal_lahir, no_telepon, kontak_darurat) VALUES
('3322010101900001', 'Budi Santoso', 'L', '1998-03-12', '081234567801', '081234567901'),
('3322010202910002', 'Siti Rahmawati', 'P', '1999-07-21', '081234567802', '081234567902'),
('3322010303920003', 'Andi Prasetyo', 'L', '2000-01-05', '081234567803', '081234567903'),
('3322010404930004', 'Dewi Lestari', 'P', '2001-11-30', '081234567804', NULL),
('3322010505940005', 'Rizky Ramadhan', 'L', '1997-09-18', '081234567805', '081234567905'),
('3322010606950006', 'Putri Anggraini', 'P', '2002-05-09', '081234567806', NULL),
('3322010707960007', 'Fajar Nugroho', 'L', '1996-12-25', '081234567807', '081234567907'),
('3322010808970008', 'Maya Sari', 'P', '2000-08-14', '081234567808', '081234567908');

INSERT INTO Registrasi (id_kuota, id_pendaki, tanggal_registrasi, jumlah_pendaki, total_biaya, status_registrasi) VALUES
(1, 1, '2026-10-01 09:00:00', 3, 105000, 'Dikonfirmasi'),
(2, 2, '2026-11-01 10:15:00', 2, 70000, 'Dikonfirmasi'),
(3, 3, '2026-11-02 13:30:00', 4, 140000, 'Dikonfirmasi'),
(4, 1, '2026-10-10 08:45:00', 2, 60000, 'Dikonfirmasi'),
(5, 4, '2026-11-05 16:20:00', 3, 75000, 'Dikonfirmasi'),
(5, 1, '2026-11-06 11:00:00', 2, 50000, 'Dibatalkan'),
(6, 5, '2026-11-20 19:10:00', 5, 150000, 'Menunggu');

INSERT INTO Detail_Pendaki (id_registrasi, peran, id_pendaki) VALUES
(1, 'Ketua', 1), (1, 'Anggota', 2), (1, 'Anggota', 3),
(2, 'Ketua', 2), (2, 'Anggota', 4),
(3, 'Ketua', 3), (3, 'Anggota', 1), (3, 'Anggota', 5), (3, 'Anggota', 6),
(4, 'Ketua', 1), (4, 'Anggota', 7),
(5, 'Ketua', 4), (5, 'Anggota', 2), (5, 'Anggota', 8),
(6, 'Ketua', 1), (6, 'Anggota', 3),
(7, 'Ketua', 5), (7, 'Anggota', 6), (7, 'Anggota', 7), (7, 'Anggota', 8), (7, 'Anggota', 4);

INSERT INTO Pembayaran (tanggal_pembayaran, jumlah_bayar, metode_pembayaran, status_pembayaran, id_registrasi) VALUES
('2026-10-01 09:30:00', 105000, 'Transfer', 'Lunas', 1),
('2026-11-01 10:30:00', 70000, 'QRIS', 'Lunas', 2),
('2026-11-02 14:00:00', 140000, 'E-Wallet', 'Lunas', 3),
('2026-10-10 09:00:00', 60000, 'Transfer', 'Lunas', 4),
('2026-11-05 16:45:00', 75000, 'QRIS', 'Lunas', 5),
('2026-11-06 11:30:00', 50000, 'Transfer', 'Refund', 6),
('2026-11-20 19:30:00', 150000, 'Transfer', 'Menunggu', 7);