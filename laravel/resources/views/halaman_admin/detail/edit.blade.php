@extends('tampilan.admin')

@section('title', 'Edit Pegawai Surat Tugas')

@section('admin')

    <div class="content-wrapper">

        <div class="content-header">
            <div class="container-fluid">
                <div class="row mb-2">
                    <div class="col-sm-6">

                        <h1><i class="fas fa-users"></i> Tambah Pegawai Surat Tugas</h1>

                    </div>
                    <div class="col-sm-6">
                        <ol class="breadcrumb float-sm-right">
                            <li class="breadcrumb-item"><a href="{{ url('admin') }}">Home</a></li>
                            <li class="breadcrumb-item active">Surat Tugas</li>
                        </ol>
                    </div>
                </div>
            </div>
        </div>
        <section class="content">
            <!-- Default box -->

            <form action="{{ route('proses_detail_edit', $detail->id) }}" method="POST">
                @csrf
                <div class="card card-primary card-outline">
                    <div class="card-header">
                        <div class="card-title"></div>
                    </div>
                    <div class="card-body">
                        <div class="row">
                            <div class="col-sm-10">

                                <div class="row mt-2 mb-2">
                                    <input type="hidden" name="surat_tugas_id" value="{{ $detail->surat_tugas_id }}">
                                    <div class="col">
                                        <label for="">Nomor SPPD</label>
                                        <input type="text" name="no_sppd" class="form-control"
                                            value="{{ $detail->no_sppd }}">
                                        @if (Session('no_sppd') !== null)
                                            <div class="alert alert-danger mt-2">{{ Session('no_sppd') }}</div>
                                        @endif
                                    </div>
                                    <div class="col">
                                        <label for="1" class="form-label">Pegawai </label>
                                        <select class="form-control" name="nip" aria-label="Default select example">
                                            <option value="">Pilih Pegawai</option>
                                            @foreach ($pegawai as $item)
                                                <option value="{{ $item->nama_lengkap }}"
                                                    {{ $detail->nip == $item->nama_lengkap ? 'selected' : '' }}>
                                                    {{ $item->nama_lengkap }}</option>
                                            @endforeach
                                        </select>
                                        @if (Session('nip') !== null)
                                            <div class="alert alert-danger mt-2">{{ Session('nip') }}</div>
                                        @endif
                                    </div>
                                    <div class="col">
                                        <label for="">Status</label>
                                        <select class="form-control sel" name="status" aria-label="Default select example">
                                            @foreach (['Berangkat', 'Batal'] as $pilihan)
                                                <option value="{{ $pilihan }}"
                                                    {{ $detail->status == $pilihan ? 'selected' : '' }}>{{ $pilihan }}
                                                </option>
                                            @endforeach
                                        </select>
                                        @if (Session('status') !== null)
                                            <div class="alert alert-danger mt-2">{{ Session('status') }}</div>
                                        @endif
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col-sm-10 add-nip">
                            <!--  -->
                        </div>

                    </div>
                    <div class="card-footer">
                        <button type="submit" class="btn btn-primary">Submit</button>
                        <a href="{{ url()->previous() }}" class="btn btn-warning">Back</a>
                    </div>
                </div>
            </form>
        </section>
        <!-- /.content -->
    </div>


@endsection
