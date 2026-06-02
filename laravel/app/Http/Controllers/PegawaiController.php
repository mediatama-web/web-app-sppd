<?php

namespace App\Http\Controllers;

use App\Models\User;
use App\Models\pegawai;
use Illuminate\Http\Request;
use RealRashid\SweetAlert\Facades\Alert;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\DB;

class PegawaiController extends Controller
{
    /**
     * Display a listing of the resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function index()
    {
        $id = Auth::user()->id_skpd;
        

        if(Auth::user()->status == 'admin' )
        {
            $index = DB::table('pegawai')->join('tipe_user','tipe_user.id_tipe','pegawai.unit')->join('skpd','skpd.id_skpd','pegawai.id_skpd')->get();
        }else{
            $index = DB::table('pegawai')->join('tipe_user','tipe_user.id_tipe','pegawai.unit')->join('skpd','skpd.id_skpd','pegawai.id_skpd')->where('pegawai.id_skpd',$id)->get();
        }


      

        return view('halaman_admin.pegawai.index', compact('index'));
    }

    /**
     * Show the form for creating a new resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function create()
    {
         //ini berdasarkan siapa yang login
        $id = Auth::user()->id_tipe;
        $data['skpd'] = DB::table('skpd')->get();
        $data['unit'] = DB::table('tipe_user')->where('id_tipe',$id)->get();
        return view('halaman_admin.pegawai.tambah', $data);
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
        $id_skpd = Auth::user()->id_skpd;
        $request->validate([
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

        $store = new pegawai;
        $store->nama_lengkap = $request->nama_lengkap;
        $store->nip = $request->nip;
        $store->id_skpd = $id_skpd;
        $store->jabatan = $request->jabatan;
        $store->golongan = $request->golongan;
        $store->pangkat = $request->pangkat;
        $store->unit = $request->unit;
        $store->tingkat_biaya = $request->tingkat_biaya;
        $store->foto = $photo_name;
        $store->save();
        Alert::success('Data Berhasil', 'Data Berhasil ditambahkan');
        return redirect()->route('kelola_pegawai');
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

        
       // $data['edit'] = pegawai::find($id);
       //  $data['skpd'] = DB::table('skpd')->get();

       //  $data['unit'] = DB::table('tipe_user')->get();
       //  $data['tipe_user'] = DB::table('tipe_user')->get();

       //  return view('halaman_admin.pegawai.edit', $data);


       //  $iduser = Auth::user()->id_tipe;
       //  $data['skpd'] = DB::table('skpd')->get();
       //  $data['edit'] = ProgramKerja::find($id);
       //  $data['unit'] = DB::table('tipe_user')->where('id_tipe',$iduser)->get();
       //  $data['tipe_user'] = DB::table('tipe_user')->get();       

       //  return view('halaman_admin.program_kerja.edit', $data);


        $iduser = Auth::user()->id_tipe;
        $data['pegawai'] = DB::table('pegawai')->get();
        $data['edit'] = pegawai::find($id);
        $data['unit'] = DB::table('tipe_user')->where('id_tipe',$iduser)->get();
        return view('halaman_admin.pegawai.edit', $data);
                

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

        $update = pegawai::find($request->id);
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
            $update->nip = $request->nip;
            $update->jabatan = $request->jabatan;
            $update->golongan = $request->golongan;
            $update->pangkat = $request->pangkat;
            $update->unit = $request->unit;
            if($request->password != null){
                $update->password = Hash::make($request->password);
            }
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
        return redirect()->route('kelola_pegawai');
    }

    /**
     * Remove the specified resource from storage.
     *
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function destroy($id)
    {
        $delete = pegawai::find($id);
        $delete->delete();

        Alert::success('Data Berhasil', 'Data Berhasil dihapus');
        return redirect()->route('kelola_pegawai');
    }
}
