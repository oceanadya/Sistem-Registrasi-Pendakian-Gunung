USE db_pendakian;
SELECT * FROM kuota_harian;
SELECT * FROM pendaki;
CALL sp_registrasi_kelompok(id_kuota, id_ketua, 'id_anggota1,id_anggota2');
CALL sp_registrasi_kelompok(1, 1, '2,3');
CALL sp_registrasi_kelompok(999, 1, '2,3'); -- ini buat uji gagal biar makin trusted ajasi
SELECT id_kuota, sisa_kuota FROM kuota_harian; -- ini juga uji gagal kuota