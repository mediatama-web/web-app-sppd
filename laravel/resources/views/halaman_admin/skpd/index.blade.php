@extends('tampilan.admin')

@section('title', 'SKPD')

@section('admin')
    <div class="content-wrapper">

        <div class="content-header">
            <div class="container-fluid">
                <div class="row mb-2">
                    <div class="col-sm-6">
                        <h1><i class="fas fa-users"></i>Daftar SKPD</h1>
                    </div>
                    <div class="col-sm-6">
                        <ol class="breadcrumb float-sm-right">
                            <li class="breadcrumb-item"><a href="{{ url('home') }}">Home</a></li>
                            <li class="breadcrumb-item active">Daftar SKPD</li>
                        </ol>
                    </div>
                </div>
            </div>
        </div>
        <section class="content">
            <!-- Default box -->
            <button onclick="bukas()" class="btn btn-sm btn-success mb-2"><i class="fas fa-plus"></i> Tambah
                Data</button>

            <div class="card card-primary card-outline">
                <div class="card-body">
                    <div class="table-responsive">
                        <table class="table table-bordered" id="example1">
                            <thead>
                                <tr style="background-color:orange;" class="text-center">
                                    <th>No.</th>
                                    <th>Nama SKPD</th>
                                    <th>Alamat</th>
                                    <th>Email</th>
                                    <th>Web</th>
                                    <th>Bendahara</th>
                                    <th>NIP</th>
                                    <th>Nama Singkatan SKPD</th>
                                    <th>Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                @foreach($skpd as $i => $a)
                                <tr>
                                    <td>{{ $i+1 }}</td>
                                    <td>{{ $a->nama_skpd }}</td>
                                    <td>{{ $a->alamat_skpd }}</td>
                                    <td>{{ $a->email_skpd }}</td>
                                    <td>{{ $a->web_skpd }}</td>
                                    <td>{{ $a->bendahara }}</td>
                                    <td>{{ $a->nip_bend }}</td>
                                    <td>{{ $a->no_surat }}</td>
                                    <td>
                                        <button onclick="editData('{{ $a->nama_skpd }}','{{ $a->alamat_skpd }}','{{ $a->email_skpd }}','{{ $a->web_skpd }}','{{ $a->bendahara }}','{{ $a->nip_bend }}','{{ $a->no_surat }}','{{ $a->id_skpd }}')") class="btn btn-primary btn-sm"><span class="fas fa-edit"></span>Edit</button>
                                        <a href="{{ route('skpd_del',$a->id_skpd) }}" class="btn btn-danger btn-sm"><span class="fas fa-trash"></span>hapus</a>
                                    </td>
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

    <div class="modal" id="addData" tabindex="-1" role="dialog">
        <div class="modal-dialog  modal-lg" role="document">
            <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title"><span id="title"></span></h5>
                <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                <span aria-hidden="true">&times;</span>
                </button>
            </div>
            <form action="{{ route('skpd-add') }}" method="post">
                @csrf
                <div class="modal-body">
                    <div class="form-group">
                        <label for="">Nama SKPD</label>
                        <input type="text" name="nama_skpd" class="form-control" id="nama_skpd">
                    </div>
                    <div class="form-group">
                        <label for="">Alamat SKPD</label>
                        <textarea type="text" name="alamat_skpd" class="form-control" id="alamat_skpd"></textarea>
                    </div>
                    <div class="form-group">
                        <label for="">Email SKPD</label>
                        <input type="text" name="email_skpd" class="form-control" id="email_skpd">
                    </div>
                    <div class="form-group">
                        <label for="">Web SKPD</label>
                        <input type="text" name="web_skpd" class="form-control" id="web_skpd">
                    </div>
                    <div class="form-group">
                        <label for="">Nama Bendahara SKPD</label>
                        <input type="text" name="bendahara" class="form-control" id="bendahara">
                    </div>
                    <div class="form-group">
                        <label for="">NIP</label>
                        <input type="text" name="nip_bend" class="form-control" id="nip_bend">
                    </div>
                    <div class="form-group">
                        <label for="">Nama Singkatan SKPD</label>
                        <input type="text" name="no_surat" class="form-control" id="no_surat">
                    </div>
                    <input type="hidden" name="id" id="id">
                </div>
                <div class="modal-footer">
                    <button type="submit" class="btn btn-primary">Save changes</button>
                    <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
                </div>
            </form>
            </div>
        </div>
    </div>

    <script>
        function bukas(){
            $('#addData').modal('show')
            $('#title').html('Tambah Data')
        }
        function editData(nama_skpd, alamat_skpd, email_skpd, web_skpd, bendahara, nip_bend, no_surat, id){
            $('#addData').modal('show')
            $('#title').html('Edit Data')

            $('#nama_skpd').val(nama_skpd)
            $('#alamat_skpd').val(alamat_skpd)
            $('#email_skpd').val(email_skpd)
            $('#web_skpd').val(web_skpd)
            $('#bendahara').val(bendahara)
            $('#nip_bend').val(nip_bend)
            $('#no_surat').val(no_surat)
            $('#id').val(id)
        }
    </script>
@endsection
