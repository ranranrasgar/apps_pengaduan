@extends('layouts.app')

@section('content')
    <div class="container mt-4">
        <h2>{{ $himbauan->judul }}</h2>

        @php
            $filePath = public_path('storage/' . $himbauan->file);
            $isImage = false;
            $isDownloadable = false;
            $fileUrl = asset('storage/' . $himbauan->file);

            if ($himbauan->file && file_exists($filePath)) {
                $ext = strtolower(pathinfo($filePath, PATHINFO_EXTENSION));
                $imageExtensions = ['jpg', 'jpeg', 'png', 'gif', 'webp'];
                $downloadExtensions = ['pdf', 'doc', 'docx', 'xls', 'xlsx'];

                $isImage = in_array($ext, $imageExtensions);
                $isDownloadable = in_array($ext, $downloadExtensions);
            }
        @endphp

        {{-- Tampilkan gambar jika file adalah image --}}
        @if ($isImage)
            <img src="{{ $fileUrl }}" alt="Himbauan" class="img-fluid rounded mb-3"
                style="max-height: 100%; object-fit: cover; width: 100%;">
        @endif

        {{-- Isi Himbauan --}}
        <div class="mb-3">
            {!! $himbauan->isi !!}
        </div>

        {{-- Tampilkan tombol download jika file bukan gambar --}}
        @if ($isDownloadable)
            <div class="mt-3 p-3 border rounded bg-light d-flex align-items-center justify-content-between">
                <div class="d-flex align-items-center">
                    @php
                        $icon = 'bi-file-earmark'; // default icon

                        if ($ext === 'pdf') {
                            $icon = 'bi-file-earmark-pdf text-danger';
                        } elseif (in_array($ext, ['doc', 'docx'])) {
                            $icon = 'bi-file-earmark-word text-primary';
                        } elseif (in_array($ext, ['xls', 'xlsx'])) {
                            $icon = 'bi-file-earmark-excel text-success';
                        }
                    @endphp

                    <i class="bi {{ $icon }}" style="font-size: 2rem;"></i>
                    {{-- <span class="ms-3">{{ basename($fileUrl) }}</span> --}}
                </div>
                <a href="{{ $fileUrl }}" class="btn btn-outline-primary btn-sm" download>
                    <i class="bi bi-download"></i> Download File
                </a>
            </div>
        @endif

        <a href="{{ url('/') }}" class="btn btn-secondary mt-4">Kembali</a>
    </div>
@endsection
