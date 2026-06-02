@extends('tampilan.admin')

@section('title_admin', 'Ganti Password')

@section('admin')

    <div class="content-wrapper">

        <div class="content-header">
            <div class="container-fluid">
                <div class="row mb-2">
                    <div class="col-sm-6">

                        <h1><i class="fas fa-users"></i> Ganti Password</h1>

                    </div>
                    <div class="col-sm-6">
                        <ol class="breadcrumb float-sm-right">
                            <li class="breadcrumb-item"><a href="{{ url('admin') }}">Home</a></li>
                            <li class="breadcrumb-item active">Kelola Akun</li>
                        </ol>
                    </div>
                </div>
            </div>
        </div>
        <section class="content">
            <!-- Default box -->

            <form action="{{ route('akun_changepw_proses') }}" method="POST">
                @csrf
                <div class="card card-primary card-outline">
                  
                    <div class="card-body">
                        <div class="row">
                            <div class="col-sm-10">
                                <div class="form-group">
                                    <label for="">Username</label>
                                    <input type="text" name="username" class="form-control form-control-sm" required value="{{ Auth::user()->username }}" readonly>
                                    @error('username')
                                        <small class="text-danger">{{ $message }}</small>
                                    @enderror
                                </div>

                                <div class="form-group">
                                    <label for="">Password Lama</label>
                                    <input type="password" name="password" class="form-control form-control-sm" >
                                    @error('password')
                                        <small class="text-danger">{{ $message }}</small>
                                    @enderror
                                </div>
                                <div class="form-group">
                                    <label for="">Password Baru</label>
                                    <input type="password" name="password_new" class="form-control form-control-sm" >
                                    @error('password_new')
                                        <small class="text-danger">{{ $message }}</small>
                                    @enderror
                                </div>
                                
                            </div>
                        </div>
                    </div>
                    <div class="card-footer">
                        <button type="submit" class="btn btn-primary">Submit</button>
                        {{-- <a href="{{ route('kelola_akun') }}" class="btn btn-warning">Back</a> --}}
                    </div>
                </div>
            </form>
        </section>
        <!-- /.content -->
    </div>
@endsection
