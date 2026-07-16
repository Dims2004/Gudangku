<?php 
include '../koneksi.php';

// Batas data per halaman
$batas = 5;

// Ambil halaman dari URL, kalau tidak ada set default ke 1
$halaman = isset($_GET['halaman']) && is_numeric($_GET['halaman']) ? (int)$_GET['halaman'] : 1;

// Hitung posisi data awal
$halaman_awal = ($halaman > 1) ? ($halaman * $batas) - $batas : 0;

// Hitung total data
$data = mysqli_query($koneksi, "SELECT * FROM tb_cus");
$jumlah_data = mysqli_num_rows($data);
$total_halaman = ceil($jumlah_data / $batas);

// Ambil data sesuai batas
$data_customer = mysqli_query($koneksi, "SELECT * FROM tb_cus ORDER BY kode_cus DESC LIMIT $halaman_awal, $batas");
$nomor = $halaman_awal + 1;

// Debug jika data kosong
if (mysqli_num_rows($data_customer) == 0) {
    echo "<tr><td colspan='6' align='center'>Tidak ada data</td></tr>";
}

while ($row = mysqli_fetch_assoc($data_customer)) {
?>
    <tr>
        <td><?= $row['kode_cus']; ?></td>
        <td><?= $row['nama_cus']; ?></td>
        <td><?= $row['alamat_cus']; ?></td>
        <td><?= $row['email_cus']; ?></td>
        <td><?= $row['cp_cus']; ?></td>
        <td><?= $row['telepon_cus']; ?></td>
        <td>
            <a href="index.php?m=customer&s=hapus&kode_cus=<?= $row['kode_cus']; ?>" onclick="return confirm('Yakin Akan dihapus?')">
                <button class="btn btn-danger">Hapus</button>
            </a>
            |
            <a href="index.php?m=customer&s=ubah&kode_cus=<?= $row['kode_cus']; ?>">
                <button class="btn btn-primary">Ubah</button>
            </a>
        </td>
    </tr>
<?php 
} 
?>
