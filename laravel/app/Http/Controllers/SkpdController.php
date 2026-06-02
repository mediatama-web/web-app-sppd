<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Validator;

class SkpdController extends Controller
{
    public function index(){
        $data['skpd'] = DB::table('skpd')->get();
        return view('halaman_admin.skpd.index',$data);
    }

    public function simpan(Request $r){
        $validator = Validator::make($r->all(), [
            'nama_skpd' => 'required',
            'alamat_skpd' => 'required',
            'email_skpd' => 'required',
            'web_skpd' => 'required',
            'bendahara' => 'required',
            'nip_bend' => 'required',
            'no_surat' => 'required',
        ]);

        if ($validator->fails()) {
            return back()
                        ->withErrors($validator)
                        ->withInput();
        }

        $data['nama_skpd'] = $r->nama_skpd;
        $data['alamat_skpd'] = $r->alamat_skpd;
        $data['email_skpd'] = $r->email_skpd;
        $data['web_skpd'] = $r->web_skpd;
        $data['bendahara'] = $r->bendahara;
        $data['nip_bend'] = $r->nip_bend;
        $data['no_surat'] = $r->no_surat;
        if($r->id == null){
            $simpan = DB::table('skpd')->insert($data);
        }else{
            $simpan = DB::table('skpd')->where('id_skpd',$r->id)->update($data);
        }

        if($simpan){
            return back();
        }else{
            return back();
        }
    }

    public function hapus($id){
        $hapus = DB::table('skpd')->where('id_skpd',$id)->delete();
        return back();
    }
}
