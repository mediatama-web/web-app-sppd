@extends('tampilan.admin')



@section('admin')
    <div class="content-wrapper">

        <div class="content-header">
            <div class="container-fluid">
                <div class="row mb-2">
                    <div class="col-sm-6">
                        <h1><i class="fas fa-user"></i> Tipe User</h1>
                    </div>
                    <div class="col-sm-6">
                        <ol class="breadcrumb float-sm-right">
                            <li class="breadcrumb-item"><a href="{{ url('home') }}">Home</a></li>
                            <li class="breadcrumb-item active">Tipe User</li>
                        </ol>
                    </div>
                </div>
            </div>
        </div>
        <section class="content">
            <!-- Default box -->
            <button type="button" onclick="bukas()" class="btn btn-sm btn-success mb-2"><i class="fas fa-plus"></i> Tambah
                Data</button>
            <div class="card card-primary card-outline">
                <div class="card-body">
                    <div class="table-responsive">
                        <table class="table table-bordered" id="example1">
                            <thead>
                                <tr style="background-color:orange;" class="text-center">
                                    <th style="width:30px">No.</th>
                                    <th>Tipe User</th>
                                    <th style="width:130px">Aksi</th>
                                </tr>
                            </thead>
                            <tbody>
                                @foreach ($tipe_user as $i)
                                    <tr class="text-center">
                                        <td>{{ $loop->iteration }}</td>
                                        <td>{{ $i->user_tipe }}</td>
                                        <td>
                                            <button onclick="editData('{{$i->user_tipe}}','{{$i->id_tipe}}')" class="btn btn-primary btn-sm"><span class="fas fa-edit"></span>Edit</button>
                                            <a href="{{route('user-tipe-del',$i->id_tipe)}}" class="btn btn-danger btn-sm"><span class="fas fa-trash"></span>hapus</a>
                                        </td>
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
        <div class="modal-dialog" role="document">
            <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title"><span id="title"></span></h5>
                <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                <span aria-hidden="true">&times;</span>
                </button>
            </div>
            <form action="{{route('user_add_tipe')}}" method="post">
                @csrf
                <div class="modal-body">
                    <div class="for-group">
                        <label for="">Tipe User</label>
                        <input type="text" name="type" class="form-control" id="type">
                        <input type="hidden" name="id" id="id">
                    </div>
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
            $('#title').html("Tambah Data")
        }
        function editData(type,id){
            $('#addData').modal('show')
            $('#title').html("Edit Data")

            $('#type').val(type)
            $('#id').val(id)
        }
    </script>
@endsection
