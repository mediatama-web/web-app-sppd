<?php
function tanggal_indonesia($tgl){
    $pecah = explode('-',$tgl);
    dd($pecah);
      $nama_bulan = array (
              1 => "Januari", "Februari", "Maret", "April", "Mei", "Juni", "Juli", "Agustus",
              "September", "Oktober", "November", "Desember");
      $tahun= $pecah[0];
      $bulan= $nama_bulan[(int)$pecah[1]];
      $tanggal=substr($pecah[2]);
      $text="";

          $text .=$tanggal ." ". $bulan ." ". $tahun;
      return $text;
}
