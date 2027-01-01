use db_pendakian;
show triggers;
-- Uji trigger 1: kuota berkurang saat registrasi 
SELECT id_kuota, sisa_kuota FROM kuota_harian WHERE id_kuota = 1; -- Kuota sebelum:
CALL sp_registrasi_kelompok(1, 1, '2,3'); -- Buat registrasi baru
SELECT id_kuota, sisa_kuota FROM kuota_harian WHERE id_kuota = 1; -- Kuota sesudah (harus berkurang 3)
SELECT id_registrasi, id_kuota, jumlah_pendaki, status_registrasi FROM registrasi ORDER BY id_registrasi DESC LIMIT 1; -- Bukti registrasi tercatat

-- Uji trigger 2: kuota kembali saat dibatalkan
SET @id_uji = (SELECT MAX(id_registrasi) FROM registrasi); -- Simpan id registrasi yang baru dibuat (supaya tidak perlu mengetik angkanya)
UPDATE registrasi SET status_registrasi = 'Batal' WHERE id_registrasi = @id_uji; -- Batalkan
SELECT id_kuota, sisa_kuota FROM kuota_harian WHERE id_kuota = 1; -- Kuota sesudah batal (harus kembali bertambah 3, sama seperti sebelum langkah 2)
SELECT id_registrasi, status_registrasi FROM registrasi WHERE id_registrasi = @id_uji; -- Bukti statusnya berubah
 