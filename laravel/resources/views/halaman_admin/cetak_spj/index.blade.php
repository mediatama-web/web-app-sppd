@extends('tampilan.admin')



@section('title', 'SPJ')



@section('admin')
    <div class="content-wrapper">
        <div class="content-header">
            <div class="container-fluid">
                <div class="row mb-2">
                    <div class="col-sm-6">
                        <h1><i class="fas fa-users"></i> SPJ</h1>
                    </div>
                    <div class="col-sm-6">
                        <ol class="breadcrumb float-sm-right">
                            <li class="breadcrumb-item"><a href="{{ url('home') }}">Home</a></li>
                            <li class="breadcrumb-item active">SPJ</li>
                        </ol>
                    </div>
                </div>
            </div>
        </div>

        <section class="content">
            <!-- Default box -->
            <div class="card card-primary card-outline">

                <div class="card-header">

                    <form class="form-inline">

                        <div class="form-group mx-sm-3 mb-2">

                            <label for="jenisPerjalanan" class="sr-only">Jenis Perjalanan</label>

                            <select class="form-control" id="jenisPerjalanan" name="jenis_perjalanan">

                                <?php 

                                if(isset($_GET['jenis_perjalanan'])){

                                    if($_GET['jenis_perjalanan'] == 'Dinas Dalam Daerah'){

                                ?>

                                <option value="">Pilih Jenis Perjalanan</option>

                                <option selected value="Dinas Dalam Daerah">Dinas Dalam Daerah</option>

                                <option value="Dinas Luar Daerah">Dinas Luar Daerah</option>

                                <option value="Dinas Luar Negeri">Dinas Luar Negeri</option>



                                <?php }else if($_GET['jenis_perjalanan'] == 'Dinas Luar Daerah'){ ?>

                                <option value="">Pilih Jenis Perjalanan</option>

                                <option value="Dinas Dalam Daerah">Dinas Dalam Daerah</option>

                                <option selected value="Dinas Luar Daerah">Dinas Luar Daerah</option>

                                <option value="Dinas Luar Negeri">Dinas Luar Negeri</option>


                                <?php }else if($_GET['jenis_perjalanan'] == 'Dinas Luar Negeri'){ ?>

                                <option value="">Pilih Jenis Perjalanan</option>

                                <option value="Dinas Dalam Daerah">Dinas Dalam Daerah</option>

                                <option value="Dinas Luar Daerah">Dinas Luar Daerah</option>

                                <option selected value="Dinas Luar Negeri">Dinas Luar Negeri</option>



                                <?php }else{ ?>

                                <option selected value="">Pilih Jenis Perjalanan</option>

                                <option value="Dinas Dalam Daerah">Dinas Dalam Daerah</option>

                                <option value="Dinas Luar Daerah">Dinas Luar Daerah</option>

                                <option value="Dinas Luar Negeri">Dinas Luar Negeri</option>



                                <?php }}else{ ?>

                                <option selected value="">Pilih Jenis Perjalanan</option>

                                <option value="Dinas Dalam Daerah">Dinas Dalam Daerah</option>

                                <option value="Dinas Luar Daerah">Dinas Luar Daerah</option>

                                <option value="Dinas Luar Negeri">Dinas Luar Negeri</option>

                                <?php } ?>

                            </select>

                        </div>

                        <div class="form-group mx-sm-3 mb-2">

                            <button type="submit" class="btn btn-primary mb-2">Cari</button>

                        </div>

                        <div class="form-group mx-sm-3 mb-2">

                            <a href="{{ route('export_spj', @$_GET['jenis_perjalanan']) }}" class="btn btn-success"><i
                                    class="fas fa-download"></i> Export Excel</a>

                        </div>

                    </form>

                </div>

                <div class="card-body">

                    <?php
                    
                    if (isset($_GET['jenis_perjalanan'])) {
                        $jenis = $_GET['jenis_perjalanan'];
                    
                        if ($_GET['jenis_perjalanan'] == '') {
                            echo '<b>Keseluruhan</b>';
                        } else {
                            echo '<b>' . $jenis . '</b>';
                        }
                    } else {
                        echo '<b>Keseluruhan</b>';
                    }
                    
                    ?>

                    <br><br>

                    <div class="table-responsive">

                        <table class="table table-bordered" id="example1">
                            <thead>
                                <tr style="background-color:red;" class="text-center">
                                    <th style="color: white;">Action</th>

                                    <th style="color: white;">No SPPD</th>
                                    <th style="color: white;">Nama Lengkap</th>
                                    <th style="color: white;">NIP</th>
                                    <th style="color: white;">Tanggal Berangkat</th>
                                    <th style="color: white;">Tanggal Kembali</th>
                                    <th style="color: white;">Selama</th>

                                </tr>
                            </thead>
                            <tbody>
                                @foreach ($index as $i)
                                    <tr>
                                        <td style="width: 100px;">
                                            <button class="btn btn-sm btn-success mb-2"
                                                onclick="generateSpj('{{ $i->id }}')">
                                                <i class="fas fa-print"></i> Cetak
                                            </button>
                                            {{-- <a href="{{ route('spj_cetak2', $i->id) }}" class="btn btn-sm btn-success mb-2"
                                                target="_blank"><i class="fas fa-print"></i>Cetak</a> --}}

                                            <button type="button" class="btn btn-info" id="btnDetailSpj"
                                                data-id="{{ $i->id }}"
                                                onclick="modalSpjStaff({{ $i->id }})"><i class="fa fa-eye"></i>
                                                Detail</button>
                                            <form action="{{ route('spj_delete', $i->id) }}" method="POST">
                                                @csrf
                                                @method('delete')
                                                <button class="btn btn-danger"><i class="fa fa-trash"></i> Delete</button>
                                            </form>
                                        </td>

                                        <td>{{ $i->no_sppd }}</td>
                                        <td>{{ $i->nama_lengkap }}</td>
                                        <td>{{ $i->nip }}</td>
                                        <td>{{ $i->tanggal_berangkat }}</td>
                                        <td>{{ $i->tanggal_kembali }}</td>
                                        <td>{{ $i->selama }} Hari</td>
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
    <script src="http://localhost:8000/vendor/docx-merger/dist/docx-merger.min.js"></script>

    <script>
        function loadFile(url, callback) {
            PizZipUtils.getBinaryContent(url, callback);
        }

        function generateSpj(id) {
            url = "{{ route('spj_cetak2') }}/" + id;
            template = "{{ asset('template/KwitansiStaff.docx') }}";
            templatePPTK = "{{ asset('template/KwitansiStaffPPTK.docx') }}";

            $.ajax({
                url,
                type: "GET",
                dataType: "JSON",
                success: function(datax) {
                    const {
                        cetak,
                        kepala,
                        tipe
                    } = datax

                    console.log({cetak,
                        kepala,
                        tipe})

                    x = (cetak.tanda_tangan_pptk) ? templatePPTK : template;
                    
                    loadFile(
                        x,
                        async function(error, content) {
                            doc = new window.docxtemplater(new PizZip(content), {
                                paragraphLoop: true,
                                linebreaks: true,
                            });

                            // sub kegiatan
                            var kode_kegiatan = cetak.kode_kegiatan;



                            doc.render({
                                nama_skpd: cetak.nama_skpd.toUpperCase(),
                                email_skpd: cetak.email_skpd,
                                web_skpd: cetak.web_skpd,
                                sub_kegiatan1: kode_kegiatan.substr(23, kode_kegiatan.indexOf('/') ),
                                nama_kegiatan: cetak.nama_kegiatan,
                                bendahara: cetak.bendahara,
                                terbilang: terbilang(cetak.jumlah_total) + ' Rupiah',
                                keperluan: cetak.keperluan,
                                nama_lengkap: cetak.nama_lengkap,
                                no_sppd: cetak.no_sppd,
                                daerah_tujuan: cetak.daerah_tujuan,
                                tanggal_berangkat: Intl.DateTimeFormat('id-ID', {
                                    day: 'numeric',
                                    month: 'long',
                                    year: 'numeric'
                                }).format(new Date(cetak.tanggal_berangkat)),
                                tanggal_kembali: Intl.DateTimeFormat('id-ID', {
                                    day: 'numeric',
                                    month: 'long',
                                    year: 'numeric'
                                }).format(new Date(cetak.tanggal_kembali)),
                                sub_kegiatan: cetak.kode_kegiatan.split('/')[0].split('.').slice(-6).join('.'),
                                jumlah_total: parseFloat(cetak.jumlah_total).toLocaleString("id-ID") + ',00',
                                nama_lengkap_kepala: kepala.nama_lengkap,
                                nip_kepala: kepala.nip,
                                nip_bend: cetak.nip_bend,
                                nip: cetak.nip,
                                uang_harian: parseFloat(cetak.uang_harian).toLocaleString("id-ID") + ',00',
                                biaya_transportasi_darat: parseFloat(cetak.biaya_transportasi_darat).toLocaleString("id-ID") + ',00',
                                biaya_tiket_pesawat: parseFloat(cetak.biaya_tiket_pesawat).toLocaleString("id-ID") + ',00',
                                biaya_bahan_bakar: parseFloat(cetak.biaya_bahan_bakar).toLocaleString("id-ID") + ',00',
                                biaya_penginapan: parseFloat(cetak.biaya_penginapan).toLocaleString("id-ID") + ',00',
                                biaya_representase: parseFloat(cetak.biaya_representase).toLocaleString("id-ID") + ',00',
                                tinggal_to_bandara_terminal: parseFloat(cetak.tinggal_to_bandara_terminal).toLocaleString("id-ID") + ',00',
                                bandara_terminal_to_tujuan: parseFloat(cetak.bandara_terminal_to_tujuan).toLocaleString("id-ID") + ',00',
                                tujuan_bandara_terminal: parseFloat(cetak.tujuan_bandara_terminal).toLocaleString("id-ID") + ',00',
                                bandara_terminal_tinggal: parseFloat(cetak.bandara_terminal_tinggal).toLocaleString("id-ID") + ',00',
                                daftar_pernyataan: parseFloat(cetak.daftar_pernyataan).toLocaleString("id-ID") + ',00',
                                jumlah_total: parseFloat(cetak.jumlah_total).toLocaleString("id-ID") + ',00',
                                tanggal: Intl.DateTimeFormat('id-ID', {
                                    day: 'numeric',
                                    month: 'long',
                                    year: 'numeric'
                                }).format(new Date()),
                                jabatan: cetak.jabatan,
                                biaya_hotel: parseFloat(cetak.biaya_hotel).toLocaleString("id-ID") + ',00',
                                total_riil: parseFloat(cetak.total_riil).toLocaleString("id-ID") + ',00',
                                nama_kpa: cetak.nama_kpa,
                                nip_kpa: cetak.nip_kpa,
                                nama_bend: cetak.nama_bend,
                                jabatan_bend: cetak.jabatan_bend,
                                jabatan_kpa: cetak.jabatan_kpa,
                                nip_bend: cetak.nip_bend,
                                nama_pptk: cetak.nama_pptk,
                                nip_pptk: cetak.nip_pptk,
                            });

                            var out = doc.getZip().generate({
                                type: "blob",
                                mimeType: "application/vnd.openxmlformats-officedocument.wordprocessingml.document",
                            });

                            saveAs(out, "Kwitansi SPJ.docx");
                        }
                    )
                }
            });
        }

        var satuan = ['', 'Satu', 'Dua', 'Tiga', 'Empat', 'Lima', 'Enam', 'Tujuh', 'Delapan', 'Sembilan', 'Sepuluh',
            'Sebelas'
        ];

        function terbilangGrup(nilai) {
            var temp = '';

            if (nilai < 12) {
                temp = satuan[nilai];
            } else if (nilai < 20) {
                temp = terbilangGrup(nilai % 10) + ' Belas';
            } else if (nilai < 100) {
                temp = satuan[Math.floor(nilai / 10)] + ' Puluh ' + terbilangGrup(nilai % 10);
            } else if (nilai < 200) {
                temp = 'Seratus ' + terbilangGrup(nilai - 100);
            } else if (nilai < 1000) {
                temp = satuan[Math.floor(nilai / 100)] + ' Ratus ' + terbilangGrup(nilai % 100);
            }

            return temp;
        }

        function terbilang(nilai) {
            if (nilai === 0) {
                return 'Nol';
            } else if (nilai < 0) {
                return 'Minus ' + terbilang(Math.abs(nilai));
            }

            var grup = ['', 'Ribu', 'Juta', 'Milyar', 'Trilyun'];
            var terbilangStr = '';
            var indexGrup = 0;

            while (nilai > 0) {
                var nilaiGrup = nilai % 1000;

                if (nilaiGrup > 0) {
                    terbilangStr = terbilangGrup(nilaiGrup) + ' ' + grup[indexGrup] + ' ' + terbilangStr;
                }

                nilai = Math.floor(nilai / 1000);
                indexGrup++;
            }

            return terbilangStr.trim();
        }
    </script>

    @include('halaman_admin.modal.spj_staff_modal')

    <script>
        function modalSpjStaff(id) {

            $("#modalSpjStaff").modal();

            $.ajax({

                type: "GET",

                url: "{{ route('get_spj_staff') }}",

                data: {

                    "_token": "{{ csrf_token() }}",

                    "id": id

                },

                dataType: "JSON",

                success: function(response) {

                    let html = `

                        <table class="table table-bordered">

                            <tr>

                                <td>No SPPD</td>

                                <td>${response.no_sppd}</td>

                            </tr>

                            <tr>

                                <td>Nama Lengkap</td>

                                <td>${response.nama_lengkap}</td>

                            </tr>

                            <tr>

                                <td>NIP</td>

                                <td>${response.nip}</td>

                            </tr>

                            <tr>

                                <td>Jabatan</td>

                                <td>${response.jabatan}</td>

                            </tr>

                            <tr>

                                <td>Pangkat</td>

                                <td>${response.pangkat}</td>

                            </tr>

                            <tr>

                                <td>Golongan</td>

                                <td>${response.golongan}</td>

                            </tr>

                            <tr>

                                <td>Unit</td>

                                <td>${response.unit}</td>

                            </tr>

                            <tr>

                                <td>Tingkat Biaya</td>

                                <td>${response.tingkat_biaya}</td>

                            </tr>

                            <tr>

                                <td>Tanggal Berangkat</td>

                                <td>${response.tanggal_berangkat}</td>

                            </tr>

                            <tr>

                                <td>Tanggal Kembali</td>

                                <td>${response.tanggal_kembali}</td>

                            </tr>

                            <tr>

                                <td>Sewa Transport T.Tinggal ke Bandara/Terminal</td>

                                <td>${response.tinggal_to_bandara_terminal}</td>

                            </tr>

                            <tr>

                                <td>Sewa Transport Bandara/Terminal ke T.Tujuan</td>

                                <td>${response.bandara_terminal_to_tujuan}</td>

                            </tr>

                            <tr>

                                <td>Sewa Transport T.Tujuan ke Bandara/Terminal</td>

                                <td>${response.tujuan_bandara_terminal}</td>

                            </tr>

                            <tr>

                                <td>Sewa Transport Bandara/Terminal ke T.Tinggal</td>

                                <td>${response.bandara_terminal_tinggal}</td>

                            </tr>

                            <tr>

                                <td>Biaya Hotel 30%</td>

                                <td>${response.biaya_hotel}</td>

                            </tr>

                            <tr>

                                <td>Belanja BBM Kendaraan Dinas</td>

                                <td>${response.belanja_bbm}</td>

                            </tr>

                            <tr>

                                <td>Transport PP</td>

                                <td>${response.transport_pp}</td>

                            </tr>

                            <tr>

                                <td>Jasa Medical Check Up</td>

                                <td>${response.medical_checkup}</td>

                            </tr>

                            <tr>

                                <td>Uang Harian</td>

                                <td>${response.uang_harian}</td>

                            </tr>

                            <tr>

                                <td>Biaya Transportasi Darat</td>

                                <td>${response.biaya_transportasi_darat}</td>

                            </tr>

                            <tr>

                                <td>Biaya Tiket Pesawat</td>

                                <td>${response.biaya_tiket_pesawat}</td>

                            </tr>

                            <tr>

                                <td>Biaya Bahan Bakar</td>

                                <td>${response.biaya_bahan_bakar}</td>

                            </tr>

                            <tr>

                                <td>Biaya Penginapan</td>

                                <td>${response.biaya_penginapan}</td>

                            </tr>

                            <tr>

                                <td>Biaya Representase</td>

                                <td>${response.biaya_representase}</td>

                            </tr>

                            <tr>

                                <td>Daftar Pernyataan Riil</td>

                                <td>${response.daftar_pernyataan}</td>

                            </tr>

                            <tr>

                                <td>Kode Kegiatan</td>

                                <td>${response.kode_kegiatan}</td>

                            </tr>

                            <tr>

                                <td>Nilai Kegiatan</td>

                                <td>${response.nilai_kegiatan}</td>

                            </tr>

                            <tr>

                                <td>Sisa Nilai Kegiatan</td>

                                <td>${response.sisa_nilai_kegiatan}</td>

                            </tr>

                            <tr>

                                <td>Keperluan (Uraian)</td>

                                <td>${response.keperluan}</td>

                            </tr>

                            <tr>

                                <td>Daerah Tujuan</td>

                                <td>${response.daerah_tujuan}</td>

                            </tr>

                            <tr>

                                <td>Instansi Tujuan</td>

                                <td>${response.instansi_tujuan}</td>

                            </tr>



                            <tr>

                                <td>Keberangkatan - Nama Pesawat/KA/BUS/Kapal/Lainnya</td>

                                <td>${response.keberangkatan_nama_pesawat_ka_bus_kapal_lainnya}</td>

                            </tr>

                            <tr>

                                <td>Keberangkatan - Kode Booking</td>

                                <td>${response.keberangkatan_kode_booking}</td>

                            </tr>

                            <tr>

                                <td>Keberangkatan - Nomor Tiket</td>

                                <td>${response.keberangkatan_nomor_tiket}</td>

                            </tr>

                            <tr>

                                <td>Keberangkatan - Nomor Seat (T.duduk)</td>

                                <td>${response.keberangkatan_nomor_seat}</td>

                            </tr>

                            <tr>

                                <td>Keberangkatan - Nomor Flight</td>

                                <td>${response.keberangkatan_nomor_flight}</td>

                            </tr>



                            <tr>

                                <td>Kedatangan - Nama Pesawat/KA/BUS/Kapal/Lainnya</td>

                                <td>${response.kedatangan_nama_pesawat_ka_bus_kapal_lainnya}</td>

                            </tr>

                            <tr>

                                <td>Kedatangan - Kode Booking</td>

                                <td>${response.kedatangan_kode_booking}</td>

                            </tr>

                            <tr>

                                <td>Kedatangan - Nomor Tiket</td>

                                <td>${response.kedatangan_nomor_tiket}</td>

                            </tr>

                            <tr>

                                <td>Kedatangan - Nomor Seat (T.duduk)</td>

                                <td>${response.kedatangan_nomor_seat}</td>

                            </tr>

                            <tr>

                                <td>Kedatangan - Nomor Flight</td>

                                <td>${response.kedatangan_nomor_flight}</td>

                            </tr>



                            <tr>

                                <td>Nama HOTEL</td>

                                <td>${response.nama_hotel}</td>

                            </tr>

                            <tr>

                                <td>Nomor Kamar</td>

                                <td>${response.nomor_kamar}</td>

                            </tr>

                            <tr>

                                <td>Tanggal Check In</td>

                                <td>${response.tgl_checkin}</td>

                            </tr>

                            <tr>

                                <td>Tanggal Check Out</td>

                                <td>${response.tgl_checkout}</td>

                            </tr>

                            <tr>

                                <td>E-Mail</td>

                                <td>${response.email}</td>

                            </tr>

                            <tr>

                                <td>Telp HOTEL</td>

                                <td>${response.telp_hotel}</td>

                            </tr>

                            <tr>

                                <td>Alamat HOTEL</td>

                                <td>${response.alamat_hotel}</td>

                            </tr>

                            <tr>

                                <td>Dokumen Pendukung</td>

                                <td>

                                    <a href="/gambar/${response.dokumen_pendukung}" target="_blank">${response.dokumen_pendukung}</a>

                                </td>

                            </tr>

                            <tr>

                                <td>Total Keseluruhan</td>

                                <td>${response.jumlah_total}</td>
                                

                            </tr>

                        </table>`

                    $("#tableSpjStaff").html(html)

                }

            });

        }
    </script>



@endsection
