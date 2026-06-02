<?php

namespace App\Http\Controllers;

use App\Models\Surat_tugas;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use App\Http\Requests\suratRequest;
use RealRashid\SweetAlert\Facades\Alert;
use Illuminate\Support\Facades\Auth;

class SuratTugasController extends Controller
{
    public function index()
    {
        if(Auth::user()->status != 'admin'){
        $index = DB::table('surat_tugas')
            ->join('tanda_tangan_dokumen', 'surat_tugas.tanda_tangan_dokumen_id', '=', 'tanda_tangan_dokumen.id')
            ->select('tanda_tangan_dokumen.nama_lengkap as nm_lengkap','tanda_tangan_dokumen.nip','tanda_tangan_dokumen.pangkat', 'surat_tugas.*')
            ->where('surat_tugas.id_skpd', Auth::user()->id_skpd)
            ->get();
        }else {
            $index = DB::table('surat_tugas')
            ->join('tanda_tangan_dokumen', 'surat_tugas.tanda_tangan_dokumen_id', '=', 'tanda_tangan_dokumen.id')
            ->select('tanda_tangan_dokumen.nama_lengkap as nm_lengkap', 'surat_tugas.*')
            ->get();
        }

        return view('halaman_admin.entry_surat_tugas.index', compact('index'));
    }

    public function cetak()
    {
        if(Auth::user()->status !='admin'){

        $index = DB::table('surat_tugas')
            ->join('tanda_tangan_dokumen', 'surat_tugas.tanda_tangan_dokumen_id', '=', 'tanda_tangan_dokumen.id')
            ->join('skpd','skpd.id_skpd','surat_tugas.id_skpd')
            ->select(
                'tanda_tangan_dokumen.status_jabatan as ttd_jabatan',
                'tanda_tangan_dokumen.jabatan as ttd_jabatankpl',
                'tanda_tangan_dokumen.golongan as golongankpl',
                'tanda_tangan_dokumen.nama_lengkap as nm_lengkap',
                'tanda_tangan_dokumen.nip as ttd_nip',
                'tanda_tangan_dokumen.pangkat as ttd_pangkat',
                'surat_tugas.*',
                'surat_tugas.id as id_surat_tugas',
                'skpd.*')
            ->where('id_user', Auth::user()->id)
            ->get();
        }else{
            
            $index = DB::table('surat_tugas')
            ->join('tanda_tangan_dokumen', 'surat_tugas.tanda_tangan_dokumen_id', '=', 'tanda_tangan_dokumen.id')
            ->join('skpd','skpd.id_skpd','surat_tugas.id_skpd')
            ->select(
                'tanda_tangan_dokumen.status_jabatan as ttd_jabatan',
                'tanda_tangan_dokumen.nama_lengkap as nm_lengkap',
                'tanda_tangan_dokumen.nip as ttd_nip',
                'tanda_tangan_dokumen.pangkat as ttd_pangkat',
                'surat_tugas.*',
                'surat_tugas.id as id_surat_tugas',
                'skpd.*')
            
            ->get();
        }

        return view('halaman_admin.cetak_surat_tugas.index', compact('index'));
    }

    public function detailPegawai($id){
        $detail = DB::table('surat_tugas')
                ->Join('detail_surat', 'detail_surat.surat_tugas_id', 'surat_tugas.id')
                ->Join('pegawai', 'pegawai.nama_lengkap', 'detail_surat.nip')
                ->where('surat_tugas.id', $id)
                ->select('pegawai.*', 'pegawai.nip as nips', 'surat_tugas.no_surat_tugas', 'pegawai.id_skpd as id_skpd_pegawai', 'surat_tugas.id_skpd as id_skpd_surat')->orderBy ('detail_surat.id')
                ->get();

        $perda = [];
        $peraturan = DB::table('dasar_peraturan')->get();
        foreach($peraturan as $per)
        {
            $perda[] = $per->kategori." ".$per->deskripsi;
        }

        $no = 1;
        foreach($detail as $i => $a){
            if ($a->id_skpd_pegawai != $a->id_skpd_surat) continue;
            $arr[] = array(
                "no" => $no++,
                "nama" => $a->nama_lengkap,
                "jabatan" => $a->jabatan,
                "pangkat" => $a->pangkat,
                "golongan" => $a->golongan,
                "nip" => $a->nips,
            );
        }

        $array = [$arr,$perda];

        return response()->json($array);
    }

