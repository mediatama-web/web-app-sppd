<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;


class AdminController extends Controller
{
    public function admin()
    {
        return view('halaman_admin.kelola_akun.dashboard', [
            'dinas_dalam' => $this->dinas_dalam(),
            'dinas_luar' => $this->dinas_luar()
        ]);
    }

    public function kwitansi()
    {
        return view('halaman_admin.kelola_akun.dashboard', [
            'dinas_dalam' => $this->dinas_dalam(),
            'dinas_luar' => $this->dinas_luar()
        ]);
    }

    public function surat_tugas()
    {
        return view('halaman_admin.kelola_akun.dashboard', [
            'dinas_dalam' => $this->dinas_dalam(),
            'dinas_luar' => $this->dinas_luar()
        ]);
    }

    function dinas_dalam()
    {
        if (Auth::user()->status != "admin") {
            $unit = DB::table('tipe_user')->where('id_tipe', Auth::user()->id_tipe)->first();
            return DB::table('spj_staff')
                ->JOIN('program_kerja', 'spj_staff.kode_kegiatan', '=', 'program_kerja.kode_kegiatan')
                ->JOIN('skpd', 'skpd.id_skpd', '=', 'program_kerja.id_skpd')
                ->where('program_kerja.jenis_perjalanan', 'Dinas Dalam Daerah')
                ->where('spj_staff.unit', $unit->user_tipe)
                ->select(DB::raw('sum(jumlah_total) as jumlah_dinas_dalam'))
                ->first();
        } else {
            return DB::table('spj_staff')
                ->JOIN('program_kerja', 'spj_staff.kode_kegiatan', '=', 'program_kerja.kode_kegiatan')
                ->where('program_kerja.jenis_perjalanan', 'Dinas Dalam Daerah')
                ->select(DB::raw('sum(jumlah_total) as jumlah_dinas_dalam'))
                ->first();
        }
    }

    function dinas_luar()
    {
        if (Auth::user()->status != "admin") {
            $unit = DB::table('tipe_user')->where('id_tipe', Auth::user()->id_tipe)->first();
            return DB::table('spj_staff')
                ->JOIN('program_kerja', 'spj_staff.kode_kegiatan', '=', 'program_kerja.kode_kegiatan')
                ->JOIN('skpd', 'skpd.id_skpd', '=', 'program_kerja.id_skpd')
                ->where('program_kerja.jenis_perjalanan', 'Dinas Luar Daerah')
                ->where('spj_staff.unit', $unit->user_tipe)
                ->select(DB::raw('sum(jumlah_total) as jumlah_dinas_luar'))
                ->first();
        } else {
            return DB::table('spj_staff')
                ->JOIN('program_kerja', 'spj_staff.kode_kegiatan', '=', 'program_kerja.kode_kegiatan')
                ->where('program_kerja.jenis_perjalanan', 'Dinas Luar Daerah')
                ->select(DB::raw('sum(jumlah_total) as jumlah_dinas_luar'))
                ->first();
        }
    }
}
