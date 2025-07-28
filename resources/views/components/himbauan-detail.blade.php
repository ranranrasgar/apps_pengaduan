{{-- resources/views/himbauan/show.blade.php --}}
@extends('layouts.app')

@section('content')
    <div class="container mt-4">
        <h2>{{ $himbauan->judul }}</h2>

        @if ($himbauan->file && file_exists(public_path('storage/' . $himbauan->file)))
            <img src="{{ asset('storage/' . $himbauan->file) }}" alt="Himbauan" class="img-fluid rounded mb-3"
                style="max-height: 100%; object-fit: cover; width: 100%;">
        @endif

        <div class="mb-3">
            {!! $himbauan->isi !!}
        </div>

        <a href="{{ url('/') }}" class="btn btn-secondary">Kembali</a>
    </div>
@endsection
