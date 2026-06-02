<?php

namespace App\Http\Controllers;

use App\Models\dokumen;
use RealRashid\SweetAlert\Facades\Alert;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Auth;

class DokumenController extends Controller
{
    /**
     * Display a listing of the resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function index()
    {
        $id = Auth::user()->id_skpd;
        $index = dokumen::where('id_skpd',$id)->get();
        return view('halaman_admin.dokument.index', compact('index'));
    }

    /**
     * Show the form for creating a new resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function create()
    {
        $data['skpd'] = DB::table('skpd')->get();
        return view('halaman_admin.dokument.tambah', $data);
    }

    public function ajax()
    {
        if ($_POST['document'] == 'I.a') {
            $pangkat = "Juru Muda";
        } elseif ($_POST['document'] == 'I.b') {
            $pangkat = 'Juru Muda Tk.I';
        } elseif ($_POST['document'] == 'I.c') {
            $pangkat = 'juru';
        } elseif ($_POST['document'] == 'I.d') {
            $pangkat = 'Juru Tk.I';
        } elseif ($_POST['document'] == 'II.a') {
            $pangkat = 'Pengatur Muda';
        } elseif ($_POST['document'] == 'II.b') {
            $pangkat = 'Pengatur Muda Tk.I';
        } elseif ($_POST['document'] == 'II.c') {
            $pangkat = 'Pengatur';
        } elseif ($_POST['document'] == 'II.d') {
            $pangkat = 'Pengatur Tk.I';
        } elseif ($_POST['document'] == 'III.a') {
            $pangkat = 'Penata Muda';
        } elseif ($_POST['document'] == 'III.b') {
            $pangkat = 'Penata Muda Tk.I';
        } elseif ($_POST['document'] == 'III.c') {
            $pangkat = 'Penata';
        } elseif ($_POST['document'] == 'III.d') {
            $pangkat = 'Penata Tk.I';
        } elseif ($_POST['document'] == 'IV.a') {
            $pangkat = 'Pembina';
        } elseif ($_POST['document'] == 'IV.b') {
            $pangkat = 'Pembina Tk.I';
        } elseif ($_POST['document'] == 'IV.c') {
            $pangkat = 'Pembina Utama Muda';
        } elseif ($_POST['document'] == 'IV.d') {
            $pangkat = 'Pembina Utama Madya';
        } elseif ($_POST['document'] == 'IV.e') {
            $pangkat = 'Pembina Utama';
        }

        // echo json_encode($pangkat);

        return response()->json([
            'pangkat' => $pangkat,
        ]);
    }
    public function store(Request $request)
    {
        $id_skpd = Auth::user()->id_skpd;
        $store = new dokumen;
        // $store->id_skpd = $request->skpd;
        $store->nama_lengkap = $request->nama_lengkap;
        $store->nip = $request->nip;
        $store->jabatan = $request->jabatan;
        $store->golongan = $request->golongan;
        $store->pangkat = $request->pangkat;
        $store->status_jabatan = $request->status_jabatan;
        $store->id_skpd = $id_skpd;
        $store->save();

        Alert::success('Data Berhasil', 'Data Berhasil ditambahkan');
        return redirect()->route('kelola_dokument');
    }

    /**
     * Display the specified resource.
     *
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function show($id)
    {
        //
    }

    /**
     * Show the form for editing the specified resource.
     *
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function edit($id)
    {
        $data['edit'] = dokumen::find($id);
        $data['skpd'] = DB::table('skpd')->get();
        return view('halaman_admin.dokument.edit', $data);
    }

    /**
     * Update the specified resource in storage.
     *
     * @param  \Illuminate\Http\Request  $request
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function update(Request $request, $id)
    {
        $update = dokumen::find($request->id);
        $update->nama_lengkap = $request->nama_lengkap;
        // $update->id_skpd = $request->skpd;
        $update->nip = $request->nip;
        $update->jabatan = $request->jabatan;
        $update->golongan = $request->golongan;
        $update->status_jabatan = $request->status_jabatan;
        $update->save();

        Alert::success('Data Berhasil', 'Data Berhasil diedit');
        return redirect()->route('kelola_dokument');
    }

    /**
     * Remove the specified resource from storage.
     *
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function destroy($id)
    {
        $delete = dokumen::find($id);
        $delete->delete();

        Alert::success('Data Berhasil', 'Data Berhasil dihapus');
        return redirect()->route('kelola_dokument');
    }
}
