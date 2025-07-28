@extends('layouts.app')

@section('content')
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h4 class="fw-semibold">Detail Laporan</h4>
        <a href="{{ route('pelaporan.create') }}" class="btn btn-primary">
            <i class="bi bi-plus-circle me-1"></i> Tambah
        </a>
    </div>

    <div class="row">
        {{-- BAGIAN GAMBAR --}}
        @if ($data->relasifoto->count())
            <div class="col-lg-7 mb-4">
                <div id="carouselFoto{{ $data->id }}" class="carousel slide shadow rounded overflow-hidden"
                    data-bs-ride="carousel">
                    <div class="carousel-inner">
                        @foreach ($data->relasifoto as $key => $foto)
                            <div class="carousel-item {{ $key === 0 ? 'active' : '' }}">
                                <img src="{{ asset('storage/' . $foto->foto) }}" class="d-block w-100 img-fluid"
                                    style="object-fit: contain; max-height: 70vh; width: auto; margin: 0 auto;"
                                    alt="Foto Pengaduan">
                            </div>
                        @endforeach
                    </div>

                    @if ($data->relasifoto->count() > 1)
                        <button class="carousel-control-prev" type="button"
                            data-bs-target="#carouselFoto{{ $data->id }}" data-bs-slide="prev">
                            <span class="carousel-control-prev-icon bg-dark rounded-circle p-2" aria-hidden="true"></span>
                            <span class="visually-hidden">Sebelumnya</span>
                        </button>
                        <button class="carousel-control-next" type="button"
                            data-bs-target="#carouselFoto{{ $data->id }}" data-bs-slide="next">
                            <span class="carousel-control-next-icon bg-dark rounded-circle p-2" aria-hidden="true"></span>
                            <span class="visually-hidden">Berikutnya</span>
                        </button>
                    @endif
                </div>
            </div>
        @endif

        {{-- BAGIAN DETAIL --}}
        <div class="col-lg-5">
            <div class="card shadow-sm rounded-4 border-0">
                <div class="card-body">
                    <h5 class="card-title mb-4 fw-semibold text-primary">
                        <i class="bi bi-clipboard-check me-2"></i> {{ $data->judul }}
                    </h5>

                    <div class="mb-3 d-flex align-items-start">
                        <i class="bi bi-hash me-2 text-secondary"></i>
                        <div>
                            <div class="small text-muted">No Laporan</div>
                            <div class="fw-bold">{{ $data->no_pengaduan }}</div>
                        </div>
                    </div>

                    <div class="mb-3 d-flex align-items-start">
                        <i class="bi bi-person-circle me-2 text-secondary"></i>
                        <div>
                            <div class="small text-muted">Karyawan</div>
                            <div class="fw-bold">{{ $data->karyawan->nama ?? '-' }}</div>
                        </div>
                    </div>

                    <div class="mb-3 d-flex align-items-start">
                        <i class="bi bi-tag me-2 text-secondary"></i>
                        <div>
                            <div class="small text-muted">Jenis Pengaduan</div>
                            <div class="fw-bold">{{ $data->jenis_pengaduan->nama ?? '-' }}</div>
                        </div>
                    </div>

                    <div class="mb-3 d-flex align-items-start">
                        <i class="bi bi-calendar-event me-2 text-secondary"></i>
                        <div>
                            <div class="small text-muted">Tanggal</div>
                            <div class="fw-bold">{{ \Carbon\Carbon::parse($data->tgl_pengaduan)->format('d-m-Y') }}</div>
                        </div>
                    </div>

                    <div class="d-flex align-items-start">
                        <i class="bi bi-chat-left-text me-2 text-secondary"></i>
                        <div>
                            <div class="small text-muted">Deskripsi</div>
                            <div class="fw-bold">{{ $data->deskripsi ?? '-' }}</div>
                        </div>
                    </div>
                </div>
                <div class="mt-2">
                    @if ($data->status === 'Baru')
                        <span class="badge bg-primary">{{ $data->status }}</span>
                    @elseif ($data->status === 'Proses')
                        <span class="badge bg-warning text-dark">{{ $data->status }}</span>
                    @elseif ($data->status === 'Selesai')
                        <span class="badge bg-success">{{ $data->status }}</span>
                    @else
                        <span class="badge bg-secondary">{{ $data->status }}</span>
                    @endif
                </div>

                <div class="d-flex gap-2 mt-3">
                    @if ($data->status == 'Baru' || $data->status == 'Proses')
                        <a href="{{ route('pelaporan.edit', $data->id) }}" class="btn btn-sm btn-warning w-100">
                            Edit
                        </a>
                    @else
                        <button class="btn btn-sm btn-secondary w-100" disabled>Edit</button>
                    @endif

                    @if ($data->status == 'Baru')
                        <form action="{{ route('pelaporan.destroy', $data->id) }}" method="POST" class="w-100"
                            onsubmit="return confirm('Yakin hapus data ini?')">
                            @csrf
                            @method('DELETE')
                            <button type="submit" class="btn btn-sm btn-danger w-100">Hapus</button>
                        </form>
                    @else
                        <button class="btn btn-sm btn-secondary w-100" disabled>Hapus</button>
                    @endif
                </div>
            </div>
        </div>

    </div>
@endsection
