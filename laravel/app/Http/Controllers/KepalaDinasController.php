<?php

namespace App\Http\Controllers;

use App\Models\KepalaDinas;
use Illuminate\Http\Request;
use RealRashid\SweetAlert\Facades\Alert;
use Illuminate\Support\Facades\DB;

class KepalaDinasController extends Controller
{
    /**
     * Display a listing of the resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function index()
    {
        $index = KepalaDinas::join('skpd','skpd.id_skpd','kepala_dinas.id_skpd')->get();
        return view('halaman_admin.kepala_dinas.index', compact('index'));
    }

    /**
     * Show the form for creating a new resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function create()
    {
        $data['skpd'] = DB::table('skpd')->get();
        return view('halaman_admin.kepala_dinas.tambah',$data);
    }

    public function ajax()
    {
        if ($_POST['golongan'] == 'I.a') {
            $pangkat = "Juru Muda";
        } elseif ($_POST['golongan'] == 'I.b') {
            $pangkat = 'Juru Muda Tk.I';
        } elseif ($_POST['golongan'] == 'I.c') {
            $pangkat = 'juru';
        } elseif ($_POST['golongan'] == 'I.d') {
            $pangkat = 'Juru Tk.I';
        } elseif ($_POST['golongan'] == 'II.a') {
            $pangkat = 'Pengatur Muda';
        } elseif ($_POST['golongan'] == 'II.b') {
            $pangkat = 'Pengatur Muda Tk.I';
        } elseif ($_POST['golongan'] == 'II.c') {
            $pangkat = 'Pengatur';
        } elseif ($_POST['golongan'] == 'II.d') {
            $pangkat = 'Pengatur Tk.I';
        } elseif ($_POST['golongan'] == 'III.a') {
            $pangkat = 'Penata Muda';
        } elseif ($_POST['golongan'] == 'III.b') {
            $pangkat = 'Penata Muda Tk.I';
        } elseif ($_POST['golongan'] == 'III.c') {
            $pangkat = 'Penata';
        } elseif ($_POST['golongan'] == 'III.d') {
            $pangkat = 'Penata Tk.I';
        } elseif ($_POST['golongan'] == 'IV.a') {
            $pangkat = 'Pembina';
        } elseif ($_POST['golongan'] == 'IV.b') {
            $pangkat = 'Pembina Tk.I';
        } elseif ($_POST['golongan'] == 'IV.c') {
            $pangkat = 'Pembina Utama Muda';
        } elseif ($_POST['golongan'] == 'IV.d') {
            $pangkat = 'Pembina Utama Madya';
        } elseif ($_POST['golongan'] == 'IV.e') {
           $pangkat = 'Pembina Utama';
        } elseif ($_POST['golongan'] == '-') {
            $pangkat = '-';
        } else {
            $pangkat = 'Pembina Utama';
        }

        return response()->json([
            'pangkat' => $pangkat
        ]);
    }

    /**
     * Store a newly created resource in storage.
     *
     * @param  \Illuminate\Http\Request  $request
     * @return \Illuminate\Http\Response
     */
    public function store(Request $request)
    {
        $request->validate([
            'id_skpd' => 'required',
            'nama_lengkap' => 'required',
            'nip' => 'required',
            'jabatan' => 'required',
            'golongan' => 'required',
            'pangkat' => 'required',
            'unit' => 'required',
            'foto' => 'required|image|mimes:jpeg,png,jpg,gif,svg',
        ]);
        $photo = $request->file('foto');
        $photo_name = time() . '.' . $photo->extension();
        $photo->move(('gambar'), $photo_name);

        $store = new KepalaDinas;
        $store->id_skpd = $request->id_skpd;
        $store->nama_lengkap = $request->nama_lengkap;
        $store->nip = $request->nip;
        $store->jabatan = $request->jabatan;
        $store->golongan = $request->golongan;
        $store->pangkat = $request->pangkat;
        $store->unit = $request->unit;
        $store->tingkat_biaya = $request->tingkat_biaya;
        $store->foto = $photo_name;
        $store->save();
        Alert::success('Data Berhasil', 'Data Berhasil ditambahkan');
        return redirect()->route('kelola_kepala_dinas');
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
        $data['edit'] = KepalaDinas::join('skpd','skpd.id_skpd','kepala_dinas.id_skpd')->find($id);
        $data['skpd'] = DB::table('skpd')->get();
        return view('halaman_admin.kepala_dinas.edit', $data);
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

        $update = KepalaDinas::find($request->id);
        if ($request->foto != Null) {
            $request->validate([
                'foto' => 'required|image|mimes:jpeg,png,jpg,gif,svg',
            ]);
            // pemindahan foto ke folder gambar public
            $photo = $request->file('foto');
            $photo_name = time() . '.' . $photo->extension();
            $photo->move(('gambar'), $photo_name);
            // pemindahan foto ke folder gambar public

            $update->nama_lengkap = $request->nama_lengkap;
            $update->id_skpd = $request->id_skpd;
            $update->nip = $request->nip;
            $update->jabatan = $request->jabatan;
            $update->golongan = $request->golongan;
            $update->pangkat = $request->pangkat;
            $update->unit = $request->unit;
            $update->tingkat_biaya = $request->tingkat_biaya;
            $update->foto = $photo_name;
            $update->save();
        } else {

            $update->nama_lengkap = $request->nama_lengkap;
            $update->nip = $request->nip;
            $update->id_skpd = $request->skpd;
            $update->jabatan = $request->jabatan;
            $update->golongan = $request->golongan;
            $update->pangkat = $request->pangkat;
            $update->unit = $request->unit;
            $update->tingkat_biaya = $request->tingkat_biaya;
            $update->save();
        }
        Alert::success('Data Berhasil', 'Data Berhasil diupdate');
        return redirect()->route('kelola_kepala_dinas');
    }

    /**
     * Remove the specified resource from storage.
     *
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function destroy($id)
    {
        $delete = KepalaDinas::find($id);
        $delete->delete();

        Alert::success('Data Berhasil', 'Data Berhasil dihapus');
        return redirect()->route('kelola_kepala_dinas');
    }
}
