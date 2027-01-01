USE db_Pendakian;

DROP PROCEDURE IF EXISTS sp_hitung_total_biaya;
DROP PROCEDURE IF EXISTS sp_registrasi_kelompok;

DELIMITER $$

-- Procedure 1: hitung total biaya = tarif gunung x jumlah pendaki
CREATE PROCEDURE sp_hitung_total_biaya(
  IN p_id_registrasi INT,
  OUT p_total DECIMAL(12,2)
)
BEGIN
  UPDATE Registrasi r
  JOIN Kuota_Harian k ON r.id_kuota = k.id_kuota
  JOIN Jalur j ON k.id_jalur = j.id_jalur
  JOIN Gunung g ON j.id_gunung = g.id_gunung
  SET r.total_biaya = g.tarif_per_orang * r.jumlah_pendaki
  WHERE r.id_registrasi = p_id_registrasi;

  SELECT total_biaya INTO p_total
  FROM Registrasi
  WHERE id_registrasi = p_id_registrasi;
END$$

-- Procedure 2: proses registrasi kelompok
-- p_id_anggota berisi id pendaki anggota dipisah koma, tanpa spasi (contoh '7,8')
CREATE PROCEDURE sp_registrasi_kelompok(
  IN p_id_kuota INT,
  IN p_id_ketua INT,
  IN p_id_anggota VARCHAR(255)
)
BEGIN
  DECLARE v_sisa INT;
  DECLARE v_jumlah INT;
  DECLARE v_id_registrasi INT;
  DECLARE v_total DECIMAL(12,2);

  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    ROLLBACK;
    RESIGNAL;
  END;

  SELECT sisa_kuota INTO v_sisa
  FROM Kuota_Harian
  WHERE id_kuota = p_id_kuota;

  SELECT COUNT(*) + 1 INTO v_jumlah
  FROM Pendaki
  WHERE FIND_IN_SET(id_pendaki, p_id_anggota) > 0
    AND id_pendaki <> p_id_ketua;

  IF v_sisa IS NULL THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Kuota tidak ditemukan';
  ELSEIF v_sisa < v_jumlah THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Sisa kuota tidak cukup';
  END IF;

  START TRANSACTION;

  INSERT INTO Registrasi (id_kuota, id_pendaki, jumlah_pendaki, status_registrasi)
  VALUES (p_id_kuota, p_id_ketua, v_jumlah, 'Menunggu');

  SET v_id_registrasi = LAST_INSERT_ID();

  INSERT INTO Detail_Pendaki (id_registrasi, peran, id_pendaki)
  VALUES (v_id_registrasi, 'Ketua', p_id_ketua);

  INSERT INTO Detail_Pendaki (id_registrasi, peran, id_pendaki)
  SELECT v_id_registrasi, 'Anggota', id_pendaki
  FROM Pendaki
  WHERE FIND_IN_SET(id_pendaki, p_id_anggota) > 0
    AND id_pendaki <> p_id_ketua;

  CALL sp_hitung_total_biaya(v_id_registrasi, v_total);

  COMMIT;

  SELECT v_id_registrasi AS id_registrasi,
         v_jumlah AS jumlah_pendaki,
         v_total AS total_biaya;
END$$

DELIMITER ;