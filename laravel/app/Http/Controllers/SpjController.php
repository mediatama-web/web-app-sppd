<?php

namespace App\Http\Controllers;

use App\Models\Spj_staff;
use App\Models\KepalaDinas;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\File;
use RealRashid\SweetAlert\Facades\Alert;
// use Auth;

class SpjController extends Controller
{
    public function index()
    {
        if (Auth::user()->status != 'admin') {
            $index = Spj_staff::where('id_user', Auth::user()->id)->get();
        } else {
            $index = Spj_staff::all();
        }

        return view('halaman_admin.entry_spj.index', compact('index'));
    }

    public function cetak()
    {


        if (Auth::user()->status != 'admin') {
            if (isset($_GET['jenis_perjalanan'])) {
                $jenis = $_GET['jenis_perjalanan'];

                if ($_GET['jenis_perjalanan'] == '') {
                    $index = DB::table('spj_staff')->join('skpd', 'skpd.id_skpd', 'spj_staff.id_skpd')->join('program_kerja', 'spj_staff.kode_kegiatan', '=', 'program_kerja.kode_kegiatan')->where('id_user', Auth::user()->id)->select('skpd.*', 'spj_staff.id as id_spj', 'spj_staff.*', 'program_kerja.jenis_perjalanan')->get();
                } else {
                    $index =  DB::table('spj_staff')->join('skpd', 'skpd.id_skpd', 'spj_staff.id_skpd')->join('program_kerja', 'spj_staff.kode_kegiatan', '=', 'program_kerja.kode_kegiatan')->where('jenis_perjalanan', $jenis)->where('id_user', Auth::user()->id)->select('spj_staff.id as id_spj', 'spj_staff.*', 'program_kerja.jenis_perjalanan')->get();
                }
            } else {
                $index = DB::table('spj_staff')->join('skpd', 'skpd.id_skpd', 'spj_staff.id_skpd')->join('program_kerja', 'spj_staff.kode_kegiatan', '=', 'program_kerja.kode_kegiatan')->where('id_user', Auth::user()->id)->select('skpd.*', 'spj_staff.id as id_spj', 'spj_staff.*', 'program_kerja.jenis_perjalanan')->get();
            }
        } else {
            if (isset($_GET['jenis_perjalanan'])) {
                $jenis = $_GET['jenis_perjalanan'];

                if ($_GET['jenis_perjalanan'] == '') {
                    $index = DB::table('spj_staff')->join('program_kerja', 'spj_staff.kode_kegiatan', '=', 'program_kerja.kode_kegiatan')->select('spj_staff.id as id_spj', 'spj_staff.*', 'program_kerja.jenis_perjalanan')->get();
                } else {
                    $index =  DB::table('spj_staff')->join('program_kerja', 'spj_staff.kode_kegiatan', '=', 'program_kerja.kode_kegiatan')->where('jenis_perjalanan', $jenis)->select('spj_staff.id as id_spj', 'spj_staff.*', 'program_kerja.jenis_perjalanan')->get();
                }
            } else {
                $index = DB::table('spj_staff')->join('program_kerja', 'spj_staff.kode_kegiatan', '=', 'program_kerja.kode_kegiatan')->select('spj_staff.id as id_spj', 'spj_staff.*', 'program_kerja.jenis_perjalanan')->get();
            }
        }



        return view('halaman_admin.cetak_spj.index', compact('index'));
    }



    public function export(Request $request, $jenis = null)
    {

        if (Auth::user()->status != 'admin') {
            $query = DB::table('spj_staff')
                ->leftJoin('program_kerja', 'spj_staff.kode_kegiatan', '=', 'program_kerja.kode_kegiatan')
                ->leftJoin('detail_surat', 'spj_staff.no_sppd', '=', 'detail_surat.no_sppd')
                ->leftJoin('surat_tugas', 'detail_surat.surat_tugas_id', '=', 'surat_tugas.id')
                ->select('spj_staff.*', 'program_kerja.*', 'detail_surat.*', 'surat_tugas.*', 'spj_staff.nip as nipx', 'spj_staff.unit as unitnya')
                ->where('spj_staff.id_user', Auth::user()->id);

            if (!is_null($jenis) && $jenis !== '') {
                $query->where('program_kerja.jenis_perjalanan', $jenis);
            }

            $cetak = $query->get();
        } else {
            $query = DB::table('spj_staff')
                ->leftJoin('program_kerja', 'spj_staff.kode_kegiatan', '=', 'program_kerja.kode_kegiatan')
                ->leftJoin('detail_surat', 'spj_staff.no_sppd', '=', 'detail_surat.no_sppd')
                ->leftJoin('surat_tugas', 'detail_surat.surat_tugas_id', '=', 'surat_tugas.id')
                ->select('spj_staff.*', 'program_kerja.*', 'detail_surat.*', 'surat_tugas.*', 'spj_staff.nip as nipx', 'spj_staff.unit as unitnya');

            if (!is_null($jenis) && $jenis !== '') {
                $query->where('program_kerja.jenis_perjalanan', $jenis);
            }

            $cetak = $query->get();
        }

        return view('halaman_admin.cetak_spj.export', compact('cetak'));
    }



