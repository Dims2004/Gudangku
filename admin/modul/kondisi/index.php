<?php 
include 'sesi_admin.php';
$modul = (isset($_GET['s']))?$_GET['s']:"awal";
switch($modul){
	case 'awal': default: include "modul/kondisi/title.php"; break;
	case 'simpan': include "modul/kondisi/simpan.php"; break;
	case 'hapus': include "modul/kondisi/hapus.php"; break;
	case 'ubah': include "modul/kondisi/ubah.php"; break;
	case 'update': include "modul/kondisi/update.php"; break;
	
}
 ?>