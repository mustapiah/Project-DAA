<?php
// Function to determine active menu
function is_active($page) {
    $current = basename($_SERVER['PHP_SELF']);
    return $current === $page ? 'active' : '';
}
?>
<!-- Sidebar -->
<aside class="sidebar">
    <div class="logo-area">
        <div class="logo-icon">A</div>
        <div class="logo-text">
            <h2>AutoJadwal</h2>
            <span>SYSTEM</span>
        </div>
    </div>
    
    <ul class="nav-menu">
        <!-- Using index.php for "Generate Jadwal" since that's the main feature -->
        <li class="nav-item">
            <a href="index.php" class="nav-link <?php echo is_active('index.php'); ?>">
                <span class="nav-icon">📅</span>
                Generate Jadwal
            </a>
        </li>
        <li class="nav-item">
            <a href="data.php" class="nav-link <?php echo is_active('data.php'); ?>">
                <span class="nav-icon">📁</span>
                Data Master
            </a>
        </li>
    </ul>
</aside>