    //  public function export(Request $request)
    // {
    //     $jenis = $request->input('jenis_perjalanan');


    //     if (Auth::user()->status != 'admin') {
    //         if (!is_null($jenis) && $jenis !== '') {          
    //             $cetak =  DB::table('spj_staff')
    //                 ->join('program_kerja', 'spj_staff.kode_kegiatan', '=', 'program_kerja.kode_kegiatan')
    //                 ->join('detail_surat', 'spj_staff.no_sppd', '=', 'detail_surat.no_sppd')
    //                 ->join('surat_tugas', 'detail_surat.surat_tugas_id', '=', 'surat_tugas.id')
    //                 ->where('spj_staff.jenis_perjalanan', $jenis)                
    //                 ->where('spj_staff.id_user', Auth::user()->id)
    //                 ->get();
    //         } else {
    //             $cetak =  DB::table('spj_staff')
    //                 ->join('program_kerja', 'spj_staff.kode_kegiatan', '=', 'program_kerja.kode_kegiatan')
    //                 ->join('detail_surat', 'spj_staff.no_sppd', '=', 'detail_surat.no_sppd')
    //                 ->join('surat_tugas', 'detail_surat.surat_tugas_id', '=', 'surat_tugas.id')
    //                 ->select('spj_staff.*', 'program_kerja.*', 'detail_surat.*', 'surat_tugas.*', 'spj_staff.nip as nipx', 'spj_staff.unit as unitnya')

    //                 ->where('spj_staff.id_user', Auth::user()->id)
    //                 ->get();
    //         }
    //     } else {
    //         if (!is_null($jenis) && $jenis !== '') {
    //             $cetak =  DB::table('spj_staff')
    //                 ->join('program_kerja', 'spj_staff.kode_kegiatan', '=', 'program_kerja.kode_kegiatan')
    //                 ->join('detail_surat', 'spj_staff.no_sppd', '=', 'detail_surat.no_sppd')
    //                 ->join('surat_tugas', 'detail_surat.surat_tugas_id', '=', 'surat_tugas.id')
    //                 ->select('spj_staff.*', 'program_kerja.*', 'detail_surat.*', 'surat_tugas.*', 'spj_staff.nip as nipx', 'spj_staff.unit as unitnya')
    //                 ->get();
    //         } else {
    //             $cetak =  DB::table('spj_staff')
    //                 ->join('program_kerja', 'spj_staff.kode_kegiatan', '=', 'program_kerja.kode_kegiatan')
    //                 ->join('detail_surat', 'spj_staff.no_sppd', '=', 'detail_surat.no_sppd')
    //                 ->join('surat_tugas', 'detail_surat.surat_tugas_id', '=', 'surat_tugas.id')
    //                 ->select('spj_staff.*', 'program_kerja.*', 'detail_surat.*', 'surat_tugas.*', 'spj_staff.nip as nipx', 'spj_staff.unit as unitnya')
    //                 ->get();
    //         }
    //     }

    //     return view('halaman_admin.cetak_spj.export', compact('cetak'));
    // }




    // public function export($jenis = NULL)   {

    //     if (Auth::user()->status != 'admin') {
    //         if ($jenis != '') {
    //             $cetak =  DB::table('spj_staff')->join('program_kerja', 'spj_staff.kode_kegiatan', '=', 'program_kerja.kode_kegiatan')->join('detail_surat', 'spj_staff.no_sppd', '=', 'detail_surat.no_sppd')->join('surat_tugas', 'detail_surat.surat_tugas_id', '=', 'surat_tugas.id')->where('jenis_perjalanan', $jenis)->where('spj_staff.id_user', Auth::user()->id)->get();
    //         } else {

