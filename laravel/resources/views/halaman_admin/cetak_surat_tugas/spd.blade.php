@extends('tampilan.admin')



@section('title', 'Cetak Surat Tugas')



@section('admin')

    <div class="content-wrapper">
        <div class="content-header">
            <div class="container-fluid">
                <div class="row mb-2">
                    <div class="col-sm-6">
                        <h1><i class="fas fa-users"></i> Cetak Surat Perjalanan Dinas</h1>
                    </div>

                    <div class="col-sm-6">
                        <ol class="breadcrumb float-sm-right">
                            <li class="breadcrumb-item"><a href="{{ url('home') }}">Home</a></li>
                            <li class="breadcrumb-item active">Surat Perjalanan Dinas</li>
                        </ol>
                    </div>
                </div>
            </div>
        </div>

        <section class="content">
            <!-- Default box -->
            <div class="card card-primary card-outline">
                <div class="card-header">
                    <div class="card-title">Cetak Surat Perjalanan Dinas</div>
                </div>
                <div class="card-body">
                    <div class="table-responsive">
                        <table class="table table-bordered" id="example1">
                            <thead>
                                <tr style="background-color:orange;" class="text-center">
                                    <th style="width: 200px;">#</th>
                                    <th>No Surat Tugas</th>
                                    <th>Tanggal Berangkat</th>
                                    <th>Tanggal Kembali</th>
                                    <th>Selama</th>
                                    <th>Tempat Tujuan</th>
                                    <th>Uraian</th>
                                </tr>
                            </thead>
                            <tbody>
                                @foreach ($index as $i)
                                    <tr>
                                        <td>
                                            <button type="button" onclick="generate('{{ json_encode($i) }}')"
                                                class="btn btn-sm btn-success mb-2 btn-block" target="blank"><i
                                                    class="fas fa-print"></i>
                                                Surat Tugas</button>
                                            <!-- <button type="button" onclick="generate('{{ json_encode($i) }}')"
                                                class="btn btn-sm btn-success mb-2 btn-block" target="blank"><i
                                                    class="fas fa-print"></i>
                                                Surat Perjalanan</button> -->
                                        </td>
                                        <td>{{ $i->no_surat_tugas }}</td>
                                        <td>{{ $i->tanggal_berangkat }}</td>
                                        <td>{{ $i->tanggal_kembali }}</td>
                                        <td>{{ $i->selama }} Hari</td>
                                        <td>{{ $i->tempat_tujuan }}</td>
                                        <td>{{ $i->uraian }}</td>
                                    </tr>

                                @endforeach

                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </section>
        <!-- /.content -->
    </div>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/docxtemplater/3.33.0/docxtemplater.js"></script>
    <script src="https://unpkg.com/pizzip@3.1.4/dist/pizzip.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/FileSaver.js/1.3.8/FileSaver.js"></script>
    <script src="https://unpkg.com/pizzip@3.1.4/dist/pizzip-utils.js"></script>
    <script>
        function lala() {
            $('#exampleModal').modal('show')
        }

        function loadFile(url, callback) {
            PizZipUtils.getBinaryContent(url, callback);
        }

        window.generate = function generate(datas) {

            var date = new Date();
            var tahun = date.getFullYear();
            var bulan = date.getMonth();
            var tanggal = date.getDate();

            switch(bulan) {
                case 0: bulan = "Januari"; break;
                case 1: bulan = "Februari"; break;
                case 2: bulan = "Maret"; break;
                case 3: bulan = "April"; break;
                case 4: bulan = "Mei"; break;
                case 5: bulan = "Juni"; break;
                case 6: bulan = "Juli"; break;
                case 7: bulan = "Agustus"; break;
                case 8: bulan = "September"; break;
                case 9: bulan = "Oktober"; break;
                case 10: bulan = "November"; break;
                case 11: bulan = "Desember"; break;
             }

            // var data = JSON.parse(datas);

            // if(data.ttd_jabatan == 'Gubernur')
            // {
            //     var template = "{{asset('template/KOPGubernur1.docx')}}"
            // }else{
            //     var template = "{{asset('template/SuratTugasPegawai.docx')}}"
            // }if else (data.ttd_jabatan == 'Asisten III'){
            //     var template = "{{asset('template/KOPGubernur11.docx')}}"
            // }

            // var datas = '{"ttd_jabatan":"Gubernur"}'; // contoh data yang digunakan            
            // var template;

            var data = JSON.parse(datas);
            if (data.ttd_jabatan == 'Gubernur') {
            var template = "{{asset('template/KOPGubernur.docx')}}"
            } else if (data.ttd_jabatan == 'Pj. Gubernur') {
            var template = "{{asset('template/KOPGubernur.docx')}}"
            } else if (data.ttd_jabatan == 'Asisten III') {
            var template = "{{asset('template/KOPGubernur11.docx')}}"
            } else if (data.ttd_jabatan == 'Asisten II') {
            var template = "{{asset('template/KOPGubernur11.docx')}}"
            } else if (data.ttd_jabatan == 'Asisten I') {
            var template = "{{asset('template/KOPGubernur11.docx')}}"
            } else if (data.ttd_jabatan == 'Sekretaris Daerah') {
            var template = "{{asset('template/KOPGubernur11.docx')}}"
            } else if (data.ttd_jabatan == 'Kuasa Pengguna Anggaran', data.id_skpd == '8') {
            var template = "{{asset('template/SuratTugasPegawai.docx')}}"
            } else if (data.ttd_jabatan == 'Kuasa Pengguna Anggaran') {
            var template = "{{asset('template/KOPbiro.docx')}}"
            } else if (data.ttd_jabatan == 'Ketua DPRD') {
            var template = "{{asset('template/KOPDPRD.docx')}}"
            } else if (data.ttd_jabatan == 'Wakil Ketua I DPRD') {
            var template = "{{asset('template/KOPDPRD.docx')}}"
            } else if (data.ttd_jabatan == 'Wakil Ketua II DPRD') {
            var template = "{{asset('template/KOPDPRD.docx')}}"
            } else if (data.ttd_jabatan == 'Wakil Ketua III DPRD') {
            var template = "{{asset('template/KOPDPRD.docx')}}"

            } else {
            var template = "{{asset('template/SuratTugasPegawai.docx')}}";
            }

            // console.log(template);

            $.ajax({
                url: "{{ url('api/getuser') }}/"+data.id_surat_tugas,
                type: "GET",
                dataType: "JSON",
                success: function(datax){
                   console.log(datax[0]);
                    loadFile(
                        template,
                        function (error, content) {
                            if (error) {
                                throw error;
                            }
                            var zip = new PizZip(content);
                            var doc = new window.docxtemplater(zip, {
                                paragraphLoop: true,
                                linebreaks: true,
                            });
                          

                            var tglmulai = data.mulai_berlaku.split("-");
                            var tglkembali = data.tanggal_kembali.split("-");
                            var tglberangkat = data.tanggal_berangkat.split("-");
                            var tgl = data.tanggal.split("-");

                            var bulan1 = ['Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni', 'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'];

                            function formatDate(dateArray) {
                            var tanggal = dateArray[2];
                            var bulanIndex = parseInt(dateArray[1]) - 1;
                            var bulanNama = bulan1[bulanIndex];
                            var tahun = dateArray[0];

                            return tanggal + ' ' + bulanNama + ' ' + tahun;
                            }

                            var tglmulaiFormat = formatDate(tglmulai);
                            var tglkembaliFormat = formatDate(tglkembali);
                            var tglberangkatFormat = formatDate(tglberangkat);
                            var tglFormat = formatDate(tgl);

                            // Daftar bulan dalam bahasa Indonesia
                                const namaBulan = [
                                  "Januari",
                                  "Februari",
                                  "Maret",
                                  "April",
                                  "Mei",
                                  "Juni",
                                  "Juli",
                                  "Agustus",
                                  "September",
                                  "Oktober",
                                  "November",
                                  "Desember",
                                ];

                                // Fungsi untuk mengubah format tanggal
                                function ubahFormatTanggal(tanggal) {
                                  if (typeof tanggal === "string") {
                                    tanggal = new Date(tanggal);
                                  }

                                  const day = tanggal.getDate();
                                  const month = namaBulan[tanggal.getMonth()];
                                  const year = tanggal.getFullYear();

                                  return `${day} ${month} ${year}`;
                                }
                                                                        
                                               
                            doc.render({
                                karyawan            : datax[0],
                                nama                : data.nama_lengkap,
                                nama_skpd           : data.nama_skpd,
                                email               : data.email_skpd,
                                web                 : data.web_skpd,
                                nosuratskpd         : data.no_surat,
                                nosurat             : data.no_surat_tugas,
                                dasar_surat         : data.dasar_surat,
                                tanggal_berangkat   : formatTanggalbrgkt(tglberangkatFormat),
                                tanggal_kembali     : formatTanggalkmb(tglkembaliFormat),
                                tglberlaku          : tglmulai[2]+" "+tglmulai[1]+" "+tglmulai[0],
                                tujuan              : data.tempat_tujuan,
                                berangkat           : data.tempat_berangkat,
                                maksut              : data.uraian,
                                tanggal             : tgl[2]+"-"+tgl[1]+"-"+tgl[0],
                                tipeperjalanan      : data.tipe_perjalanan,
                                sumberanggaran      : data.sumber_anggaran,
                                pangkat             : data.pangkat,
                                golongan            : data.golongan,
                                nip                 : data.nip,
                                jabatan             : data.jabatan,
                                // telaah              : data.telaah,
                                nama_skpd1          : data.nama_skpd.toUpperCase(),

                                tanggal_terbit: ubahFormatTanggal(data.tanggal),

                                // tanggal_terbit      : tanggal+" "+bulan+" "+tahun,
                                tanggal_ttd         : bulan+" "+tahun,
                                tempat              : data.tempat_berangkat,
                                ttd                 : data.nm_lengkap,
                                ttd_pangkat         : data.ttd_pangkat,
                                ttd_nip             : data.ttd_nip,
                                sumber_anggaran     : data.sumber_anggaran,
                                namakpl             : data.ttd_jabatankpl,
                                tahun               : '{{date("Y")}}',

                                nomor_naskah        : '${nomor_naskah}',
                                ttd_pengirim        : '${ttd_pengirim}',
                                tanggal_naskah      : '${tanggal_naskah}',
                                jabatan_pengirim    : '${jabatan_pengirim}',
                                nama_pengirim       : '${nama_pengirim}',

                                golongankpl         : data.golongankpl,                              
                                   
                                peraturan1          : datax[1][0],
                                peraturan2          : datax[1][1],
                                peraturan3          : datax[1][2],
                                peraturan4          : datax[1][3],

                                
                               
                            });


                            // Fungsi untuk memformat tanggal menjadi "17 Mei"
                            function formatTanggalbrgkt(tanggal) {
                                var date = new Date(tanggal);
                                var day = date.getDate();
                                var month = date.toLocaleString('id-ID', { month: 'long' });

                                return day + ' ' + month;

                                    }


                            function formatTanggalkmb(tanggal) {
                                var date = new Date(tanggal);
                                var day = date.getDate();
                                var month = date.toLocaleString('id-ID', { month: 'long' });
                                var year = date.getFullYear();

                                return day + ' ' + month + ' ' + year;
}
                            
                            var blob = doc.getZip().generate({
                                type: "blob",
                                mimeType:
                                    "application/vnd.openxmlformats-officedocument.wordprocessingml.document",
                                compression: "DEFLATE",
                            });


                            saveAs(blob, "Surat Tugas.docx");
                        }
                        
                    );
                }
            })
        };
        
    </script>



@endsection

