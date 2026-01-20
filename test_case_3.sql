-- =============================================
-- TEST CASE 3: LARGE DATASET (STRESS TEST)
-- Deskripsi: Dataset besar (30 MK) untuk menguji kecepatan eksekusi.
-- Solusi: ADA.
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

-- 1. Insert 10 Dosen
INSERT INTO dosen (kode, nama) VALUES 
('D01', 'Dosen A'), ('D02', 'Dosen B'), ('D03', 'Dosen C'), ('D04', 'Dosen D'), ('D05', 'Dosen E'),
('D06', 'Dosen F'), ('D07', 'Dosen G'), ('D08', 'Dosen H'), ('D09', 'Dosen I'), ('D10', 'Dosen J');

-- 2. Insert 5 Ruangan
INSERT INTO ruangan (kode, nama, kapasitas) VALUES
('R1', 'Ruang 1', 50), ('R2', 'Ruang 2', 50), ('R3', 'Ruang 3', 50), ('R4', 'Ruang 4', 50), ('R5', 'Ruang 5', 50);

-- 3. Insert 20 Slot Waktu (Senin-Jumat, 4 slot per hari)
INSERT INTO waktu (hari, jam_mulai, jam_selesai) VALUES
('Senin','08:00','10:00'), ('Senin','10:00','12:00'), ('Senin','13:00','15:00'), ('Senin','15:00','17:00'),
('Selasa','08:00','10:00'), ('Selasa','10:00','12:00'), ('Selasa','13:00','15:00'), ('Selasa','15:00','17:00'),
('Rabu','08:00','10:00'), ('Rabu','10:00','12:00'), ('Rabu','13:00','15:00'), ('Rabu','15:00','17:00'),
('Kamis','08:00','10:00'), ('Kamis','10:00','12:00'), ('Kamis','13:00','15:00'), ('Kamis','15:00','17:00'),
('Jumat','08:00','10:00'), ('Jumat','10:00','12:00'), ('Jumat','13:00','15:00'), ('Jumat','15:00','17:00');

-- 4. Insert 30 Matakuliah
-- Kapasitas: 5 Ruangan x 20 Waktu = 100 Slot
-- Kebutuhan: 30 MK
-- Aman, tapi search space sangat luas.
INSERT INTO matakuliah (kode, nama, sks, dosen_id) VALUES
('MK01', 'Matkul 1', 3, 1), ('MK02', 'Matkul 2', 3, 2), ('MK03', 'Matkul 3', 3, 3), ('MK04', 'Matkul 4', 3, 4), ('MK05', 'Matkul 5', 3, 5),
('MK06', 'Matkul 6', 3, 6), ('MK07', 'Matkul 7', 3, 7), ('MK08', 'Matkul 8', 3, 8), ('MK09', 'Matkul 9', 3, 9), ('MK10', 'Matkul 10', 3, 10),
('MK11', 'Matkul 11', 3, 1), ('MK12', 'Matkul 12', 3, 2), ('MK13', 'Matkul 13', 3, 3), ('MK14', 'Matkul 14', 3, 4), ('MK15', 'Matkul 15', 3, 5),
('MK16', 'Matkul 16', 3, 6), ('MK17', 'Matkul 17', 3, 7), ('MK18', 'Matkul 18', 3, 8), ('MK19', 'Matkul 19', 3, 9), ('MK20', 'Matkul 20', 3, 10),
('MK21', 'Matkul 21', 3, 1), ('MK22', 'Matkul 22', 3, 2), ('MK23', 'Matkul 23', 3, 3), ('MK24', 'Matkul 24', 3, 4), ('MK25', 'Matkul 25', 3, 5),
('MK26', 'Matkul 26', 3, 6), ('MK27', 'Matkul 27', 3, 7), ('MK28', 'Matkul 28', 3, 8), ('MK29', 'Matkul 29', 3, 9), ('MK30', 'Matkul 30', 3, 10);
