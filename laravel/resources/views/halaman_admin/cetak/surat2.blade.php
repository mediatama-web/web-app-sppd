<!DOCTYPE html>
<html>

<head>
    <title>Surat Tugas Kepala Badan</title>
    <style type="text/css">
        table {
            border-style: double;
            border-width: 3px;
            border-color: white;
    }        table tr .text2 {           
             text-align: right;           
             font-size: 15px;        
    }        table tr td 

    {            font-size: 15px;	    
                font-family: Arial;        }    

    </style>
</head>

<body onload="print()">
    <center>
        <table width="80%">
            <tr>
                <td><img src="{{ asset('gambar/logo.png') }}" width="90" height="80"></td>
                <td width="5000"  align="center" >
                    <font style="font-family: Tahoma; font-size:14;">PEMERINTAH PROVINSI SULAWESI BARAT </font>
                    <br>
                    <font style="font-family: Tahoma; font-size: 20px;"><b>SEKRETARIAT DAERAH</b></font>
                    <br>
                    <font style="font-family: Tahoma; font-size: 11px;">Jl. H. Abd. Malik Pattana Endeng – Rangas –
                        Mamuju 91512 </font><br>
                    <font style="font-family: Tahoma; font-size: 11px;">e-mail : tupgubsulbar@gmail.com, website :
                        sulbarprov.go.id
                    </font>
                </td>
            </tr>
            <tr>
                <td colspan="2">
                    <hr style="border: 2px solid black;">
                    <hr style="border: 0.3px solid rgb(104, 104, 104); margin-top: -5px;">
                </td>
            </tr>
        </table>
        <table width="80%">
            <tr>
                <td style="font-family: Arial; font-size:11; text-align: center;">SURAT TUGAS</td>
            </tr>
            <tr>
                <td style="font-family: Arial; font-size:11;" width="240">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Nomor 
                    </td>
            </tr>
        </table>
       <br>
         <table width="80%">

            @foreach ($dasar as $key => $d)
                <tr class="text2" align="justify">
                    <?php if ($key == 0) { ?>
                    <td style="font-family: Arial; font-size:9; vertical-align: top;" rowspan="4" width="80">Dasar
                        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; :</td>
                    <?php } ?>                   
                    <td style="vertical-align: top;"> {{ $loop->iteration }}.</td><td> {{ $d->kategori }} {{ $d->deskripsi }}</td>
                    {{-- <td width="5">: {{ $t }}</td> --}}
                </tr>

            @endforeach

                 <tr class="text2" align="justify" >
                     <td width="5" style="vertical-align: top;">4.</td>
                     <td  >{{ $surat->dasar_surat }}</td>
                     <td style="font-family: Arial; font-size:9; vertical-align: top;" rowspan="4" > </td> 
                    
                </tr>
            
            
        </table>
       
        <table width="80%">
            <tr>
                <td>
                    <center>
                        <font style="font-family: Arial; font-size:11;"><br>Memberi Tugas :<br></font>
                    </center>
                </td>
            </tr>
        </table>

        <table width="80%">
            <tr class="text2">
                <td style="font-family: Arial; font-size:11;" width="80">Kepada &nbsp;&nbsp; :</td>
                <td style="font-family: Arial; font-size:11;" width="140">&nbsp; Nama</td>
                <td style="font-family: Arial; font-size:11;">:</td>
                <td style="font-family: Arial; font-size:11;">{{ $surat->nm_lengkap }}</td>
            </tr>

            <tr>
                <td></td>
                <td style="font-family: Arial; font-size:11;"> &nbsp; NIP</td>
                <td style="font-family: Arial; font-size:11;">:</td>
                <td style="font-family: Arial; font-size:11;">{{ $surat->k_nip }}</td>
            </tr>

            <tr>
                <td></td>
                <td style="font-family: Arial; font-size:11;"> &nbsp; Pangkat/Golongan</td>
                <td style="font-family: Arial; font-size:11;">:</td>
                <td style="font-family: Arial; font-size:11;">{{ $surat->k_pangkat }}&nbsp;/&nbsp;{{ $surat->k_golongan }}</td>
            </tr>
            

            <tr>
                <td></td>
                <td style="font-family: Arial; font-size:11;"> &nbsp; Jabatan </td>
                <td style="font-family: Arial; font-size:11;">:</td>
                <td style="font-family: Arial; font-size:11;">{{ $surat->k_jabatan }}</td>
            </tr>
            <tr>		             
            </tr>
        </table>

        <table width="80%">
            <tr align="justify">                <td style="font-family: Arial; vertical-align: top; font-size:12;" width="85">Untuk &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; :<br><br><br><br></td>                                <td width="5" style="vertical-align: top;">1.</td>                <td width="564" style="font-family: Arial; vertical-align: top; font-size:11;">{{ $surat->uraian }}</td>                <br>            </tr>
            <tr align="justify">
                <td></td>
                <td width="5" style="vertical-align: top;">2.</td>
                <td width="564" style="font-family: Arial; font-size:11;"> Melaksanakan tugas dengan seksama dan penuh rasa tanggungjawab dan melaporkan hasil perjalanan dinas kepada
                    Sekretaris Daerah Provinsi Sulawesi
                    Barat paling lambat 7 (tujuh) hari setelah kembali dari perjalanan dinas.</td>
            </tr>
            <tr align="justify">
                <td></td>
                <td width="5" style="vertical-align: top;">3.</td>
                <td width="564" style="font-family: Arial; font-size:11;"> {{ $surat->sumber_anggaran }}</td>
                <td></td>
            </tr>
            <tr align="justify">
                <td></td>
                <td width="5" style="vertical-align: top;">4.</td>
                <td width="564" style="font-family: Arial; font-size:11;"> Surat Tugas ini mulai berlaku pada tanggal {{ \Carbon\Carbon::create($surat->tanggal_berangkat)->isoFormat('D MMMM ') }} s/d {{ \Carbon\Carbon::create($surat->tanggal_kembali)->isoFormat('D MMMM Y') }}
                    </td>
            </tr>

        </table>
        <br>
        </table>

        <br><br>
        <table width="80%">
            <tr align="left">
                <td width="350" style="font-family: Arial; font-size:11;"><br><br></td>
                <td style="font-family: Arial; font-size:11;">Ditetapkan di Mamuju<br> pada tanggal, &nbsp&nbsp&nbsp&nbsp {{ \Carbon\Carbon::create($surat->tanggal)->isoFormat(' MMMM Y') }}<hr align="left" style="width: 150px; border: 0px solid black;"><?= ucfirst($surat->status_jabatan) ?>,<br><br><br><br><u><?= ucfirst($surat->nama_lengkap) ?></u><br>Pangkat : <?= $surat->pangkat ?><br>NIP : <?= $surat->nip ?></td>
            </tr>
        </table>
    </center>
</body>

</html>
