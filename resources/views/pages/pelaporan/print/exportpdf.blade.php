<!DOCTYPE html>
<html>

<head>
    <meta charset="UTF-8">
    <title>Data Pelaporan</title>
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

        img {
            width: 80px;
            height: auto;
        }
    </style>
</head>

<body>
    <h2 style="text-align: center;">Laporan Data Pelaporan</h2>

    <table>
        <thead>
            <tr>
                <th>No</th>
                <th>Tanggal</th>
                <th>No. Laporan</th>
                <th>Nama</th>
                <th>Under</th>
                <th>Deskripsi</th>
                <th>Jenis Laporan</th>
                <th>Foto</th>
            </tr>
        </thead>
        <tbody>
            @foreach ($pengaduan as $data)
                <tr>
                    <td>{{ $loop->iteration }}</td>
                    <td>{{ $data->tgl_pengaduan }}</td>
                    <td>{{ $data->no_pengaduan }}</td>
                    <td>{{ $data->karyawan->nama ?? '-' }}</td>
                    <td>{{ $data->karyawan->kantor->nama ?? '-' }}</td>
                    <td>{{ $data->deskripsi ?? '-' }}</td>

                    <td>{{ $data->jenis_pengaduan->nama ?? '-' }}</td>
                    <td>
                        @php
                            $fotoPertama = $data->relasifoto->first();
                        @endphp

                        @if ($fotoPertama && $fotoPertama->base64)
                            <img src="{{ $fotoPertama->base64 }}" width="100" alt="Foto Pengaduan">
                        @else
                            <span>Tidak ada foto</span>
                        @endif
                    </td>


                </tr>
            @endforeach
        </tbody>
    </table>
</body>

</html>
