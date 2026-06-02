@extends('tampilan.admin')

@section('title', 'Edit Kegiatan')

@section('admin')

    <div class="content-wrapper">

        <div class="content-header">
            <div class="container-fluid">
                <div class="row mb-2">
                    <div class="col-sm-6">

                        <h1><i class="nav-icon fas fa-copy"></i> Edit Program Kegiatan</h1>

                    </div>
                    <div class="col-sm-6">
                        <ol class="breadcrumb float-sm-right">
                            <li class="breadcrumb-item"><a href="{{ url('home') }}">Home</a></li>
                            <li class="breadcrumb-item active">Program Kegiatan</li>
                        </ol>
                    </div>
                </div>
            </div>
        </div>
        <section class="content">
            <!-- Default box -->

            <form action="{{ route('proses_program_edit', $edit->id) }}" method="POST">
                @csrf
                <div class="card card-primary card-outline">
                    <div class="card-body">
                        <div class="row">
                            <div class="col-sm-10">

                                <div class="form-group">
                                    <label for="">Kode Kegiatan / Kode Rekening ( Kode SKPD.Kode Sub Kegiatan/Kode Rekening Belanja)</label>
                                    <input type="text" name="kode_kegiatan" value="{{ $edit->kode_kegiatan }}"
                                        class="form-control form-control-sm" required>
                                </div>

                                <div class="form-group">
                                    <label for="">Nama Sub Kegiatan</label>
                                    <input type="text" name="nama_kegiatan" id="" value="{{ $edit->nama_kegiatan }}"
                                        class="form-control form-control-sm">
                                </div>

                                <div class="form-group">
                                    <label for="">Jenis Perjalanan</label>
                                    <select class="form-control" name="jenis_perjalanan" aria-label="Default select example"
                                        required>
                                        <option selected>Pilih Jenis Perjalanan</option>
                                        @php
                                            $jalan = ['Dinas Dalam Daerah', 'Dinas Luar Daerah', 'Dinas Luar Negeri'];
                                        @endphp
                                        @foreach ($jalan as $g)
                                            <option value="{{ $g }}">{{ $g }}</option>
                                        @endforeach
                                    </select>
                                </div>

                                <div class="form-group">
                                    <label for="">Nilai</label>
                                    <input type="text" name="nilai" id="" value="{{ $edit->nilai }}"
                                        class="form-control form-control-sm">
                                </div>

                                <div class="form-group" style="display : none;">
                                    <label for="">Kode Rekening</label>
                                    <input type="text" name="kode_rekening" id="" value="{{ $edit->kode_rekening }}"
                                        class="form-control form-control-sm" readonly>
                                </div>

                                <!-- <div class="form-group">
                       				<label for="" class="form-label"> Unit </label>
                        			<select class="form-control" name="unit" id="unit" aria-label="Default select example">
                                        <option>Pilih Status</option>
                                        @foreach ($unit as $tipe ) --}}
                                        <option value="{{ $tipe->id_tipe }}">{{ $tipe->user_tipe }}</option>
                                     @endforeach
                                    </select>
                    			</div> -->

                                <div class="form-group">
                                    <label for="">Unit</label>
                                     <select name="unit" id="unit" class="form-control">
                                       <option value="">Pilih Data</option>
                                       @foreach($unit as $tipe)
                                       <option value="{{ $tipe->id_tipe }}">{{ $tipe->user_tipe }}</option>
                                        @endforeach
                                    </select>
                                    @error('unit')
                                        <div class="alert alert-danger">{{ $message }}</div>
                                    @enderror
                                </div>


                            </div>
                        </div>
                    </div>
                    <div class="card-footer">
                        <button type="submit" class="btn btn-primary">Update</button>
                        <a href="{{ route('program_kerja') }}" class="btn btn-warning">Back</a>
                    </div>
                </div>
            </form>
        </section>
        <!-- /.content -->
    </div>
    <script>
        $('#skpd').val('{{$edit->id_skpd}}')
        $('#unit').val('{{$edit->unit}}')
    </script>
@endsection