    //             $cetak =  DB::table('spj_staff')
    //             ->join('program_kerja', 'spj_staff.kode_kegiatan', '=', 'program_kerja.kode_kegiatan')
    //             ->join('detail_surat', 'spj_staff.no_sppd', '=', 'detail_surat.no_sppd')
    //             ->join('surat_tugas', 'detail_surat.surat_tugas_id', '=', 'surat_tugas.id')
    //             ->select('spj_staff.*','program_kerja.*','detail_surat.*','surat_tugas.*','spj_staff.nip as nipx','spj_staff.unit as unitnya')
    //             ->where('spj_staff.id_user', Auth::user()->id)->get();
    //         }
    //     } else {
    //         if ($jenis != '') {                
    //             $cetak =  DB::table('spj_staff')
    //             ->join('program_kerja', 'spj_staff.kode_kegiatan', '=', 'program_kerja.kode_kegiatan')
    //             ->join('detail_surat', 'spj_staff.no_sppd', '=', 'detail_surat.no_sppd')
    //             ->join('surat_tugas', 'detail_surat.surat_tugas_id', '=', 'surat_tugas.id')
    //             ->select('spj_staff.*','program_kerja.*','detail_surat.*','surat_tugas.*','spj_staff.nip as nipx','spj_staff.unit as unitnya')
    //             ->where('program_kerja.jenis_perjalanan', $jenis)->get();
    //         } else {

    //             $cetak =  DB::table('spj_staff')
    //             ->join('program_kerja', 'spj_staff.kode_kegiatan', '=', 'program_kerja.kode_kegiatan')
    //             ->join('detail_surat', 'spj_staff.no_sppd', '=', 'detail_surat.no_sppd') 
    //             ->join('surat_tugas', 'detail_surat.surat_tugas_id', '=', 'surat_tugas.id') 
    //             ->select('spj_staff.*','program_kerja.*','detail_surat.*','surat_tugas.*','spj_staff.nip as nipx','spj_staff.unit as unitnya')               
    //             ->where('program_kerja.jenis_perjalanan', Auth::user()->id_user)->get();         

    //         }
    //     }

    //     return view('halaman_admin.cetak_spj.export', compact('cetak'));
    // }


    // if (Auth::user()->status != 'admin') {
    //     if ($jenis != '') {

    //         $spj =  DB::table('spj_staff');
    //         // $kode_jenis = explode("/", 'spj_staff.kode_kegiatan');
    //         // $hasil = str_pad($kode_jenis[0], strlen($kode_jenis[0]), '0', STR_PAD_LEFT);
    //         $cetak = $spj
    //         // ->select('spj_staff.*', 'tj_perjadin.*', 'program_kerja.*', 'detail_surat.*', 'surat_tugas.*')
    //         // ->join('tj_perjadin', 'tj_perjadin.kode_rekening', '=', $hasil)
    //         ->join('program_kerja', 'spj_staff.kode_kegiatan', '=', 'program_kerja.kode_kegiatan')
    //         ->join('detail_surat', 'spj_staff.no_sppd', '=', 'detail_surat.no_sppd')
    //         ->join('surat_tugas', 'detail_surat.surat_tugas_id', '=', 'surat_tugas.id')
    //         // ->where('tj_perjadin.jenis_perjalanan','=',$jenis)
    //         ->where('spj_staff.id_user', Auth::user()->id)
    //         ->get();
    //     } else {

    //         $cetak =  DB::table('spj_staff')                
    //         ->join('program_kerja', 'spj_staff.kode_kegiatan', '=', 'program_kerja.kode_kegiatan')
    //         ->join('detail_surat', 'spj_staff.no_sppd', '=', 'detail_surat.no_sppd')
    //         ->join('surat_tugas', 'detail_surat.surat_tugas_id', '=', 'surat_tugas.id')
    //         ->select('spj_staff.*','program_kerja.*','detail_surat.*','surat_tugas.*','spj_staff.nip as nipx','spj_staff.unit as unitnya')
    //         ->where('spj_staff.id_user', Auth::user()->id)->get();
    //     }
    // } else {
    //     if ($jenis != '') {                         

