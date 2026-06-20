-- database/schema.sql
-- Jalankan file ini sekali untuk menyiapkan database VyanTravel

CREATE DATABASE IF NOT EXISTS vyantravel_db
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE vyantravel_db;

-- ============================================================
-- Tabel: users
-- ============================================================
CREATE TABLE IF NOT EXISTS users (
    id          INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nama_lengkap VARCHAR(100) NOT NULL,
    email       VARCHAR(150) NOT NULL UNIQUE,
    password    VARCHAR(255) NOT NULL,
    no_telp     VARCHAR(20)  DEFAULT NULL,
    role        ENUM('admin','pelanggan') NOT NULL DEFAULT 'pelanggan',
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================================
-- Tabel: paket_wisata
-- ============================================================
CREATE TABLE IF NOT EXISTS paket_wisata (
    id          INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nama_paket  VARCHAR(150) NOT NULL,
    destinasi   VARCHAR(150) NOT NULL,
    harga       DECIMAL(12,2) NOT NULL,
    deskripsi   TEXT,
    foto        VARCHAR(255)  DEFAULT NULL,
    durasi_hari TINYINT UNSIGNED DEFAULT 1,
    kuota       SMALLINT UNSIGNED DEFAULT 10,
    status      ENUM('aktif','nonaktif') DEFAULT 'aktif',
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================================
-- Tabel: bookings
-- ============================================================
CREATE TABLE IF NOT EXISTS bookings (
    id              INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    kode_booking    VARCHAR(20) NOT NULL UNIQUE,
    user_id         INT UNSIGNED NOT NULL,
    paket_id        INT UNSIGNED NOT NULL,
    tanggal_pesan   DATE NOT NULL,
    tanggal_berangkat DATE NOT NULL,
    jumlah_peserta  TINYINT UNSIGNED DEFAULT 1,
    total_harga     DECIMAL(14,2) NOT NULL,
    status          ENUM('pending','dikonfirmasi','dibatalkan') DEFAULT 'pending',
    catatan         TEXT,
    pdf_path        VARCHAR(255) DEFAULT NULL,
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id)  REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (paket_id) REFERENCES paket_wisata(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================================
-- Seed: akun admin default
-- Password: Admin@1234  (hash bcrypt)
-- ============================================================
INSERT INTO users (nama_lengkap, email, password, role) VALUES
(
    'Super Admin',
    'admin@vyantravel.com',
    '$2y$12$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi',
    'admin'
);
-- GANTI hash di atas dengan: echo password_hash('Admin@1234', PASSWORD_BCRYPT, ['cost'=>12]);

-- ============================================================
-- Seed: paket wisata contoh
-- ============================================================
INSERT INTO paket_wisata (nama_paket, destinasi, harga, deskripsi, durasi_hari, kuota) VALUES
('Bali Surga Tropis',   'Bali, Indonesia',       2500000, 'Nikmati keindahan Bali bersama keluarga: Ubud, Kuta, Tanah Lot.',     4, 20),
('Raja Ampat Diving',   'Raja Ampat, Papua',     6800000, 'Paket menyelam eksklusif di surga bawah laut Raja Ampat.',            5, 10),
('Yogyakarta Heritage', 'Yogyakarta, Indonesia', 1200000, 'Jelajahi Keraton, Borobudur, dan Prambanan dalam satu paket hemat.',   3, 30),
('Labuan Bajo Adventure','Labuan Bajo, NTT',     4500000, 'Komodo, Pink Beach, dan snorkeling di taman nasional Labuan Bajo.',   4, 15);
