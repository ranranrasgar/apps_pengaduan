<!DOCTYPE html>
<html>

<head>
    <title>Rekap Kehadiran</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            font-size: 12px;
        }

        h2 {
            text-align: center;
            margin-bottom: 10px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
        }

        th,
        td {
            border: 1px solid #000;
            padding: 6px;
            text-align: center;
        }

        .info {
            margin-top: 10px;
            margin-bottom: 10px;
        }

        .info p {
            margin: 2px 0;
        }
    </style>
</head>

<body>

    <table width="100%" style="border-collapse: collapse; border: none; margin-bottom: 20px;">
        <tr>
            {{-- Kolom Logo --}}
            <td style="width: 70px; border: none;">
                <img src="{{ $logo }}" alt="Logo" style="width: 60px; height: auto; border: none;">
            </td>

            {{-- Kolom Judul dan Tanggal --}}
            <td style="text-align: left; vertical-align: middle; border: none;">
                <div style="font-size: 18px; font-weight: bold;">Laporan Data Absensi</div>
                {{-- <div style="font-size: 10px;">Periode: {{ \Carbon\Carbon::parse($start_date)->format('d/m/Y') }} s/d
                    {{ \Carbon\Carbon::parse($end_date)->format('d/m/Y') }}</div> --}}
                <div style="font-size: 10px;">Dicetak: {{ \Carbon\Carbon::now()->format('d-m-Y H:i') }}</div>

            </td>
        </tr>
    </table>

    <div class="info">
        <p><strong>Periode :</strong> {{ \Carbon\Carbon::parse($start_date)->format('d/m/Y') }} s/d
            {{ \Carbon\Carbon::parse($end_date)->format('d/m/Y') }}</p>
    </div>

    <table>
        <thead>
            <tr>
                <th>No</th>
                <th>Nama</th>
                <th>NRP</th>
                <th>Tanggal Masuk</th>
                {{-- <th>Tanggal Keluar</th> --}}
                {{-- under --}}
                <th>Under</th>
                <th>Lokasi Kerja</th>

                <th>Status</th>
            </tr>
        </thead>
        <tbody>
            @forelse($absensi as $absen)
                <tr>

                    <td>{{ $loop->iteration }}</td>
                    <td>{{ $absen->karyawan->nama }}</td>
                    <td>{{ $absen->karyawan->nrp }}</td>
                    <td>{{ \Carbon\Carbon::parse($absen->tgl_masuk)->format('d/m/Y H:i') }}</td>
                    {{-- <td>
                        @if ($absen->tgl_keluar)
                            {{ \Carbon\Carbon::parse($absen->tgl_keluar)->format('d/m/Y H:i') }}
                        @else
                            -
                        @endif
                    </td> --}}
                    <td>{{ $absen->karyawan->kantor->nama }}</td>
                    <td>{{ $absen->karyawan->lokasi_kerja }}</td>
                    <td>
                        @php
                            $statusMap = [
                                'h' => 'Hadir',
                                'i' => 'Izin',
                                'a' => 'Alfa',
                                's' => 'Sakit',
                                'c' => 'Cuti',
                                'o' => 'Off',
                                'k' => 'Induksi',
                            ];
                        @endphp
                        {{ $statusMap[$absen->status] ?? $absen->status }}
                    </td>
                </tr>
            @empty
                <tr>
                    <td colspan="4">Tidak ada data absensi dalam periode ini.</td>
                </tr>
            @endforelse
        </tbody>
    </table>

</body>

</html>
