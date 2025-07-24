@extends('layouts.app')

@section('content')
    <main class="main-wrapper col-md-9 ms-sm-auto py-4 col-lg-9 px-md-4 border-start w-100">
        <div class="title-group mb-3">
            <h1 class="h2 mb-0">Data Absensi</h1>
        </div>

        <div class="row my-4">
            <div class="col-lg-12 col-12">
                <div class="custom-block bg-white">
                    {{-- <h5 class="mb-4">Daftar Absensi</h5> --}}

                    <div class="table-responsive desktop-table">
                        <table class="account-table table">
                            <thead>
                                <tr>
                                    <th>No</th>
                                    <th>Tanggal Masuk</th>
                                    <th>Tanggal Keluar</th>
                                    <th>Status</th>
                                    <th>Keterangan</th>
                                </tr>
                            </thead>
                            <tbody>
                                @forelse ($absensiList as $absensi)
                                    <tr>
                                        <td>{{ $absensiList->firstItem() + $loop->index }}</td>
                                        <td>{{ \Carbon\Carbon::parse($absensi->tgl_masuk)->format('d-m-Y H:i') }}</td>
                                        <td>{{ \Carbon\Carbon::parse($absensi->tgl_keluar)->format('d-m-Y H:i') }}</td>
                                        <td scope="row">
                                            @switch($absensi->status)
                                                @case('h')
                                                    <span class="badge text-bg-info">Hadir</span>
                                                @break

                                                @case('i')
                                                    <span class="badge text-bg-success">Izin</span>
                                                @break

                                                @case('s')
                                                    <span class="badge text-bg-secondary">Sakit</span>
                                                @break

                                                @case('a')
                                                    <span class="badge text-bg-warning">Alfa</span>
                                                @break

                                                @default
                                                    <span class="badge text-bg-secondary">-</span>
                                            @endswitch
                                        </td>
                                        <td>{{ Str::limit($absensi->keterangan, 50) }}</td>

                                    </tr>
                                    @empty
                                        <tr>
                                            <td colspan="7" class="text-center">Tidak ada data absen.</td>
                                        </tr>
                                    @endforelse
                                </tbody>
                            </table>
                        </div>

                        {{-- Custom Pagination --}}
                        @if ($absensiList->hasPages())
                            <nav aria-label="Page navigation example">
                                <ul class="pagination justify-content-center mt-4 mb-0">
                                    {{-- Previous Page --}}
                                    <li class="page-item {{ $absensiList->onFirstPage() ? 'disabled' : '' }}">
                                        <a class="page-link" href="{{ $absensiList->previousPageUrl() }}" aria-label="Previous">
                                            <span aria-hidden="true">Prev</span>
                                        </a>
                                    </li>

                                    {{-- Page Numbers --}}
                                    @for ($i = 1; $i <= $absensiList->lastPage(); $i++)
                                        <li class="page-item {{ $absensiList->currentPage() == $i ? 'active' : '' }}">
                                            <a class="page-link" href="{{ $absensiList->url($i) }}">{{ $i }}</a>
                                        </li>
                                    @endfor

                                    {{-- Next Page --}}
                                    <li class="page-item {{ !$absensiList->hasMorePages() ? 'disabled' : '' }}">
                                        <a class="page-link" href="{{ $absensiList->nextPageUrl() }}" aria-label="Next">
                                            <span aria-hidden="true">Next</span>
                                        </a>
                                    </li>
                                </ul>
                            </nav>
                        @endif

                    </div>

                    <div class="mobile-card">
                        @forelse ($absensiList as $absensi)
                            <div class="card mb-3">
                                <div class="card-body">
                                    <h6 class="card-title mb-2">
                                        {{ \Carbon\Carbon::parse($absensi->tgl_masuk)->format('d-m-Y H:i') }}
                                        -
                                        {{ \Carbon\Carbon::parse($absensi->tgl_keluar)->format('d-m-Y H:i') }}
                                    </h6>
                                    <p class="card-text mb-1">
                                        <strong>Status:</strong>
                                        @include('partials.absensi-status-badge', [
                                            'status' => $absensi->status,
                                        ])
                                    </p>
                                    <p class="card-text">
                                        <strong>Keterangan:</strong> {{ $absensi->keterangan }}
                                    </p>
                                </div>
                            </div>
                        @empty
                            <div class="text-center">Tidak ada data pengaduan.</div>
                        @endforelse
                    </div>

                </div>
            </div>
        </main>
    @endsection
