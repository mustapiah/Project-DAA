CREATE DATABASE IF NOT EXISTS jadwal_kuliah;
USE jadwal_kuliah;

SET FOREIGN_KEY_CHECKS = 0;
DELETE FROM jadwal;
DELETE FROM matakuliah;
DELETE FROM ruangan;
DELETE FROM waktu;
DELETE FROM dosen;

ALTER TABLE jadwal AUTO_INCREMENT = 1;
ALTER TABLE matakuliah AUTO_INCREMENT = 1;
ALTER TABLE ruangan AUTO_INCREMENT = 1;
ALTER TABLE waktu AUTO_INCREMENT = 1;
ALTER TABLE dosen AUTO_INCREMENT = 1;
SET FOREIGN_KEY_CHECKS = 1;

INSERT INTO dosen (kode, nama) VALUES
('D01', 'Budi Santoso'),
('D02', 'Siti Aminah'),
('D03', 'Rina Wijaya'),
('D04', 'Andi Pratama'),
('D05', 'Dewi Sartika');


INSERT INTO ruangan (kode, nama, kapasitas) VALUES
('R101', 'Lab Komputer', 30),
('R102', 'Kelas Teori A', 40),
('R103', 'Kelas Teori B', 40);


INSERT INTO waktu (hari, jam_mulai, jam_selesai) VALUES
('Senin', '08:00', '10:00'),
('Senin', '10:00', '12:00'),
('Senin', '13:00', '15:00'),
('Senin', '15:00', '17:00'),
('Selasa', '08:00', '10:00'),
('Selasa', '10:00', '12:00'),
('Selasa', '13:00', '15:00'),
('Selasa', '15:00', '17:00');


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
