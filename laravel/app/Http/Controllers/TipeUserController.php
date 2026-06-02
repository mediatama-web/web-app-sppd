<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class TipeUserController extends Controller
{
    public function index(){

        $data['tipe_user'] = DB::table('tipe_user')->get();
        return view('halaman_admin.tipe_user.index', $data);

    }

    public function simpan(Request $r){
        $data['user_tipe'] = $r->type;
        if($r->id == null)
        {
            $simpan = DB::table('tipe_user')->insert($data);
        }else{
            $simpan = DB::table('tipe_user')->where('id_tipe',$r->id)->update($data);
        }

        return back();
    }

    public function hapus($id){
        $hapus = DB::table('tipe_user')->where('id_tipe',$id)->delete();
        if($hapus){
            return back();
        }else{
            return back();
        }
    }

}
