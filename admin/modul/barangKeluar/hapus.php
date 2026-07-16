<?php
include "sesi_admin.php";
if(isset($_GET['kode_transaksi_out'])){
	include "../koneksi.php";
	$id=$_GET['kode_transaksi_out'];

		$sql1   = "DELETE FROM tb_barang_out WHERE kode_transaksi_out= '$id'";

		
	$hapus1 = mysqli_query($koneksi,$sql1);
	if($hapus1){
//			echo 'Data Kelas Berhasil di Hapus ';
//			echo '<a href="index.php">Kembali</a>';
		header("Location: ?m=barangKeluar&s=awal");
	}else{
		echo 'Data Kelas GAGAL di Hapus';
		echo '<a href="index.php">Kembali</a>';
	}
}
?>
