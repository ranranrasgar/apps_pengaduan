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
    <h2>Rekap Kehadiran: {{ $karyawan->nama }}</h2>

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
