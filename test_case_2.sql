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

-- 1. Insert 3 Dosen
INSERT INTO dosen (kode, nama) VALUES
('D01', 'Dr. Strange'),
('D02', 'Tony Stark'),
('D03', 'Bruce Banner');

-- 2. Insert 2 Ruangan (Hanya 2 ruangan!)
INSERT INTO ruangan (kode, nama, kapasitas) VALUES
('R_KECIL', 'Ruang Sempit 1', 20),
('R_LAB', 'Lab Sempit 2', 20);

-- 3. Insert 6 Slot Waktu
INSERT INTO waktu (hari, jam_mulai, jam_selesai) VALUES
('Senin', '08:00', '10:00'),
('Senin', '10:00', '12:00'),
('Senin', '13:00', '15:00'),
('Selasa', '08:00', '10:00'),
('Selasa', '10:00', '12:00'),
('Selasa', '13:00', '15:00');

-- 4. Insert 10 Matakuliah
INSERT INTO matakuliah (kode, nama, sks, dosen_id) VALUES
('MK01', 'Fisika Kuantum', 3, 1),
('MK02', 'Mekanika', 3, 1),
('MK03', 'Time Travel 101', 3, 1),
('MK04', 'Multiverse Theory', 3, 1),
('MK05', 'Robotics', 3, 2),
('MK06', 'AI System', 3, 2),
('MK07', 'Nanotech', 3, 2),
('MK08', 'Gamma Radiation', 3, 3),
('MK09', 'Biology', 3, 3),
('MK10', 'Chemistry', 3, 3);
