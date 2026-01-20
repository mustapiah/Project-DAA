-- =============================================
-- TEST CASE 4: IMPOSSIBLE (NO SOLUTION)
-- Deskripsi: Jumlah matakuliah melebihi slot yang tersedia.
-- Solusi: TIDAK ADA (False). Sistem harus memberi pesan "Gagal".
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

-- 1. Insert 2 Dosen
INSERT INTO dosen (kode, nama) VALUES
('D01', 'Professor X'),
('D02', 'Magneto');

-- 2. Insert 1 Ruangan (Sangat terbatas)
INSERT INTO ruangan (kode, nama, kapasitas) VALUES
('R_SOLO', 'Ruang Hanya Satu', 10);

-- 3. Insert 2 Slot Waktu
INSERT INTO waktu (hari, jam_mulai, jam_selesai) VALUES
('Senin', '08:00', '10:00'),
('Senin', '10:00', '12:00');

-- 4. Insert 5 Matakuliah
-- Total Slot Tersedia: 1 Ruangan x 2 Waktu = 2 Slot
-- Total Kebutuhan: 5 Matakuliah
-- HASIL: MUSTAHIL. Hanya 2 MK yang bisa masuk, 3 sisanya tidak dapat jadwal.
INSERT INTO matakuliah (kode, nama, sks, dosen_id) VALUES
('MK01', 'Mustahil 1', 3, 1),
('MK02', 'Mustahil 2', 3, 1),
('MK03', 'Mustahil 3', 3, 2),
('MK04', 'Mustahil 4', 3, 2),
('MK05', 'Mustahil 5', 3, 1);
