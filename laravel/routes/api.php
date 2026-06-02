<?php

use App\Http\Controllers\CetakController;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\SuratTugasController;
/*
|--------------------------------------------------------------------------
| API Routes
|--------------------------------------------------------------------------
|
| Here is where you can register API routes for your application. These
| routes are loaded by the RouteServiceProvider within a group which
| is assigned the "api" middleware group. Enjoy building your API!
|
*/

Route::middleware('auth:api')->get('/user', function (Request $request) {
    return $request->user();
});

Route::get('getuser/{id}',[SuratTugasController::class, "detailPegawai"]);
Route::get('do_cetak_staf/{id}/{id_sppd}/{user_id}', [CetakController::class, 'surat_staf']);
