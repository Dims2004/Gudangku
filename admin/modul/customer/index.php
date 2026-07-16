<?php 
include 'sesi_admin.php';
$modul = (isset($_GET['s']))?$_GET['s']:"awal";
switch($modul){
	case 'awal': default: include "modul/customer/title.php"; break;
	case 'simpan': include "modul/customer/simpan.php"; break;
	case 'hapus': include "modul/customer/hapus.php"; break;
	case 'ubah': include "modul/customer/ubah.php"; break;
	case 'update': include "modul/customer/update.php"; break;
	
}
 ?>