@extends('layouts.app')

@section('content')


    {{-- Profile --}}
    <div class="custom-block custom-block-profile-front custom-block-profile text-center bg-white w-100">
        <div class="custom-block-profile-image-wrap mb-4">
            <img src="{{ $foto }}" class="custom-block-profile-image img-fluid" alt="Foto Profil">
            {{-- <a href="#" class="bi-pencil-square custom-block-edit-icon"></a> --}}
            <a href="{{ route('karyawan.edit') }}" class="bi-pencil-square custom-block-edit-icon"
                title="Edit Data Karyawan"></a>

        </div>

        <h5 class="mb-1">{{ $karyawan->nama }}</h5>
        <p class="text-muted mb-1">NRP: {{ $karyawan->nrp }}</p>
        <p class="text-muted mb-1">{{ $karyawan->email }}</p>
        <p class="text-muted mb-1"><strong>Under {{ Str::upper($karyawan->kantor->nama) }} </strong> </p>
        {{-- // str to apper case --}}
        {{-- <p class="text-muted mb-1">{{ ucwords($karyawan->kantor->kota) }}</p> --}}
        {{-- @if ($karyawan->no_hp)
                    <a href="https://wa.me/62{{ $karyawan->no_hp }}?text=Assalamualaikum.." target="_blank"
                        class="text-muted mb-1">
                        0{{ $karyawan->no_hp }}
                    </a>
                @endif --}}
    </div>
    <x-himbauan-layout />

    <div class="custom-block bg-white w-100 mt-4" id="absen-box" style="display: block;">
        {{-- <h5 class="mb-4 text-center">Silahkan Absen</h5> --}}
        <!-- Datetime berjalan -->
        <p id="datetime" class="text-center fw-bold mb-4" style="font-size: 1.1rem;">
            {{ \Carbon\Carbon::now()->format('d F Y H:i:s') }}
        </p>
        {{-- ambil data dari controller absensi status cuti atau sakit --}}
        {{-- c = Cuti dan s Sakit --}}

        @if ($cutiSakit)
            <p class="text-danger text-center">Anda sedang dalam {{ $cutiSakit->status == 'c' ? 'Cuti' : 'Sakit' }}.</p>
        @else
            <livewire:absen-button />
        @endif
    </div>

    {{-- History Absensi --}}
    <div class="custom-block bg-white w-100 mt-4" id="history-box" style="display: none;">
        <h5 class="mb-4 text-center">History Absensi</h5>
        @if ($absensi->isEmpty())
            <p class="text-muted">Belum ada data absensi.</p>
        @else
            <ul class="list-group">
                @foreach ($absensi as $absen)
                    <li class="list-group-item d-flex justify-content-between align-items-center">
                        <div>
                            <strong>
                                @switch($absen->status)
                                    @case('h')
                                        Hadir
                                    @break

                                    @case('i')
                                        Izin
                                    @break

                                    @case('s')
                                        Sakit
                                    @break

                                    @case('a')
                                        Alfa
                                    @break

                                    @case('c')
                                        Cuti
                                    @break

                                    @case('o')
                                        Off
                                    @break

                                    @case('k')
                                        Induksi
                                    @break

                                    @default
                                        {{ ucfirst($absen->status) }}
                                @endswitch
                            </strong><br>
                            <small>{{ \Carbon\Carbon::parse($absen->tgl_masuk)->format('d/m/Y H:i') }}</small>
                        </div>
                        @if ($absen->tgl_keluar)
                            <small>Keluar: {{ \Carbon\Carbon::parse($absen->tgl_keluar)->format('H:i') }}</small>
                        @else
                            {{-- <small>-</small> --}}
                        @endif
                    </li>
                @endforeach
            </ul>
        @endif
    </div>

    {{-- Bottom Menu --}}
    <div class="custom-block custom-block-bottom d-flex flex-wrap w-100 justify-content-around mt-4">

        <div class="custom-block-bottom-item text-center">
            <a href="{{ route('pelaporan.create') }}" class="d-flex flex-column align-items-center">
                <i class="custom-block-icon bi-upc-scan fs-4"></i>
                <small>Pelaporan</small>
            </a>
        </div>
        <div class="custom-block-bottom-item text-center">
            <a href="{{ route('karyawan.penggajian.index') }}" class="d-flex flex-column align-items-center">
                <i class="custom-block-icon bi-send fs-4"></i>
                <small>Slip Gaji</small>
            </a>
        </div>
        <div class="custom-block-bottom-item text-center">
            <a href="#" class="d-flex flex-column align-items-center" id="btn-absen">
                <i class="custom-block-icon bi-wallet fs-4"></i>
                <small>Absensi</small>
            </a>
        </div>
        <div class="custom-block-bottom-item text-center">
            <a href="#" class="d-flex flex-column align-items-center" id="btn-history">
                <i class="custom-block-icon bi-arrow-down fs-4"></i>
                <small>History</small>
            </a>
        </div>

    </div>


    {{-- Script toggle --}}
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            const btnAbsen = document.getElementById('btn-absen');
            const absenBox = document.getElementById('absen-box');
            const btnHistory = document.getElementById('btn-history');
            const historyBox = document.getElementById('history-box');

            btnAbsen.addEventListener('click', function(e) {
                e.preventDefault();
                historyBox.style.display = 'none';
                absenBox.style.display = absenBox.style.display === 'none' ? 'block' : 'none';
            });

            btnHistory.addEventListener('click', function(e) {
                e.preventDefault();
                absenBox.style.display = 'none';
                historyBox.style.display = historyBox.style.display === 'none' ? 'block' : 'none';
            });
        });
    </script>
    {{-- Script untuk waktu berjalan --}}
    <script>
        function updateDateTime() {
            const now = new Date();
            const options = {
                weekday: 'long',
                year: 'numeric',
                month: 'long',
                day: 'numeric',
                hour: '2-digit',
                minute: '2-digit',
                second: '2-digit',
                hour12: false,
                timeZone: 'Asia/Makassar' // WITA
            };
            document.getElementById('datetime').innerText = now.toLocaleString('id-ID', options);
        }

        setInterval(updateDateTime, 1000);
        updateDateTime(); // initial call
    </script>
@endsection
