<?php
/**
 * Algoritma Backtracking untuk Penjadwalan Matakuliah
 */

require_once 'config.php';

class JadwalBacktracking {
    private $conn;
    private $matakuliah = [];
    private $ruangan = [];
    private $waktu = [];
    private $jadwal = [];
    
    public function __construct() {
        $this->conn = getConnection();
        $this->loadData();
    }
    
    /**
     * Load semua data dari database
     */
    private function loadData() {
        // Load matakuliah dengan dosen
        $result = $this->conn->query("
            SELECT m.id, m.kode, m.nama, m.sks, m.dosen_id, d.nama as dosen_nama 
            FROM matakuliah m 
            LEFT JOIN dosen d ON m.dosen_id = d.id
        ");
        while ($row = $result->fetch_assoc()) {
            $this->matakuliah[] = $row;
        }
        
        // Load ruangan
        $result = $this->conn->query("SELECT * FROM ruangan");
        while ($row = $result->fetch_assoc()) {
            $this->ruangan[] = $row;
        }
        
        // Load waktu
        $result = $this->conn->query("SELECT * FROM waktu");
        while ($row = $result->fetch_assoc()) {
            $this->waktu[] = $row;
        }
    }
    
    /**
     * Cek apakah penempatan jadwal valid (tidak bentrok)
     */
    private function isValid($mkIndex, $ruanganId, $waktuId) {
        $currentMk = $this->matakuliah[$mkIndex];
        
        foreach ($this->jadwal as $j) {
            // Cek bentrok ruangan & waktu
            if ($j['ruangan_id'] == $ruanganId && $j['waktu_id'] == $waktuId) {
                return false;
            }
            
            // Cek bentrok dosen & waktu
            $mkIdxScheduled = $j['mk_index'];
            if ($this->matakuliah[$mkIdxScheduled]['dosen_id'] == $currentMk['dosen_id'] 
                && $j['waktu_id'] == $waktuId) {
                return false;
            }
        }
        
        return true;
    }
    
    /**
     * Algoritma Backtracking
     */
    private function backtrack($mkIndex) {
        // Base case: semua matakuliah sudah dijadwalkan
        if ($mkIndex >= count($this->matakuliah)) {
            return true;
        }
        
        // Coba setiap kombinasi ruangan dan waktu
        foreach ($this->ruangan as $ruangan) {
            foreach ($this->waktu as $waktu) {
                if ($this->isValid($mkIndex, $ruangan['id'], $waktu['id'])) {
                    // Pilih kombinasi ini
                    $this->jadwal[] = [
                        'mk_index' => $mkIndex,
                        'matakuliah_id' => $this->matakuliah[$mkIndex]['id'],
                        'ruangan_id' => $ruangan['id'],
                        'waktu_id' => $waktu['id']
                    ];
                    
                    // Rekursi ke matakuliah berikutnya
                    if ($this->backtrack($mkIndex + 1)) {
                        return true;
                    }
                    
                    // Backtrack: hapus pilihan terakhir
                    array_pop($this->jadwal);
                }
            }
        }
        
        // Tidak ada solusi yang valid
        return false;
    }
    
    /**
     * Generate jadwal dan simpan ke database
     */
    public function generateJadwal() {
        // Reset jadwal di database
        $this->conn->query("TRUNCATE TABLE jadwal");
        $this->jadwal = [];
        
        // Jalankan backtracking
        if ($this->backtrack(0)) {
            // Simpan hasil ke database
            $stmt = $this->conn->prepare("
                INSERT INTO jadwal (matakuliah_id, ruangan_id, waktu_id) 
                VALUES (?, ?, ?)
            ");
            
            foreach ($this->jadwal as $j) {
                $stmt->bind_param("iii", $j['matakuliah_id'], $j['ruangan_id'], $j['waktu_id']);
                $stmt->execute();
            }
            
            $stmt->close();
            return true;
        }
        
        return false;
    }
    
    /**
     * Ambil hasil jadwal dari database
     */
    public function getJadwal() {
        $result = $this->conn->query("
            SELECT 
                j.id,
                m.kode as mk_kode,
                m.nama as mk_nama,
                m.sks,
                d.nama as dosen,
                r.kode as ruangan_kode,
                r.nama as ruangan_nama,
                w.hari,
                w.jam_mulai,
                w.jam_selesai
            FROM jadwal j
            JOIN matakuliah m ON j.matakuliah_id = m.id
            JOIN dosen d ON m.dosen_id = d.id
            JOIN ruangan r ON j.ruangan_id = r.id
            JOIN waktu w ON j.waktu_id = w.id
            ORDER BY w.hari, w.jam_mulai, r.kode
        ");
        
        $jadwal = [];
        while ($row = $result->fetch_assoc()) {
            $jadwal[] = $row;
        }
        
        return $jadwal;
    }
    
    public function __destruct() {
        $this->conn->close();
    }
}
?>
