<?php 
	
	include '../koneksi.php';

	if (isset($_POST['simpan'])) {
	$kode_petugas = $_POST['kode_petugas'];
	$nama = $_POST['nama'];
	$username = $_POST['username'];
	$password = md5($_POST['password']);;
	$telepon = $_POST['telepon'];

	if (empty($password)) {
		$sql = "UPDATE tb_petugas SET kode_petugas='$kode_petugas', nama='$nama', username='$username', telepon='$telepon' WHERE kode_petugas='$kode_petugas'";
		mysqli_query($koneksi, $sql);

	}else{
			$sql = "UPDATE tb_petugas SET kode_petugas='$kode_petugas', nama='$nama', username='$username', password='$password', telepon='$telepon' WHERE kode_petugas='$kode_petugas'";
		mysqli_query($koneksi, $sql);

	}

	if ($sql) {
		header("location: ?m=petugas&s=awal");
	}else{
		echo "gagal";
	}

	}





 ?>