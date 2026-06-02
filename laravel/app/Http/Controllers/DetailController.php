<?php

namespace App\Http\Controllers;

use App\Models\pegawai;
use App\Models\Surat_tugas;
use App\Models\Detail_surat;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Session;
use RealRashid\SweetAlert\Facades\Alert;
use Illuminate\Support\Facades\Auth;

class DetailController extends Controller
{
    public function create($id)
    {
        if (Auth::user()->status != "admin") {

            $idtipe = Auth::user()->id_tipe;
            $data['tipenyo'] = DB::table('tipe_user')->where('id_tipe', $idtipe)->first();
            $data['surat'] = Surat_tugas::where('id', $id)->first();
            $data['kodesurat'] = DB::table('skpd')->where('id_skpd', Auth::user()->id_skpd)->first();
            $data['pegawai'] = DB::table('pegawai')->JOIN('tipe_user', 'tipe_user.id_tipe', '=', 'pegawai.unit')->where('pegawai.id_skpd', Auth::user()->id_skpd)->get();
        } else {
            $idtipe = Auth::user()->id_tipe;
            $data['tipenyo'] = DB::table('tipe_user')->where('id_tipe', $idtipe)->first();
            $data['surat'] = Surat_tugas::where('id', $id)->first();
            $data['kodesurat'] = DB::table('skpd')->where('id_skpd', Auth::user()->id_skpd)->first();
            $data['pegawai'] = DB::table('pegawai')->JOIN('tipe_user', 'tipe_user.id_tipe', '=', 'pegawai.unit')->get();
        }
        return view('halaman_admin.detail.tambah', $data);
    }

    public function store(Request $request, $id)
    {

        try {
            $request->validate([
                'no_sppd.*' => 'required',
                'nip.*' => 'required',
            ]);
            $store = Surat_tugas::where('id', $id);
            $nip = $request->nip;
            $no_sppd = $request->no_sppd;
            $no_sppd2 = $request->no_sppd2;
            foreach ($nip as $item => $value) {
                $store = new Detail_surat;
                $store->surat_tugas_id = $request->id;
                $store->nip = $nip[$item];
                $store->no_sppd = $no_sppd[$item] . " " . $no_sppd2[$item];
                $store->save();
            }
            Alert::success('Pegawai diinput', 'Data Berhasil Ditambahkan');
            return redirect()->route('kelola_surattugas');
            //code...
        } catch (\Throwable $th) {
            Session::flash("no_sppd", "Data Tidak Ada");
            Session::flash("nip", "Data Tidak Ada");
            return redirect()->back();
        }
    }

    public function detail($id)
    {
        $idtipe = Auth::user()->id_tipe;

        if (Auth::user()->status != "admin") {

            $detail = DB::table('surat_tugas')
                ->Join('detail_surat', 'detail_surat.surat_tugas_id', '=', 'surat_tugas.id')
                ->Join('pegawai', 'pegawai.nama_lengkap', '=', 'detail_surat.nip')
                ->where('surat_tugas.id', '=', $id)
                ->where('pegawai.unit', $idtipe)
                ->select('detail_surat.nip as nips', 'detail_surat.status', 'detail_surat.id as id_surat', 'pegawai.*', 'detail_surat.no_sppd', 'surat_tugas.no_surat_tugas')
                ->get();
        } else {
            $detail = DB::table('surat_tugas')
                ->Join('detail_surat', 'detail_surat.surat_tugas_id', '=', 'surat_tugas.id')
                ->Join('pegawai', 'pegawai.nama_lengkap', '=', 'detail_surat.nip')
                ->where('surat_tugas.id', '=', $id)
                ->select('detail_surat.nip as nips', 'detail_surat.status', 'detail_surat.id as id_surat', 'pegawai.*', 'detail_surat.no_sppd', 'surat_tugas.no_surat_tugas')
                ->get();
        }
        return view('halaman_admin.detail.modal', compact('detail'));
    }

    public function delete($id)
    {
        DB::table("detail_surat")->where("id", $id)->delete();
        return redirect()->back();
    }

    public function edit($id)
    {
        $data['pegawai'] = DB::table('pegawai')->JOIN('tipe_user', 'tipe_user.id_tipe', '=', 'pegawai.unit')->where('pegawai.id_skpd', Auth::user()->id_skpd)->get();
        $data['detail'] = DB::table('detail_surat')->where('id', $id)->first();
        return view('halaman_admin.detail.edit', $data);
    }

    public function update(Request $request, $id)
    {
        $request->validate([
            'no_sppd' => 'required',
            'nip' => 'required',
        ]);

        DB::table('detail_surat')->where('id', $id)->update([
            'no_sppd' => $request->no_sppd,
            'nip' => $request->nip,
            'status' => $request->status,
        ]);
        
        Alert::success('Berhasil', 'Data Berhasil Diubah');
        return redirect()->route('detail_surat', $request->surat_tugas_id);
    }
}
