@extends('layouts.app')

@section('content')
    <div class="container">
        <h3 class="mb-4">Edit Pelaporan</h3>

        <form action="{{ route('pelaporan.update', $data->id) }}" method="POST" enctype="multipart/form-data">
            @csrf
            @method('PUT')

            @if ($errors->any())
                <div class="alert alert-danger">
                    <ul class="mb-0">
                        @foreach ($errors->all() as $error)
                            <li>{{ $error }}</li>
                        @endforeach
                    </ul>
                </div>
            @endif

            {{-- Form Utama --}}
            @include('pages.pelaporan.form', ['pengaduan' => $data, 'jenis' => $jenis])

            {{-- Tombol --}}
            <div class="d-flex mt-4">
                <a href="{{ route('pelaporan.index') }}" class="form-control me-3 btn btn-secondary">Batal</a>
                <button type="submit" class="form-control ms-2 btn btn-primary">Update</button>
            </div>
        </form>
        {{-- Foto yang sudah ada --}}
        @if ($data->relasifoto->count())
            <div class="mt-4">
                <label><strong>Foto Pengaduan</strong></label>
                <div class="row">
                    @foreach ($data->relasifoto as $foto)
                        <div class="col-md-3 mb-3 text-center">
                            <img src="{{ asset('storage/' . $foto->foto) }}" class="img-fluid rounded"
                                style="max-height: 150px;">
                            {{-- Gunakan form terpisah di luar form utama --}}
                            <form action="{{ route('pelaporan.foto.destroy', $foto->id) }}" method="POST"
                                style="display:inline-block;" onsubmit="return confirm('Hapus foto ini?')">
                                @csrf
                                @method('DELETE')
                                <button type="submit" class="btn btn-danger btn-sm mt-2 w-100">Hapus</button>
                            </form>
                        </div>
                    @endforeach
                </div>
            </div>
        @endif

    </div>
@endsection
