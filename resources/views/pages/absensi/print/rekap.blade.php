<!DOCTYPE html>
<html>

<head>
    <title>Rekap Kehadiran</title>
    <style>
        body {
            font-family: sans-serif;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        th,
        td {
            border: 1px solid #000;
            padding: 8px;
            text-align: left;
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
                <div style="font-size: 18px; font-weight: bold;">Laporan Data Absensi Karyawan</div>
                {{-- <div style="font-size: 10px;">Periode: {{ \Carbon\Carbon::parse($start_date)->format('d/m/Y') }} s/d
                    {{ \Carbon\Carbon::parse($end_date)->format('d/m/Y') }}</div> --}}
                <div style="font-size: 10px;">Dicetak: {{ \Carbon\Carbon::now()->format('d-m-Y H:i') }}</div>

            </td>
        </tr>
    </table>
    <div class="info">
        <p><strong>NIK :</strong> {{ $karyawan->nik }}</p>
        <p><strong>Nama :</strong> {{ $karyawan->nama }}</p>
        <p><strong>Periode :</strong> {{ \Carbon\Carbon::parse($start_date)->format('d/m/Y') }}
            s/d
            {{ \Carbon\Carbon::parse($end_date)->format('d/m/Y') }}
        </p>
    </div>

    {{-- <div class="info">
        <p><strong>Periode :</strong> {{ \Carbon\Carbon::parse($start_date)->format('d/m/Y') }} s/d
            {{ \Carbon\Carbon::parse($end_date)->format('d/m/Y') }}</p>
    </div> --}}
    <table>
        <thead>
            <tr>
                <th>Status</th>
                <th>Jumlah</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td>Hadir</td>
                <td>{{ $hadir }}</td>
            </tr>
            <tr>
                <td>Izin</td>
                <td>{{ $izin }}</td>
            </tr>
            <tr>
                <td>Alfa</td>
                <td>{{ $alfa }}</td>
            </tr>
            <tr>
                <td>Sakit</td>
                <td>{{ $sakit }}</td>
            </tr>
            <tr>
                <td>Cuti</td>
                <td>{{ $cuti }}</td>
            </tr>

            <tr>
                <td>Off</td>
                <td>{{ $off }}</td>
            </tr>
            <tr>
                <td>Induksi</td>
                <td>{{ $induksi }}</td>
            </tr>
        </tbody>
    </table>
</body>

</html>
