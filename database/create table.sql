CREATE SCHEMA IF NOT EXISTS `db_Pendakian`
DEFAULT CHARACTER SET utf8mb4;

USE `db_Pendakian`;
CREATE TABLE IF NOT EXISTS `Gunung` (
    `id_gunung` INT NOT NULL AUTO_INCREMENT,
    `nama_gunung` VARCHAR(100) NOT NULL,
    `lokasi` VARCHAR(100) NULL,
    `ketinggian_mdpl` INT NULL,
    `tarif_per_orang` DECIMAL(10,2) NULL,
    PRIMARY KEY (`id_gunung`)
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS `Jalur` (
    `id_jalur` INT NOT NULL AUTO_INCREMENT,
    `nama_jalur` VARCHAR(100) NOT NULL,
    `panjang_jalur_km` DECIMAL(5,2) NULL,
    `estimasi_durasi_jam` INT NULL,
    `tingkat_kesulitan` ENUM('Mudah', 'Sedang', 'Sulit') NULL,
    `status_jalur` ENUM('Buka', 'Tutup') NOT NULL,
    `id_gunung` INT NOT NULL,
    PRIMARY KEY (`id_jalur`),
    INDEX `fk_Jalur_Gunung_idx` (`id_gunung` ASC) VISIBLE,
    CONSTRAINT `fk_Jalur_Gunung`
        FOREIGN KEY (`id_gunung`)
        REFERENCES `Gunung` (`id_gunung`)
        ON DELETE NO ACTION
        ON UPDATE NO ACTION
) ENGINE = InnoDB;
CREATE TABLE IF NOT EXISTS `Kuota_Harian` (
    `id_kuota` INT NOT NULL AUTO_INCREMENT,
    `tanggal` DATE NOT NULL,
    `kuota_maksimal` INT NOT NULL,
    `sisa_kuota` INT NOT NULL,
    `id_jalur` INT NOT NULL,
    PRIMARY KEY (`id_kuota`),
    INDEX `fk_Kuota_Harian_Jalur1_idx` (`id_jalur` ASC) VISIBLE,
    CONSTRAINT `fk_Kuota_Harian_Jalur1`
        FOREIGN KEY (`id_jalur`)
        REFERENCES `Jalur` (`id_jalur`)
        ON DELETE NO ACTION
        ON UPDATE NO ACTION
) ENGINE = InnoDB;
CREATE TABLE IF NOT EXISTS `Pendaki` (
    `id_pendaki` INT NOT NULL AUTO_INCREMENT,
    `nik` VARCHAR(16) NOT NULL,
    `nama_pendaki` VARCHAR(100) NOT NULL,
    `jenis_kelamin` ENUM('L', 'P') NOT NULL,
    `tanggal_lahir` DATE NOT NULL,
    `no_telepon` VARCHAR(15) NOT NULL,
    `kontak_darurat` VARCHAR(15) NULL,
    PRIMARY KEY (`id_pendaki`),
    UNIQUE INDEX `id_pendaki_UNIQUE` (`id_pendaki` ASC) VISIBLE,
    UNIQUE INDEX `nik_UNIQUE` (`nik` ASC) VISIBLE
) ENGINE = InnoDB;
CREATE TABLE IF NOT EXISTS `Registrasi` (
    `id_registrasi` INT NOT NULL AUTO_INCREMENT,
    `id_kuota` INT NOT NULL,
    `id_pendaki` INT NOT NULL,
    `tanggal_registrasi` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `jumlah_pendaki` INT NOT NULL,
    `total_biaya` DECIMAL(12,2) NULL,
    `status_registrasi` ENUM('Menunggu', 'Dikonfirmasi', 'Dibatalkan')
        NOT NULL DEFAULT 'Menunggu',
    PRIMARY KEY (`id_registrasi`),
    INDEX `fk_Registrasi_Kuota_Harian1_idx` (`id_kuota` ASC) VISIBLE,
    INDEX `fk_Registrasi_Pendaki_idx` (`id_pendaki` ASC) VISIBLE,
    CONSTRAINT `fk_Registrasi_Kuota_Harian1`
        FOREIGN KEY (`id_kuota`)
        REFERENCES `Kuota_Harian` (`id_kuota`)
        ON DELETE NO ACTION
        ON UPDATE NO ACTION,
    CONSTRAINT `fk_Registrasi_Pendaki`
        FOREIGN KEY (`id_pendaki`)
        REFERENCES `Pendaki` (`id_pendaki`)
        ON DELETE NO ACTION
        ON UPDATE NO ACTION
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS `Detail_Pendaki` (
    `id_registrasi` INT NOT NULL,
    `id_detail` INT NOT NULL AUTO_INCREMENT,
    `peran` ENUM('Ketua', 'Anggota') NOT NULL,
    `id_pendaki` INT NOT NULL,
    INDEX `fk_Detail_Pendaki_Registrasi1_idx` (`id_registrasi` ASC) VISIBLE,
    INDEX `fk_Detail_Pendaki_Pendaki1_idx` (`id_pendaki` ASC) VISIBLE,
    PRIMARY KEY (`id_detail`),
    CONSTRAINT `fk_Detail_Pendaki_Registrasi1`
        FOREIGN KEY (`id_registrasi`)
        REFERENCES `Registrasi` (`id_registrasi`)
        ON DELETE NO ACTION
        ON UPDATE NO ACTION,
    CONSTRAINT `fk_Detail_Pendaki_Pendaki1`
        FOREIGN KEY (`id_pendaki`)
        REFERENCES `Pendaki` (`id_pendaki`)
        ON DELETE NO ACTION
        ON UPDATE NO ACTION
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS `Pembayaran` (
    `id_pembayaran` INT NOT NULL AUTO_INCREMENT,
    `tanggal_pembayaran` DATETIME NOT NULL,
    `jumlah_bayar` DECIMAL(12,2) NOT NULL,
    `metode_pembayaran` ENUM('Transfer', 'E-Wallet', 'QRIS', 'Tunai') NULL,
    `status_pembayaran` ENUM('Menunggu', 'Lunas', 'Gagal', 'Refund') NOT NULL,
    `id_registrasi` INT NOT NULL,
    PRIMARY KEY (`id_pembayaran`),
    INDEX `fk_Pembayaran_Registrasi1_idx` (`id_registrasi` ASC) VISIBLE,
    UNIQUE INDEX `id_registrasi_UNIQUE` (`id_registrasi` ASC) VISIBLE,
    CONSTRAINT `fk_Pembayaran_Registrasi1`
        FOREIGN KEY (`id_registrasi`)
        REFERENCES `Registrasi` (`id_registrasi`)
        ON DELETE NO ACTION
        ON UPDATE NO ACTION
) ENGINE = InnoDB;