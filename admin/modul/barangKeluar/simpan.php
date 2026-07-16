<?php 
include "sesi_admin.php";

if (isset($_POST['simpan'])) {
    include('../koneksi.php');

    // ambil data dari form
    $kode_transaksi_out = $_POST['kode_transaksi_out'];
    $tanggal        = $_POST['tanggal'];
    $kode_brg       = $_POST['kode_brg'];
    $nama_brg       = $_POST['nama_brg'];
    $satuan         = $_POST['satuan'];
    $rak            = $_POST['rak'];
    $kondisi        = $_POST['kondisi'];
    $isi_satuan     = $_POST['isi_satuan'];
    $quantity       = $_POST['quantity'];
    $alamat         = $_POST['alamat'];
    $kode_supplier  = $_POST['kode_supplier'];
    $supplier       = $_POST['supplier'];
    $petugas        = $_POST['petugas'];

    // insert ke tb_barang_out
    $insert = mysqli_query($koneksi, "INSERT INTO tb_barang_out 
        (kode_transaksi_out, tanggal, kode_brg, nama_brg, rak, kondisi, satuan, isi_satuan, quantity, alamat, kode_supplier, supplier, petugas) 
        VALUES 
        ('$kode_transaksi_out','$tanggal','$kode_brg','$nama_brg','$satuan','$rak','$kondisi','$isi_satuan','$quantity','$alamat','$kode_supplier','$supplier','$petugas')");

    if ($insert) {
        header("location: ?m=barangKeluar&s=awal");
        exit;
    } else {
        echo "Gagal simpan: " . mysqli_error($koneksi);
    }
}
?>
