-- =============================================
-- TEST CASE 1: STANDARD (BALANCED)
-- Deskripsi: Kasus normal dengan rasio matakuliah, ruangan, dan waktu yang seimbang.
-- Solusi: PASTI ADA. Mudah ditemukan.
-- =============================================

CREATE DATABASE IF NOT EXISTS jadwal_kuliah;
USE jadwal_kuliah;

-- Reset Tables (Menggunakan DELETE agar aman Foreign Key)
SET FOREIGN_KEY_CHECKS = 0;
DELETE FROM jadwal;
DELETE FROM matakuliah;
DELETE FROM ruangan;
DELETE FROM waktu;
DELETE FROM dosen;
-- Reset Auto Increment
ALTER TABLE jadwal AUTO_INCREMENT = 1;
ALTER TABLE matakuliah AUTO_INCREMENT = 1;
ALTER TABLE ruangan AUTO_INCREMENT = 1;
ALTER TABLE waktu AUTO_INCREMENT = 1;
ALTER TABLE dosen AUTO_INCREMENT = 1;
SET FOREIGN_KEY_CHECKS = 1;

-- 1. Insert 5 Dosen
INSERT INTO dosen (kode, nama) VALUES
('D01', 'Budi Santoso'),
('D02', 'Siti Aminah'),
('D03', 'Rina Wijaya'),
('D04', 'Andi Pratama'),
('D05', 'Dewi Sartika');

-- 2. Insert 3 Ruangan
INSERT INTO ruangan (kode, nama, kapasitas) VALUES
('R101', 'Lab Komputer', 30),
('R102', 'Kelas Teori A', 40),
('R103', 'Kelas Teori B', 40);

-- 3. Insert 8 Slot Waktu (2 Hari x 4 Slot)
INSERT INTO waktu (hari, jam_mulai, jam_selesai) VALUES
('Senin', '08:00', '10:00'),
('Senin', '10:00', '12:00'),
('Senin', '13:00', '15:00'),
('Senin', '15:00', '17:00'),
('Selasa', '08:00', '10:00'),
('Selasa', '10:00', '12:00'),
('Selasa', '13:00', '15:00'),
('Selasa', '15:00', '17:00');

-- 4. Insert 10 Matakuliah
-- Total Slot Tersedia (3 Ruangan x 8 Waktu) = 24 Slot
-- Total Kebutuhan = 10 Matakuliah
-- Hasil: SANGAT MUDAH (Banyak slot kosong)
INSERT INTO matakuliah (kode, nama, sks, dosen_id) VALUES
('MK01', 'Algo & Pemrograman', 3, 1),
('MK02', 'Basis Data', 3, 2),
('MK03', 'Struktur Data', 3, 3),
('MK04', 'Jaringan Komputer', 3, 4),
('MK05', 'Sistem Operasi', 3, 5),
('MK06', 'Pemrograman Web', 3, 1),
('MK07', 'Kecerdasan Buatan', 3, 2),
('MK08', 'Data Mining', 3, 3),
('MK09', 'Keamanan Jaringan', 3, 4),
('MK10', 'RPL', 3, 5);