    public function create()
    {
        // $idtipe = Auth::user()->id_tipe;
        
        // // pecah no surat
        // $nosurat = DB::table('surat_tugas')->where('id_skpd',Auth::user()->id_skpd)->orderBy('id','DESC')->first();

        // $nilai = explode('/',$nosurat->no_surat_tugas);
        // $data['nosurat'] = str_pad((int)$nilai[0] , strlen($nilai[0]), '0', STR_PAD_LEFT);    
        
        // $data['tipenyo'] = DB::table('tipe_user')->where('id_tipe',$idtipe)->first();
        // $data['kodesurat'] = DB::table('skpd')->where('id_skpd',Auth::user()->id_skpd)->first();
        // return view('halaman_admin.entry_surat_tugas.tambah', $data);


        $idtipe = Auth::user()->id_tipe;
        // $data['nosurat'] = DB::table('surat_tugas');
        $data['tipenyo'] = DB::table('tipe_user')->where('id_tipe',$idtipe)->first();
        $data['kodesurat'] = DB::table('skpd')->where('id_skpd',Auth::user()->id_skpd)->first();
        return view('halaman_admin.entry_surat_tugas.tambah', $data);

        
    }

    public function store(suratRequest $request)
    {
        $l = date_diff(date_create($request->tanggal_berangkat), date_create($request->tanggal_kembali));

        $store = new Surat_tugas;

        $store->no_surat_tugas = $request->no_surat_tugas . "" . $request->no_surat_tugas2;
        $store->tanggal = $request->tanggal;
        $store->tanggal_berangkat = $request->tanggal_berangkat;
        $store->tanggal_kembali = $request->tanggal_kembali;
        $store->selama = $l->d +1;
        $store->alat_angkutan = $request->alat_angkutan;
        $store->tempat_berangkat = $request->tempat_berangkat;
        $store->tempat_tujuan = $request->tempat_tujuan;
        $store->dasar_surat = $request->dasar_surat;
        // $store->telaah = $request->telaah;
        $store->uraian = $request->uraian;
        $store->sumber_anggaran = $request->sumber_anggaran;
        $store->mulai_berlaku = $request->mulai_berlaku;
        $store->tanda_tangan_dokumen_id = $request->tanda_tangan_dokumen_id;
        $store->id_user = Auth::user()->id;
        $store->id_skpd = Auth::user()->id_skpd;

        $store->save();
        Alert::success('Data Berhasil', 'Data Berhasil ditambahkan');
        return redirect()->route('kelola_surattugas');
    }

    public function edit($id)
    {
        $edit = DB::table('surat_tugas')
            ->join('tanda_tangan_dokumen', 'surat_tugas.tanda_tangan_dokumen_id', '=', 'tanda_tangan_dokumen.id')
            ->where('surat_tugas.id', $id)
            ->select('tanda_tangan_dokumen.nama_lengkap as nm_lengkap', 'tanda_tangan_dokumen.id as id_dokumen', 'surat_tugas.*')
            ->first();
        $kodesurat = DB::table('skpd')->where('id_skpd',Auth::user()->id_skpd)->first();
        $no_tugas = $edit->no_surat_tugas;
        $edit->surat_tugas = explode("/", $no_tugas)[0];

        return view('halaman_admin.entry_surat_tugas.edit', compact('edit','kodesurat'));
    }

    public function update(Request $request, $id)
    {
        $l = date_diff(date_create($request->tanggal_berangkat), date_create($request->tanggal_kembali));
        $update = Surat_tugas::find($request->id);

        $update->no_surat_tugas = $request->no_surat_tugas . "" . $request->no_surat_tugas2;
        $update->tanggal = $request->tanggal;
        $update->tanggal_berangkat = $request->tanggal_berangkat;
        $update->tanggal_kembali = $request->tanggal_kembali;
        $update->selama = $l->d + 1;
        $update->alat_angkutan = $request->alat_angkutan;
        $update->tempat_berangkat = $request->tempat_berangkat;
        $update->tempat_tujuan = $request->tempat_tujuan;
        $update->dasar_surat = $request->dasar_surat;
        // $update->telaah = $request->telaah;
        $update->uraian = $request->uraian;
        $update->sumber_anggaran = $request->sumber_anggaran;
        $update->mulai_berlaku = $request->mulai_berlaku;
        $update->tanda_tangan_dokumen_id = $request->tanda_tangan_dokumen_id;

        $update->save();
        Alert::success('Data Berhasil', 'Data Berhasil diedit');
        return redirect()->route('kelola_surattugas');
    }

    public function delete($id)
    {
        $del = Surat_tugas::find($id);
        $del2 = DB::table('detail_surat')->where('surat_tugas_id', $id);
        $del->delete();
        $del2->delete();

        Alert::success('Data Berhasil', 'Data Berhasil dihapus');
        return redirect()->route('kelola_surattugas');
    }
}
