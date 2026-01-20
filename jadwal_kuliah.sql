-- =============================================
-- Database: jadwal_kuliah
-- Dataset Real (Tanpa Kolom Kelas)
-- =============================================

CREATE DATABASE IF NOT EXISTS jadwal_kuliah;
USE jadwal_kuliah;

-- =============================================
-- 1. Tabel Master
-- =============================================

-- Tabel Dosen
CREATE TABLE dosen (
    id INT PRIMARY KEY AUTO_INCREMENT,
    kode VARCHAR(10) NOT NULL UNIQUE,
    nama VARCHAR(255) NOT NULL
);

-- Tabel Ruangan
CREATE TABLE ruangan (
    id INT PRIMARY KEY AUTO_INCREMENT,
    kode VARCHAR(10) NOT NULL UNIQUE,
    nama VARCHAR(50) NOT NULL,
    kapasitas INT DEFAULT 40
);

-- Tabel Waktu
CREATE TABLE waktu (
    id INT PRIMARY KEY AUTO_INCREMENT,
    hari VARCHAR(20) NOT NULL,
    jam_mulai TIME NOT NULL,
    jam_selesai TIME NOT NULL
);

-- Tabel Matakuliah
CREATE TABLE matakuliah (
    id INT PRIMARY KEY AUTO_INCREMENT,
    kode VARCHAR(20) NOT NULL UNIQUE,
    nama VARCHAR(100) NOT NULL,
    sks INT NOT NULL,
    dosen_id INT,
    FOREIGN KEY (dosen_id) REFERENCES dosen(id)
);

-- Tabel Jadwal
CREATE TABLE jadwal (
    id INT PRIMARY KEY AUTO_INCREMENT,
    matakuliah_id INT NOT NULL,
    ruangan_id INT NOT NULL,
    waktu_id INT NOT NULL,
    FOREIGN KEY (matakuliah_id) REFERENCES matakuliah(id),
    FOREIGN KEY (ruangan_id) REFERENCES ruangan(id),
    FOREIGN KEY (waktu_id) REFERENCES waktu(id),
    UNIQUE KEY unique_ruangan_waktu (ruangan_id, waktu_id),
    UNIQUE KEY unique_matakuliah (matakuliah_id)
);

-- =============================================
-- 2. Insert Data
-- =============================================

-- Insert Dosen (Gabungan tim teaching dimasukkan satu string)
INSERT INTO dosen (kode, nama) VALUES
('DSN01', 'Dr. SAMSUL RIZAL, S.E., M.M.'),
('DSN02', 'Ir. IDA, S.Kom.,M.T & FAHRIM IRHAMNA RACHMAN S.KOM., M.T'),
('DSN03', 'EMIL AGUSALIM HABI TALIB, S.Pd.,M.Eng & Ir. MUHAMMAD FAISAL, S.SI.,M.T.,Ph.D.,IPM'),
('DSN04', 'Ir. MUHAMMAD FAISAL, S.SI.,M.T.,Ph.D.,IPM & DARNIATI, S.Kom.,M.T'),
('DSN05', 'M. NURHIDAYAT, ST., MT.'),
('DSN06', 'Dr. Ir. NENNY, S.T., M.T. & DESI ANGGREANI, S.kom.,MT'),
('DSN07', 'M. AGUSALIM, ST.,MT & Dr. Ir. ANDI MAKBUL SYAMSURI, S.T., M.T., IPM.'),
('DSN08', 'LUKMAN, S.Kom, M.T & RUNAL REZKIAWAN, S.Kom.,M.T'),
('DSN09', 'LUKMAN, S.Kom, M.T & EMIL AGUSALIM HABI TALIB, S.Pd.,M.Eng'),
('DSN10', 'DESI ANGGREANI, S.kom.,MT & CHYQUITHA DANUPUTRI, S.Kom, M.Kom'),
('DSN11', 'Ir. MUHAMMAD FAISAL, S.SI.,M.T.,Ph.D.,IPM');

-- Insert Ruangan
INSERT INTO ruangan (kode, nama, kapasitas) VALUES
('KB3.14', 'Ruang KB 3.14', 40),
('KB3.3', 'Ruang KB 3.3', 40),
('KB3.11', 'Ruang KB 3.11', 40),
('KB3.8', 'Ruang KB 3.8', 40),
('KB3.12', 'Ruang KB 3.12', 40),
('KB3.10', 'Ruang KB 3.10', 40),
('KB3.9', 'Ruang KB 3.9', 40);

-- Insert Waktu (Slot Waktu Unik dari Gambar + Assigned)
INSERT INTO waktu (hari, jam_mulai, jam_selesai) VALUES
-- Senin
('Senin', '07:30:00', '09:00:00'), -- Assigned for Empty
('Senin', '09:00:00', '10:30:00'), -- Real
('Senin', '13:00:00', '14:30:00'), -- Assigned for Empty
('Senin', '15:00:00', '16:30:00'), -- Real
-- Selasa
('Selasa', '07:30:00', '09:00:00'), -- Real
('Selasa', '09:00:00', '10:30:00'), -- Real
('Selasa', '10:30:00', '12:00:00'), -- Real
('Selasa', '13:00:00', '14:30:00'), -- Real
('Selasa', '15:00:00', '16:30:00'), -- Assigned for Empty
-- Rabu
('Rabu', '07:30:00', '09:00:00'), -- Real
('Rabu', '09:00:00', '10:30:00'); -- Real

-- Insert Matakuliah (Tanpa Kelas)
INSERT INTO matakuliah (kode, nama, sks, dosen_id) VALUES
('BW6042503', 'TECHNOPRENEURSHIP', 2, 1),
('CW6552022507', 'PEMROGRAMAN BERBASIS OBJEK', 2, 2),
('CW6552022553', 'DEVOPS AND CI/CD PIPELINES', 2, 3),
('CW6552022555', 'ADVANCED SOFTWARE DESIGN AND ARCHITECTURE', 2, 4),
('BW6042502', 'ETIKA PROFESI', 2, 5),
('BW6042504', 'METODOLOGI PENELITIAN', 2, 6),
('CP6552022544', 'STANDARISASI KESELAMATAN KERJA', 2, 7),
('CW6552022542', 'GRAFIK KOMPUTER', 2, 8),
('CW6552022551', 'CLOUD-NATIVE APP DEV', 2, 9),
('CW6552022541', 'DESAIN DAN ANALISIS ALGORITMA', 2, 10),
('CW6552022545', 'SISTEM PAKAR', 2, 11);
