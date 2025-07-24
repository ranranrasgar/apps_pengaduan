<!DOCTYPE html>
<html>

<head>
    <meta charset="UTF-8">
    <title>Data Karyawan</title>
    <style>
        body {
            font-family: sans-serif;
            font-size: 12px;
        }

        table {
            border-collapse: collapse;
            width: 100%;
            margin-top: 20px;
        }

        table,
        th,
        td {
            border: 1px solid black;
            padding: 6px;
        }

        th {
            background-color: #f2f2f2;
        }
    </style>
</head>

<body>
    <h2 style="text-align: center;">Laporan Data Karyawan</h2>

    <table>
        <thead>
            <tr>
                <th>No</th>
                <th>Nama</th>
                <th>NIK</th>
                <th>Email</th>
                <th>Kantor</th>
                <th>Pendidikan</th>
                <th>Status Pernikahan</th>
                <th>Alamat</th>
            </tr>
        </thead>
        <tbody>
            @foreach ($karyawans as $i => $kar)
                <tr>
                    <td>{{ $loop->iteration }}</td>
                    <td>{{ $kar->nama }}</td>
                    <td>{{ $kar->nik }}</td>
                    <td>{{ $kar->user->email ?? '-' }}</td>
                    <td>{{ $kar->kantor->nama ?? '-' }}</td>
                    <td>{{ $kar->pendidikan->nama ?? '-' }}</td>
                    <td>{{ $kar->status_pernikahan->nama ?? '-' }}</td>
                    <td>{{ $kar->alamat ?? '-' }}</td>
                </tr>
            @endforeach
        </tbody>
    </table>
</body>

</html>
