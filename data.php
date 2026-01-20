<?php
/**
 * Halaman Data Master - Menampilkan data dosen, matakuliah, ruangan, waktu
 */
require_once 'config.php';

$conn = getConnection();
$tab = isset($_GET['tab']) ? $_GET['tab'] : 'matakuliah';

// Logika pengambilan data berdasarkan tab
$data = [];
if ($tab == 'matakuliah') {
    $data = $conn->query("
        SELECT m.*, d.nama as dosen_nama 
        FROM matakuliah m 
        LEFT JOIN dosen d ON m.dosen_id = d.id 
        ORDER BY m.kode
    ")->fetch_all(MYSQLI_ASSOC);
} elseif ($tab == 'dosen') {
    $data = $conn->query("SELECT * FROM dosen ORDER BY kode")->fetch_all(MYSQLI_ASSOC);
} elseif ($tab == 'ruangan') {
    $data = $conn->query("SELECT * FROM ruangan ORDER BY kode")->fetch_all(MYSQLI_ASSOC);
} elseif ($tab == 'waktu') {
    $data = $conn->query("SELECT * FROM waktu ORDER BY FIELD(hari, 'Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat'), jam_mulai")->fetch_all(MYSQLI_ASSOC);
}
?>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Data Master - AutoJadwal</title>
    <link rel="stylesheet" href="style.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
</head>
<body>
    
    <?php include 'sidebar.php'; ?>

    <main class="main-content">
        <div class="page-header">
            <div class="breadcrumb">Beranda / Data Master</div>
            <h1 class="page-title">Data Master Penjadwalan</h1>
            <p class="page-subtitle">Kelola dataset mata kuliah, dosen, ruangan, dan waktu untuk keperluan algoritma backtracking.</p>
        </div>

        <div class="card">
            <!-- Tabs -->
            <div class="tabs">
                <a href="?tab=matakuliah" class="tab-link <?php echo $tab == 'matakuliah' ? 'active' : ''; ?>">Mata Kuliah</a>
                <a href="?tab=dosen" class="tab-link <?php echo $tab == 'dosen' ? 'active' : ''; ?>">Dosen</a>
                <a href="?tab=ruangan" class="tab-link <?php echo $tab == 'ruangan' ? 'active' : ''; ?>">Ruangan</a>
                <a href="?tab=waktu" class="tab-link <?php echo $tab == 'waktu' ? 'active' : ''; ?>">Waktu</a>
            </div>

            <!-- Toolbar -->
            <div class="toolbar">
                <div class="search-box">
                    <span class="search-icon">🔍</span>
                    <input type="text" class="form-control" placeholder="Cari data...">
                </div>
                <div style="display: flex; gap: 8px;">
                    <button class="btn btn-outline">⚡ Filter</button>
                    <button class="btn btn-outline">📥 Export</button>
                </div>
            </div>

            <!-- Content Area -->
            <div class="table-container">
                <?php if ($tab == 'matakuliah'): ?>
                    <table>
                        <thead>
                            <tr>
                                <th width="50">No</th>
                                <th>Kode MK</th>
                                <th>Nama Mata Kuliah</th>
                                <th>SKS</th>
                                <th>Dosen Pengampu</th>
                                <th>Jenis</th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php $no = 1; foreach ($data as $row): ?>
                            <tr>
                                <td><?php echo $no++; ?></td>
                                <td><strong><?php echo $row['kode']; ?></strong></td>
                                <td><?php echo $row['nama']; ?></td>
                                <td><span class="sks-badge"><?php echo $row['sks']; ?></span></td>
                                <td>
                                    <div style="display: flex; align-items: center; gap: 8px;">
                                        <div style="width: 24px; height: 24px; background: #FFEDD5; color: #C2410C; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-size: 10px; font-weight: bold;">DS</div>
                                        <?php echo $row['dosen_nama']; ?>
                                    </div>
                                </td>
                                <td><span class="badge badge-green">Wajib</span></td>
                            </tr>
                            <?php endforeach; ?>
                        </tbody>
                    </table>

                <?php elseif ($tab == 'dosen'): ?>
                    <table>
                        <thead>
                            <tr>
                                <th width="50">No</th>
                                <th>Kode</th>
                                <th>Nama Dosen</th>
                                <th>Status</th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php $no = 1; foreach ($data as $row): ?>
                            <tr>
                                <td><?php echo $no++; ?></td>
                                <td><strong><?php echo $row['kode']; ?></strong></td>
                                <td><?php echo $row['nama']; ?></td>
                                <td><span class="badge badge-blue">Aktif</span></td>
                            </tr>
                            <?php endforeach; ?>
                        </tbody>
                    </table>

                <?php elseif ($tab == 'ruangan'): ?>
                    <table>
                        <thead>
                            <tr>
                                <th width="50">No</th>
                                <th>Kode Ruangan</th>
                                <th>Nama Ruangan</th>
                                <th>Kapasitas</th>
                                <th>Status</th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php $no = 1; foreach ($data as $row): ?>
                            <tr>
                                <td><?php echo $no++; ?></td>
                                <td><strong><?php echo $row['kode']; ?></strong></td>
                                <td><?php echo $row['nama']; ?></td>
                                <td><?php echo $row['kapasitas']; ?> Mahasiswa</td>
                                <td><span class="badge badge-green">Tersedia</span></td>
                            </tr>
                            <?php endforeach; ?>
                        </tbody>
                    </table>

                <?php elseif ($tab == 'waktu'): ?>
                    <table>
                        <thead>
                            <tr>
                                <th width="50">No</th>
                                <th>Hari</th>
                                <th>Jam Mulai</th>
                                <th>Jam Selesai</th>
                                <th>Label</th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php $no = 1; foreach ($data as $row): ?>
                            <tr>
                                <td><?php echo $no++; ?></td>
                                <td><span class="badge badge-gray"><?php echo $row['hari']; ?></span></td>
                                <td><?php echo substr($row['jam_mulai'], 0, 5); ?></td>
                                <td><?php echo substr($row['jam_selesai'], 0, 5); ?></td>
                                <td>Sesi <?php echo $no; ?></td>
                            </tr>
                            <?php endforeach; ?>
                        </tbody>
                    </table>
                <?php endif; ?>
            </div>
        </div>
    </main>
</body>
</html>
