@extends('layouts.app')

@section('content')
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h5 class="mb-0">Data Slip Gaji</h5>
        {{-- Tombol tambah tidak diperlukan karena slip gaji diupload dari backend --}}
    </div>

    {{-- <div class="custom-block bg-white"> --}}
    {{-- <h5 class="mb-4">Daftar Slip Gaji Karyawan</h5> --}}

    <div class="table-responsive desktop-table">
        <table class="account-table table">
            <thead>
                <tr>
                    <th>No</th>
                    <th>NRP</th>
                    <th>Nama Karyawan</th>
                    <th>Kantor</th>
                    <th>Bulan</th>
                    <th>Status</th>
                    <th>Aksi</th>
                </tr>
            </thead>
            <tbody>
                @forelse ($karyawans as $karyawan)
                    <tr>
                        <td>{{ $loop->iteration }}</td>
                        <td>{{ $karyawan->nrp ?? '-' }}</td>
                        <td>{{ $karyawan->nama ?? '-' }}</td>
                        <td>{{ $karyawan->kantor->nama ?? '-' }}</td>
                        <td>{{ \Carbon\Carbon::parse($karyawan->created_at)->translatedFormat('F Y') }}</td>
                        <td>
                            @if ($karyawan->file_slip_gaji)
                                <span class="badge bg-success">Tersedia</span>
                            @else
                                <span class="badge bg-secondary">Tidak Ada</span>
                            @endif
                        </td>
                        <td>
                            @if ($karyawan->file_slip_gaji)
                                <a href="{{ asset('storage/' . $karyawan->file_slip_gaji) }}" target="_blank"
                                    class="btn btn-sm btn-primary">
                                    <i class="bi bi-download"></i> Download
                                </a>
                            @else
                                <span class="text-muted">-</span>
                            @endif
                        </td>
                    </tr>
                @empty
                    <tr>
                        <td colspan="6" class="text-center">Tidak ada data slip gaji.</td>
                    </tr>
                @endforelse
            </tbody>
        </table>
    </div>

    {{-- Mobile Card View --}}
    <div class="mobile-card">
        @forelse ($karyawans as $karyawan)
            @php
                $startDate = request()->query('start_date') ?? now()->startOfMonth()->toDateString();
                $endDate = request()->query('end_date') ?? now()->endOfMonth()->toDateString();
            @endphp

            <div class="card mb-3 shadow-sm border-0 rounded-3">
                <div class="card-body">
                    <div class="d-flex justify-content-between align-items-start mb-2">
                        <div>
                            <h6 class="mb-1 fw-bold">{{ $karyawan->nama ?? '-' }}</h6>
                            <p class="mb-0 text-muted">NRP: {{ $karyawan->nrp ?? '-' }}</p>
                            <p class="mb-0 text-muted">Kantor: {{ $karyawan->kantor->nama ?? '-' }}</p>
                            <p class="mb-1 text-muted">
                                Bulan: {{ \Carbon\Carbon::parse($karyawan->created_at)->translatedFormat('F Y') }}
                            </p>
                        </div>
                        <div>
                            @if ($karyawan->file_slip_gaji)
                                <span class="badge bg-success">Tersedia</span>
                            @else
                                <span class="badge bg-secondary">Tidak Ada</span>
                            @endif
                        </div>
                    </div>

                    <div class="d-grid gap-2">
                        @if ($karyawan->file_slip_gaji)
                            <a href="{{ asset('storage/' . $karyawan->file_slip_gaji) }}" target="_blank"
                                class="btn btn-sm btn-outline-primary">
                                <i class="bi bi-download me-1"></i> Download Slip Gaji
                            </a>
                            {{-- <a href="{{ asset('storage/' . $karyawan->file_slip_gaji) }}" target="_blank"
                                class="btn btn-sm btn-primary">
                                <i class="bi bi-download"></i> Download
                            </a> --}}
                        @else
                            <span class="text-muted small">Slip gaji belum tersedia.</span>
                        @endif

                        <a href="{{ route('absensi.detail.export', [
                            'karyawan' => $karyawan->id,
                            'start_date' => $startDate,
                            'end_date' => $endDate,
                        ]) }}"
                            class="btn btn-sm btn-outline-danger">
                            <i class="bi bi-file-earmark-pdf me-1"></i> Detail Absen
                        </a>
                    </div>
                </div>
            </div>
        @empty
            <div class="alert alert-info text-center">Tidak ada data slip gaji.</div>
        @endforelse
    </div>
@endsection
