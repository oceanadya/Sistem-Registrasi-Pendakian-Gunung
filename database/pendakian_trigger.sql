USE db_pendakian;

DROP TRIGGER IF EXISTS trg_kurangi_kuota;
DROP TRIGGER IF EXISTS trg_kembalikan_kuota;

DELIMITER $$

-- Trigger 1: kuota berkurang otomatis saat ada registrasi baru
CREATE TRIGGER trg_kurangi_kuota
AFTER INSERT ON registrasi
FOR EACH ROW
BEGIN
  UPDATE kuota_harian
  SET sisa_kuota = sisa_kuota - NEW.jumlah_pendaki
  WHERE id_kuota = NEW.id_kuota;
END$$

-- Trigger 2: kuota kembali saat registrasi dibatalkan
CREATE TRIGGER trg_kembalikan_kuota
AFTER UPDATE ON registrasi
FOR EACH ROW
BEGIN
  IF NEW.status_registrasi = 'Batal' AND OLD.status_registrasi <> 'Batal' THEN
    UPDATE kuota_harian
    SET sisa_kuota = sisa_kuota + OLD.jumlah_pendaki
    WHERE id_kuota = OLD.id_kuota;
  END IF;
END$$

DELIMITER ;