    //         $spj =  DB::table('spj_staff');
    //         // $kode_jenis = explode("/", 'spj_staff.kode_kegiatan');
    //         // $hasil = str_pad($kode_jenis[0], strlen($kode_jenis[0]), '0', STR_PAD_LEFT);
    //         $cetak = $spj      
    //         ->select('spj_staff.*','program_kerja.*','detail_surat.*','surat_tugas.*','spj_staff.nip as nipx','spj_staff.unit as unitnya', 'tj_perjadin.*')
    //         // ->join('tj_perjadin', 'tj_perjadin.kode_rekening', '=', $hasil)
    //         // ->join('tj_perjadin','tj_perjadin.kode_rekening','=', DB::raw('SUBSTRING_INDEX(spj_staff.kode_kegiatan,"/",-1)'))
    //         ->join('program_kerja', 'spj_staff.kode_kegiatan', '=', 'program_kerja.kode_kegiatan')
    //         ->join('detail_surat', 'spj_staff.no_sppd', '=', 'detail_surat.no_sppd')
    //         ->join('surat_tugas', 'detail_surat.surat_tugas_id', '=', 'surat_tugas.id')
    //         // ->where('tj_perjadin.jenis_perjalanan','=', $jenis)
    //         ->get();
    //     } else {


    //         $cetak =  DB::table('spj_staff')
    //         ->join('program_kerja', 'spj_staff.kode_kegiatan', '=', 'program_kerja.kode_kegiatan')
    //         ->join('detail_surat', 'spj_staff.no_sppd', '=', 'detail_surat.no_sppd') 
    //         ->join('surat_tugas', 'detail_surat.surat_tugas_id', '=', 'surat_tugas.id') 
    //         ->select('spj_staff.*','program_kerja.*','detail_surat.*','surat_tugas.*','spj_staff.nip as nipx','spj_staff.unit as unitnya')               
    //         ->get();         

    //     }
    // }


    // return view('halaman_admin.cetak_spj.export', compact('cetak'));

