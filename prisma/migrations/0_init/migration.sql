-- CreateTable tb_user
CREATE TABLE `tb_user` (
    `id_user` INT NOT NULL AUTO_INCREMENT,
    `username` VARCHAR(50) NOT NULL,
    `password` VARCHAR(255) NOT NULL,
    `nama_lengkap` VARCHAR(100) NOT NULL,
    `role` ENUM('ADMIN', 'PETUGAS', 'OWNER') NOT NULL DEFAULT 'PETUGAS',
    `status_aktif` BOOLEAN NOT NULL DEFAULT true,
    `created_at` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updated_at` DATETIME(3) NOT NULL,

    UNIQUE INDEX `tb_user_username_key`(`username`),
    INDEX `tb_user_username_idx`(`username`),
    INDEX `tb_user_role_idx`(`role`),
    PRIMARY KEY (`id_user`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable tb_tarif
CREATE TABLE `tb_tarif` (
    `id_tarif` INT NOT NULL AUTO_INCREMENT,
    `jenis_kendaraan` ENUM('MOBIL', 'MOTOR', 'TRUCK') NOT NULL,
    `tarif_per_jam` DECIMAL(10, 2) NOT NULL,
    `tarif_per_hari` DECIMAL(10, 2) NOT NULL,
    `keterangan` VARCHAR(255),
    `created_at` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    INDEX `tb_tarif_jenis_kendaraan_idx`(`jenis_kendaraan`),
    PRIMARY KEY (`id_tarif`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable tb_area_parkir
CREATE TABLE `tb_area_parkir` (
    `id_area` INT NOT NULL AUTO_INCREMENT,
    `nama_area` VARCHAR(100) NOT NULL,
    `kapasitas` INT NOT NULL,
    `tersedia` INT NOT NULL,
    `created_at` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    UNIQUE INDEX `tb_area_parkir_nama_area_key`(`nama_area`),
    INDEX `tb_area_parkir_nama_area_idx`(`nama_area`),
    PRIMARY KEY (`id_area`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable tb_kendaraan
CREATE TABLE `tb_kendaraan` (
    `id_kendaraan` INT NOT NULL AUTO_INCREMENT,
    `no_plat` VARCHAR(20) NOT NULL,
    `jenis_kendaraan` ENUM('MOBIL', 'MOTOR', 'TRUCK') NOT NULL,
    `warna` VARCHAR(50),
    `pemilik` VARCHAR(100),
    `created_at` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    UNIQUE INDEX `tb_kendaraan_no_plat_key`(`no_plat`),
    INDEX `tb_kendaraan_no_plat_idx`(`no_plat`),
    INDEX `tb_kendaraan_jenis_kendaraan_idx`(`jenis_kendaraan`),
    PRIMARY KEY (`id_kendaraan`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable tb_transaksi
CREATE TABLE `tb_transaksi` (
    `id_transaksi` INT NOT NULL AUTO_INCREMENT,
    `no_plat` VARCHAR(20) NOT NULL,
    `jenis_kendaraan` ENUM('MOBIL', 'MOTOR', 'TRUCK') NOT NULL,
    `area` VARCHAR(100),
    `waktu_masuk` DATETIME(3) NOT NULL,
    `waktu_keluar` DATETIME(3),
    `durasi_jam` DECIMAL(5, 2),
    `biaya_parkir` DECIMAL(10, 2),
    `metode_pembayaran` VARCHAR(50),
    `uang_diberikan` DECIMAL(10, 2),
    `kembalian` DECIMAL(10, 2),
    `no_referensi` VARCHAR(20),
    `status` ENUM('MASUK', 'KELUAR') NOT NULL DEFAULT 'MASUK',
    `created_at` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    INDEX `tb_transaksi_no_plat_idx`(`no_plat`),
    INDEX `tb_transaksi_waktu_masuk_idx`(`waktu_masuk`),
    INDEX `tb_transaksi_no_referensi_idx`(`no_referensi`),
    PRIMARY KEY (`id_transaksi`),
    CONSTRAINT `tb_transaksi_no_plat_fkey` FOREIGN KEY (`no_plat`) REFERENCES `tb_kendaraan`(`no_plat`) ON DELETE CASCADE ON UPDATE CASCADE
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable tb_log_aktivitas
CREATE TABLE `tb_log_aktivitas` (
    `id_log` INT NOT NULL AUTO_INCREMENT,
    `id_user` INT NOT NULL,
    `aktivitas` VARCHAR(255) NOT NULL,
    `waktu` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    INDEX `tb_log_aktivitas_id_user_idx`(`id_user`),
    INDEX `tb_log_aktivitas_waktu_idx`(`waktu`),
    PRIMARY KEY (`id_log`),
    CONSTRAINT `tb_log_aktivitas_id_user_fkey` FOREIGN KEY (`id_user`) REFERENCES `tb_user`(`id_user`) ON DELETE CASCADE ON UPDATE CASCADE
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
