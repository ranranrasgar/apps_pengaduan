<!DOCTYPE html>
<html lang="id">

<head>
    <meta charset="UTF-8">
    <title>Laporan Data Karyawan Yang Tidak Absen</title>
    <style>
        @page {
            size: A4 landscape;
            margin: 20px;
        }

        body {
            font-family: sans-serif;
            font-size: 10px;
            margin: 10px;
        }

        .header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 10px;
        }

        .header h2 {
            margin: 0;
        }

        .header .tanggal {
            font-size: 10px;
        }

        table {
            border-collapse: collapse;
            width: 100%;
        }

        table,
        th,
        td {
            border: 1px solid black;
            padding: 4px;
        }

        th {
            background-color: #f0f0f0;
        }

        th,
        td {
            font-size: 9px;
            vertical-align: top;
            word-break: break-word;
        }

        th:nth-child(1),
        td:nth-child(1) {
            width: 2.5%;
            text-align: center;
        }

        th:nth-child(2),
        td:nth-child(2) {
            width: 6%;
        }

        th:nth-child(3),
        td:nth-child(3) {
            width: 8%;
        }

        th:nth-child(4),
        td:nth-child(4) {
            width: 9%;
        }

        th:nth-child(5),
        td:nth-child(5) {
            width: 9%;
        }

        th:nth-child(6),
        td:nth-child(6) {
            width: 7%;
        }

        th:nth-child(7),
        td:nth-child(7) {
            width: 6%;
        }

        th:nth-child(8),
        td:nth-child(8) {
            width: 5%;
        }

        th:nth-child(9),
        td:nth-child(9) {
            width: 5%;
        }

        th:nth-child(10),
        td:nth-child(10) {
            width: 10%;
        }

        th:nth-child(11),
        td:nth-child(11) {
            width: 6%;
        }

        th:nth-child(12),
        td:nth-child(12) {
            width: 6%;
        }

        th:nth-child(13),
        td:nth-child(13) {
            width: 6%;
        }

        th:nth-child(14),
        td:nth-child(14) {
            width: 7%;
        }

        th:nth-child(15),
        td:nth-child(15) {
            width: 6%;
        }

        th:nth-child(16),
        td:nth-child(16) {
            width: 6%;
        }

        th:nth-child(17),
        td:nth-child(17) {
            width: 6%;
        }

        th:nth-child(18),
        td:nth-child(18) {
            width: 7%;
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
                <div style="font-size: 18px; font-weight: bold;">Laporan Data Karyawan</div>
                <div style="font-size: 12px;">Keterangan: Data Karyawan Yang Tidak Absen</div>
                <div style="font-size: 10px;">Dicetak: {{ \Carbon\Carbon::now()->format('d-m-Y H:i') }}</div>

            </td>
        </tr>
    </table>

    <table>
        <thead>
            <tr>
                <th>No</th>
                <th>NRP</th>
                <th>NIK</th>
                <th>Nama</th>
                <th>Email</th>
                <th>No. HP</th>
                <th>Tgl Lahir</th>
                <th>JK</th>
                <th>Agama</th>
                <th>Alamat</th>
                <th>Pendidikan</th>
                <th>Status</th>
                <th>Under</th>
                <th>No Rek</th>
                <th>Tgl Masuk</th>
                <th>Jabatan</th>
                <th>Lokasi</th>
            </tr>
        </thead>
        <tbody>
            @foreach ($karyawan as $kar)
                <tr>
                    <td>{{ $loop->iteration }}</td>
                    <td>{{ $kar->nrp ?? '-' }}</td>
                    <td>{{ $kar->nik }}</td>
                    <td>{{ $kar->nama }}</td>
                    <td>{{ $kar->user->email ?? '-' }}</td>
                    <td>{{ $kar->no_hp ?? '-' }}</td>
                    <td>{{ $kar->tanggal_lahir ? \Carbon\Carbon::parse($kar->tanggal_lahir)->format('d-m-Y') : '-' }}
                    </td>
                    <td>{{ $kar->jenis_kelamin === 'L' ? 'L' : ($kar->jenis_kelamin === 'P' ? 'P' : '-') }}</td>
                    <td>{{ $kar->agama ?? '-' }}</td>
                    <td>{{ $kar->alamat ?? '-' }}</td>
                    <td>{{ $kar->pendidikan->nama ?? '-' }}</td>
                    <td>{{ $kar->status_pernikahan->nama ?? '-' }}</td>
                    <td>{{ $kar->kantor->nama ?? '-' }}</td>
                    <td>{{ $kar->no_rekening ?? '-' }}</td>
                    <td>{{ $kar->tanggal_masuk ? \Carbon\Carbon::parse($kar->tanggal_masuk)->format('d-m-Y') : '-' }}
                    </td>
                    <td>{{ $kar->jabatan->nama ?? '-' }}</td>
                    <td>{{ $kar->lokasi_kerja ?? '-' }}</td>
                </tr>
            @endforeach
        </tbody>
    </table>

</body>

</html>