    public function cetak2($id)
    {

        if (Auth::user()->status != 'admin') {

            $cetak = DB::table('spj_staff AS a')
                ->join('skpd', 'skpd.id_skpd', 'a.id_skpd')
                ->join('program_kerja', 'a.kode_kegiatan', '=', 'program_kerja.kode_kegiatan')
                ->leftJoin(DB::raw('tanda_tangan_dokumen kpa'), 'a.tanda_tangan_pa_kpa', '=', 'kpa.id')
                ->leftJoin(DB::raw('tanda_tangan_dokumen bend'), 'a.tanda_tangan_bend', '=', 'bend.id')
                ->leftJoin(DB::raw('tanda_tangan_dokumen pptk'), 'a.tanda_tangan_pptk', '=', 'pptk.id')
                ->where('a.id', $id)
                ->select(DB::raw("a.*
                    , skpd.*
                    , skpd.nip_bend as nip_skpd
                    , program_kerja.*

                    , kpa.nama_lengkap as nama_kpa
                    , kpa.nip as nip_kpa
                    , kpa.status_jabatan as jabatan_kpa

                    , bend.nama_lengkap as nama_bend
                    , bend.nip as nip_bend
                    , bend.status_jabatan as jabatan_bend

                    , pptk.nama_lengkap as nama_pptk
                    , pptk.nip as nip_pptk
                "))
                ->first();

            // $cetak = DB::table('spj_staff')->join('program_kerja', 'spj_staff.kode_kegiatan', '=', 'program_kerja.kode_kegiatan')->where('id_user', Auth::user()->id)->first();
            $kepala = KepalaDinas::where('id_skpd', Auth::user()->id_skpd)->first();

            $tipe = DB::table('spj_staff')
                ->join('skpd', 'skpd.id_skpd', 'spj_staff.id_skpd')
                ->JOIN('users', 'spj_staff.id_user', '=', 'users.id')
                ->JOIN('tipe_user', 'users.id_tipe', '=', 'tipe_user.id_tipe')
                ->where('users.id', Auth::user()->id)
                ->first();
        } else {


            $cetak = DB::table('spj_staff AS a')
                ->join('skpd', 'skpd.id_skpd', 'a.id_skpd')
                ->join('program_kerja', 'a.kode_kegiatan', '=', 'program_kerja.kode_kegiatan')
                ->leftJoin('tanda_tangan_dokumen as kpa', 'a.tanda_tangan_pa_kpa', '=', 'kpa.id')
                ->leftJoin('tanda_tangan_dokumen as bend', 'a.tanda_tangan_pa_bend', '=', 'bend.id')
                ->leftJoin('tanda_tangan_dokumen as pptk', 'a.tanda_tangan_pa_pptk', '=', 'pptk.id')
                ->where('a.id', $id)
                ->select(DB::raw("a.*
                    , skpd.*
                    , skpd.nip_bend as nip_skpd
                    , program_kerja.*

                    , kpa.nama_lengkap as nama_kpa
                    , kpa.nip as nip_kpa
                    , kpa.status_jabatan as jabatan_kpa

                    , bend.nama_lengkap as nama_bend
                    , bend.nip as nip_bend
                    , bend.status_jabatan as jabatan_bend

                    , pptk.nama_lengkap as nama_pptk
                    , pptk.nip as nip_pptk
                "))
                ->first();

            // $cetak = DB::table('spj_staff')->join('program_kerja', 'spj_staff.kode_kegiatan', '=', 'program_kerja.kode_kegiatan')->first();
            $kepala = KepalaDinas::where('id_skpd', Auth::user()->id_skpd)->first();

            $tipe = DB::table('spj_staff')
                ->join('skpd', 'skpd.id_skpd', 'spj_staff.id_skpd')
                ->JOIN('users', 'spj_staff.id_user', '=', 'users.id')
                ->JOIN('tipe_user', 'users.id_tipe', '=', 'tipe_user.id_tipe')
                ->first();
        }

        return response()->json([
            'cetak' => $cetak,
            'tipe' => $tipe,
            'kepala' => $kepala
        ]);

        // return view('halaman_admin.cetak_spj.cetak', [
        //     "cetak" => $cetak,
        //     "tipe" => $tipe,
        //     "kepala" => $kepala

        // ]);
    }

    public function get_spj_staff()
    {
        $id = $_GET['id'];
        $index = Spj_staff::find($id);
        return response()->json($index);
    }

    public function create()
    {
        return view('halaman_admin.entry_spj.tambah');
    }

    public function store(Request $request)
    {

        $request->validate([
            'sisa_nilai_kegiatan' => 'required',
        ]);

        $tambah =  new Spj_staff;

        $tambah->tanggal = date('Y-m-d');
        $tambah->no_sppd = $request->no_sppd;
        $tambah->nama_lengkap = $request->nama_lengkap;
        $tambah->nip = $request->nip;
        $tambah->jabatan = $request->jabatan;
        $tambah->pangkat = $request->pangkat;
        $tambah->golongan = $request->golongan;
        $tambah->unit = $request->unit;
        $tambah->tingkat_biaya = $request->tingkat_biaya;
        $tambah->tanggal_berangkat = $request->tanggal_berangkat;
        $tambah->tanggal_kembali = $request->tanggal_kembali;
        $tambah->selama = $request->selama;
        $tambah->tinggal_to_bandara_terminal = $request->tinggal_to_bandara_terminal;
        $tambah->bandara_terminal_to_tujuan = $request->bandara_terminal_to_tujuan;
        $tambah->tujuan_bandara_terminal = $request->tujuan_bandara_terminal;
        $tambah->bandara_terminal_tinggal = $request->bandara_terminal_tinggal;
        $tambah->biaya_hotel = $request->biaya_hotel;
        $tambah->belanja_bbm = $request->belanja_bbm;
        $tambah->transport_pp = $request->transport_pp;
        $tambah->medical_checkup = $request->medical_checkup;
        $tambah->total_riil = $request->total_riil;
        $tambah->uang_harian = $request->uang_harian;
        $tambah->biaya_transportasi_darat = $request->biaya_transportasi_darat;
        $tambah->biaya_tiket_pesawat = $request->biaya_tiket_pesawat;
        $tambah->biaya_bahan_bakar = $request->biaya_bahan_bakar;
        $tambah->biaya_penginapan = $request->biaya_penginapan;
        $tambah->biaya_representase = $request->biaya_representase;
        $tambah->daftar_pernyataan = $request->daftar_pernyataan;
        $tambah->total_perjalanan_dinas = $request->total_perjalanan_dinas;
        $tambah->kode_kegiatan = $request->kode_kegiatan;
        $tambah->nama_kegiatan = $request->nama_kegiatan;
        $tambah->nilai_kegiatan = $request->nilai_kegiatan;
        $tambah->sisa_nilai_kegiatan = $request->sisa_nilai_kegiatan;
        // $tambah->kode_rekening = $request->kode_rekening;
        $tambah->keperluan = $request->keperluan;
        $tambah->daerah_tujuan = $request->daerah_tujuan;
        $tambah->instansi_tujuan = $request->instansi_tujuan;
        $tambah->keberangkatan_nama_pesawat_ka_bus_kapal_lainnya = $request->keberangkatan_nama_pesawat_ka_bus_kapal_lainnya;
        $tambah->keberangkatan_kode_booking = $request->keberangkatan_kode_booking;
        $tambah->keberangkatan_nomor_tiket = $request->keberangkatan_nomor_tiket;
        $tambah->keberangkatan_nomor_seat = $request->keberangkatan_nomor_seat;
        $tambah->keberangkatan_nomor_flight = $request->keberangkatan_nomor_flight;
        $tambah->harga_tiket_berangkat = $request->harga_tiket_berangkat;

        $tambah->kedatangan_nama_pesawat_ka_bus_kapal_lainnya = $request->kedatangan_nama_pesawat_ka_bus_kapal_lainnya;
        $tambah->kedatangan_kode_booking = $request->kedatangan_kode_booking;
        $tambah->kedatangan_nomor_tiket = $request->kedatangan_nomor_tiket;
        $tambah->kedatangan_nomor_seat = $request->kedatangan_nomor_seat;
        $tambah->kedatangan_nomor_flight = $request->kedatangan_nomor_flight;
        $tambah->harga_tiket_datang = $request->harga_tiket_datang;

        $tambah->nama_hotel = $request->nama_hotel;
        $tambah->nomor_kamar = $request->nomor_kamar;

        // Menyimpan tanggal check-in, jika tidak dipilih akan disimpan sebagai NULL
        $tambah->tgl_checkin = $request->tgl_checkin ? $request->tgl_checkin : null;

        // Menyimpan tanggal check-out, jika tidak dipilih akan disimpan sebagai NULL
        $tambah->tgl_checkout = $request->tgl_checkout ? $request->tgl_checkout : null;

        $tambah->email = $request->email;
        $tambah->telp_hotel = $request->telp_hotel;
        $tambah->alamat_hotel = $request->alamat_hotel;

        $tambah->tanda_tangan_pa_kpa = $request->tanda_tangan_pa_kpa;
        $tambah->tanda_tangan_bend = $request->tanda_tangan_bend;
        $tambah->tanda_tangan_pptk = ($request->pptk ?? false) ? $request->tanda_tangan_pptk : NULL;

        if ($request->dokumen_pendukung) {
            $file = $request->file('dokumen_pendukung');
            $file_nama = time() . $file->getClientOriginalName();
            $file->move('gambar', $file_nama);
            $tambah->dokumen_pendukung = $file_nama;
        }
        $tambah->jumlah_total =  $request->total_riil + $request->total_perjalanan_dinas;

        $tambah->id_user = Auth::user()->id;
        $tambah->id_skpd = Auth::user()->id_skpd;

        $tambah->save();

        DB::table('program_kerja')->where('kode_kegiatan', $request->kode_kegiatan)->update(['nilai' => $request->sisa_nilai_kegiatan]);

        Alert::success('Data Berhasil', 'Data Berhasil ditambahkan');
        return redirect()->route('kelola_spj');
    }

    public function edit($id)
    {
        $edit = Spj_staff::find($id);
        return view('halaman_admin.entry_spj.edit', compact('edit'));
    }

    public function update(Request $request, $id)
    {
        $update = Spj_staff::find($id);

        if ($request->dokumen_pendukung) {

            $update->no_sppd = $request->no_sppd;
            $update->nama_lengkap = $request->nama_lengkap;
            $update->nip = $request->nip;
            $update->jabatan = $request->jabatan;
            $update->pangkat = $request->pangkat;
            $update->golongan = $request->golongan;
            $update->unit = $request->unit;
            $update->tingkat_biaya = $request->tingkat_biaya;
            $update->tanggal_berangkat = $request->tanggal_berangkat;
            $update->tanggal_kembali = $request->tanggal_kembali;
            $update->selama = $request->selama;
            $update->tinggal_to_bandara_terminal = $request->tinggal_to_bandara_terminal;
            $update->bandara_terminal_to_tujuan = $request->bandara_terminal_to_tujuan;
            $update->tujuan_bandara_terminal = $request->tujuan_bandara_terminal;
            $update->bandara_terminal_tinggal = $request->bandara_terminal_tinggal;
            $update->biaya_hotel = $request->biaya_hotel;
            $update->belanja_bbm = $request->belanja_bbm;
            $update->transport_pp = $request->transport_pp;
            $update->medical_checkup = $request->medical_checkup;
            $update->total_riil = $request->total_riil;
            $update->uang_harian = $request->uang_harian;
            $update->biaya_transportasi_darat = $request->biaya_transportasi_darat;
            $update->biaya_tiket_pesawat = $request->biaya_tiket_pesawat;
            $update->biaya_bahan_bakar = $request->biaya_bahan_bakar;
            $update->biaya_penginapan = $request->biaya_penginapan;
            $update->biaya_representase = $request->biaya_representase;
            $update->daftar_pernyataan = $request->daftar_pernyataan;
            $update->total_perjalanan_dinas = $request->total_perjalanan_dinas;
            $update->kode_kegiatan = $request->kode_kegiatan;
            $update->nama_kegiatan = $request->nama_kegiatan;

            $update->nilai_kegiatan = $request->nilai_kegiatan;
            $update->sisa_nilai_kegiatan = $request->sisa_nilai_kegiatan;
            $update->keperluan = $request->keperluan;
            $update->daerah_tujuan = $request->daerah_tujuan;
            $update->instansi_tujuan = $request->instansi_tujuan;
            $update->keberangkatan_nama_pesawat_ka_bus_kapal_lainnya = $request->keberangkatan_nama_pesawat_ka_bus_kapal_lainnya;
            $update->keberangkatan_kode_booking = $request->keberangkatan_kode_booking;
            $update->keberangkatan_nomor_tiket = $request->keberangkatan_nomor_tiket;
            $update->keberangkatan_nomor_seat = $request->keberangkatan_nomor_seat;
            $update->harga_tiket_berangkat = $request->harga_tiket_berangkat;

            $update->kedatangan_nama_pesawat_ka_bus_kapal_lainnya = $request->kedatangan_nama_pesawat_ka_bus_kapal_lainnya;
            $update->kedatangan_kode_booking = $request->kedatangan_kode_booking;
            $update->kedatangan_nomor_tiket = $request->kedatangan_nomor_tiket;
            $update->kedatangan_nomor_seat = $request->kedatangan_nomor_seat;
            $update->kedatangan_nomor_flight = $request->kedatangan_nomor_flight;
            $update->harga_tiket_datang = $request->harga_tiket_datang;
            $update->nama_hotel = $request->nama_hotel;
            $update->nomor_kamar = $request->nomor_kamar;

            $update->tanda_tangan_pa_kpa = $request->tanda_tangan_pa_kpa;
            $update->tanda_tangan_bend = $request->tanda_tangan_bend;
            $update->tanda_tangan_pptk = ($request->pptk ?? false) ? $request->tanda_tangan_pptk : NULL;

            $update->email = $request->email;
            $update->telp_hotel = $request->telp_hotel;
            $update->alamat_hotel = $request->alamat_hotel;

            $file = $request->file('dokumen_pendukung');
            $file_nama = time() . $file->getClientOriginalName();
            $file->move('gambar', $file_nama);
            File::delete('gambar', $update->dokumen_pendukung);
            $update->dokumen_pendukung = $file_nama;

            $update->jumlah_total = $request->total_riil + $request->total_perjalanan_dinas;

            $update->save();
        } else {
            $update->no_sppd = $request->no_sppd;
            $update->nama_lengkap = $request->nama_lengkap;
            $update->nip = $request->nip;
            $update->jabatan = $request->jabatan;
            $update->pangkat = $request->pangkat;
            $update->golongan = $request->golongan;
            $update->unit = $request->unit;
            $update->tingkat_biaya = $request->tingkat_biaya;
            $update->tanggal_berangkat = $request->tanggal_berangkat;
            $update->tanggal_kembali = $request->tanggal_kembali;
            $update->selama = $request->selama;
            $update->tinggal_to_bandara_terminal = $request->tinggal_to_bandara_terminal;
            $update->bandara_terminal_to_tujuan = $request->bandara_terminal_to_tujuan;
            $update->tujuan_bandara_terminal = $request->tujuan_bandara_terminal;
            $update->bandara_terminal_tinggal = $request->bandara_terminal_tinggal;
            $update->biaya_hotel = $request->biaya_hotel;
            $update->belanja_bbm = $request->belanja_bbm;
            $update->transport_pp = $request->transport_pp;
            $update->medical_checkup = $request->medical_checkup;
            $update->total_riil = $request->total_riil;
            $update->uang_harian = $request->uang_harian;
            $update->biaya_transportasi_darat = $request->biaya_transportasi_darat;
            $update->biaya_tiket_pesawat = $request->biaya_tiket_pesawat;
            $update->biaya_bahan_bakar = $request->biaya_bahan_bakar;
            $update->biaya_penginapan = $request->biaya_penginapan;
            $update->biaya_representase = $request->biaya_representase;
            $update->daftar_pernyataan = $request->daftar_pernyataan;
            $update->total_perjalanan_dinas = $request->total_perjalanan_dinas;
            $update->kode_kegiatan = $request->kode_kegiatan;
            $update->nama_kegiatan = $request->nama_kegiatan;

            $update->nilai_kegiatan = $request->nilai_kegiatan;
            $update->sisa_nilai_kegiatan = $request->sisa_nilai_kegiatan;
            $update->keperluan = $request->keperluan;
            $update->daerah_tujuan = $request->daerah_tujuan;
            $update->instansi_tujuan = $request->instansi_tujuan;
            $update->keberangkatan_nama_pesawat_ka_bus_kapal_lainnya = $request->keberangkatan_nama_pesawat_ka_bus_kapal_lainnya;
            $update->keberangkatan_kode_booking = $request->keberangkatan_kode_booking;
            $update->keberangkatan_nomor_tiket = $request->keberangkatan_nomor_tiket;
            $update->keberangkatan_nomor_seat = $request->keberangkatan_nomor_seat;
            $update->keberangkatan_nomor_flight = $request->keberangkatan_nomor_flight;

            $update->harga_tiket_berangkat = $request->harga_tiket_berangkat;


            $update->kedatangan_nama_pesawat_ka_bus_kapal_lainnya = $request->kedatangan_nama_pesawat_ka_bus_kapal_lainnya;
            $update->kedatangan_kode_booking = $request->kedatangan_kode_booking;
            $update->kedatangan_nomor_tiket = $request->kedatangan_nomor_tiket;
            $update->kedatangan_nomor_seat = $request->kedatangan_nomor_seat;
            $update->kedatangan_nomor_flight = $request->kedatangan_nomor_flight;
            $update->harga_tiket_datang = $request->harga_tiket_datang;

            $update->nama_hotel = $request->nama_hotel;
            $update->nomor_kamar = $request->nomor_kamar;

            $update->tanda_tangan_pa_kpa = $request->tanda_tangan_pa_kpa;
            $update->tanda_tangan_bend = $request->tanda_tangan_bend;
            $update->tanda_tangan_pptk = ($request->pptk ?? false) ? $request->tanda_tangan_pptk : NULL;

            $update->email = $request->email;
            $update->telp_hotel = $request->telp_hotel;
            $update->alamat_hotel = $request->alamat_hotel;
            $update->jumlah_total = $request->total_riil * $request->total_perjalanan_dinas;
            $update->save();
        }

        Alert::success('Data Berhasil', 'Data Berhasil ditambahkan');
        return redirect()->route('kelola_spj');
    }

    public function delete($id)
    {
        $delete = Spj_staff::find($id);
        $delete->delete();

        Alert::error('Data Berhasil', 'Data Berhasil ditambahkan');
        return redirect()->route('kelola_spj');
    }

    public function cek_sppd()
    {
        $no_sppd = $_POST['no_sppd'];
        $id_skpd = $_POST['id_skpd'];

        $isi = DB::table('detail_surat')
            ->JOIN('pegawai', 'pegawai.nama_lengkap', 'detail_surat.nip')
            ->JOIN('surat_tugas', 'surat_tugas.id', 'detail_surat.surat_tugas_id')
            ->JOIN('tipe_user', 'tipe_user.id_tipe', 'pegawai.unit')
            ->WHERE('detail_surat.no_sppd', $no_sppd)
            ->WHERE('pegawai.id_skpd', $id_skpd)
            ->SELECT('detail_surat.*', 'pegawai.*', 'tipe_user.user_tipe', 'surat_tugas.tanggal_berangkat', 'surat_tugas.tanggal_kembali', 'surat_tugas.selama', 'surat_tugas.uraian', 'surat_tugas.tempat_tujuan')
            ->first();

        return response()->json($isi);
    }

    public function get_biaya()
    {
        $kategori = $_POST['kategori'];
        $biayahotel = DB::table('biaya_hotel')->where('kategori', $kategori)->get();
        return response()->json($biayahotel);
    }

    public function get_kegiatan()
    {
        $kode = $_POST['kode'];
        $kegiatan = DB::table('program_kerja')->where('kode_kegiatan', $kode)->first();
        return response()->json($kegiatan);
    }

    public function get_representase()
    {
        $jabatan = $_POST['jabatan'];
        $biayarepresentase = DB::table('biaya_representasi')->where('jabatan', $jabatan)->get();
        return response()->json($biayarepresentase);
    }
}
