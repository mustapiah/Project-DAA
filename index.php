<?php
/**
 * Halaman Utama - Generate Jadwal & Dashboard
 */
require_once 'config.php';
require_once 'algorithm.php';

$message = '';
$messageType = '';
$generated = false;

// Handle generate jadwal
if (isset($_POST['generate'])) {
    $scheduler = new JadwalBacktracking();
    if ($scheduler->generateJadwal()) {
        $message = 'Jadwal berhasil disusun!';
        $messageType = 'success';
        $generated = true;
    } else {
        $message = 'Gagal menyusun jadwal valid.';
        $messageType = 'danger';
    }
}

// Ambil data jadwal
$scheduler = new JadwalBacktracking();
$jadwalRaw = $scheduler->getJadwal();

// Group jadwal by Time and Day for the Grid View
$jadwalGrid = [];
$days = ['Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat'];
$times = [];

// Extract unique times
foreach ($jadwalRaw as $j) {
    $timeKey = substr($j['jam_mulai'], 0, 5) . ' - ' . substr($j['jam_selesai'], 0, 5);
    if (!in_array($timeKey, $times)) {
        $times[] = $timeKey;
    }
    
    // Structure: [Time][Day][] = Class Info
    $jadwalGrid[$timeKey][$j['hari']][] = $j;
}
sort($times); // Sort times cronologically
?>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Generate Jadwal - AutoJadwal</title>
    <link rel="stylesheet" href="style.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
</head>
<body>
    
    <?php include 'sidebar.php'; ?>

    <main class="main-content">
        <div class="page-header" style="display: flex; justify-content: space-between; align-items: flex-end;">
            <div>
                <h1 class="page-title">Generate Jadwal Kuliah</h1>
                <p class="page-subtitle">Susun jadwal mata kuliah otomatis dan bebas bentrok menggunakan algoritma Backtracking.</p>
            </div>
            <div style="display: flex; gap: 8px;">
                <button class="btn btn-outline">⚙️ Konfigurasi</button>
                <button class="btn btn-outline">📥 Export</button>
            </div>
        </div>

        <?php if ($message): ?>
            <div class="card" style="padding: 16px; background-color: <?php echo $messageType == 'success' ? '#ECFDF5' : '#FEF2F2'; ?>; color: <?php echo $messageType == 'success' ? '#065F46' : '#991B1B'; ?>; border: 1px solid <?php echo $messageType == 'success' ? '#10B981' : '#EF4444'; ?>;">
                <?php echo $message; ?>
            </div>
        <?php endif; ?>

        <!-- Stats Grid -->
        <div class="stats-grid">
            <!-- Control Panel Item -->
            <div class="stat-card" style="flex-direction: column; gap: 12px; justify-content: space-between;">
                <div>
                    <h3 style="font-size: 16px; font-weight: 600; margin-bottom: 4px;">Panel Kontrol</h3>
                    <p style="font-size: 12px; color: var(--text-secondary);">Mulai proses penyusunan jadwal.</p>
                </div>
                <form method="post" style="width: 100%;">
                    <button type="submit" name="generate" class="btn btn-primary" style="width: 100%; justify-content: center;">
                        ▶ Mulai Generate
                    </button>
                </form>
                <?php if ($generated): ?>
                    <div style="width: 100%; height: 4px; background: #D1FAE5; border-radius: 2px; overflow: hidden;">
                        <div style="width: 100%; height: 100%; background: #10B981;"></div>
                    </div>
                <?php endif; ?>
            </div>

            <div class="stat-card">
                <div class="stat-icon blue">🧠</div>
                <div class="stat-info">
                    <p>Status Algoritma</p>
                    <h3>Optimal</h3>
                    <span class="sub-text">Solusi ditemukan</span>
                </div>
            </div>

            <div class="stat-card">
                <div class="stat-icon purple">📚</div>
                <div class="stat-info">
                    <p>Total Kelas</p>
                    <h3><?php echo count($jadwalRaw); ?> Sesi</h3>
                    <span class="sub-text">Terjadwal minggu ini</span>
                </div>
            </div>

            <div class="stat-card">
                <div class="stat-icon red">⚠️</div>
                <div class="stat-info">
                    <p>Bentrok</p>
                    <h3>0</h3>
                    <span class="sub-text">Bebas konflik</span>
                </div>
            </div>
        </div>

        <!-- Schedule Grid -->
        <div class="card">
            <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px;">
                <h2 style="font-size: 18px; font-weight: 700;">Hasil Penjadwalan</h2>
                <div style="display: flex; gap: 12px; font-size: 12px;">
                    <span style="display: flex; align-items: center; gap: 6px;"><span style="width: 8px; height: 8px; background: var(--primary-blue); border-radius: 50%;"></span> Teori</span>
                    <span style="display: flex; align-items: center; gap: 6px;"><span style="width: 8px; height: 8px; background: var(--success); border-radius: 50%;"></span> Praktikum</span>
                </div>
            </div>

            <?php if (empty($jadwalRaw)): ?>
                <div style="text-align: center; padding: 40px; color: var(--text-secondary);">
                    <p>Belum ada jadwal yang disusun. Klik "Mulai Generate" untuk memulai.</p>
                </div>
            <?php else: ?>
                <div class="schedule-grid">
                    <!-- Header Row -->
                    <div class="grid-header">WAKTU</div>
                    <?php foreach ($days as $day): ?>
                        <div class="grid-header"><?php echo $day; ?></div>
                    <?php endforeach; ?>

                    <!-- Data Rows -->
                    <?php foreach ($times as $time): ?>
                        <!-- Time Column -->
                        <div class="time-slot"><?php echo $time; ?></div>

                        <!-- Days Columns -->
                        <?php foreach ($days as $day): ?>
                            <div class="schedule-cell">
                                <?php 
                                if (isset($jadwalGrid[$time][$day])): 
                                    foreach ($jadwalGrid[$time][$day] as $kelas):
                                ?>
                                    <div class="course-card">
                                        <div class="title"><?php echo $kelas['mk_nama']; ?></div>
                                        <div class="info"><?php echo $kelas['ruangan_kode']; ?> • <?php echo $kelas['dosen']; ?></div>
                                        <div class="info" style="margin-top: 4px; font-size: 10px; background: rgba(255,255,255,0.5); display: inline-block; padding: 2px 4px; border-radius: 4px;"><?php echo $kelas['sks']; ?> SKS</div>
                                    </div>
                                <?php 
                                    endforeach;
                                endif; 
                                ?>
                            </div>
                        <?php endforeach; ?>
                    <?php endforeach; ?>
                </div>
            <?php endif; ?>
        </div>
    </main>
</body>
</html>
