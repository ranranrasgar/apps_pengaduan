<x-app-layout>
    @section('content')
        <main class="main-wrapper ms-sm-auto py-4 px-md-4 border-start">
            <div class="title-group mb-3">
                <h1 class="h2 mb-0">Edit Data Karyawan</h1>
            </div>

            <div class="row my-4">
                <div class="col-12">
                    <div class="custom-block bg-white">

                        <h6 class="mb-4">Formulir Karyawan</h6>

                        {{-- ✅ Notifikasi --}}
                        @if (session('status') === 'karyawan-updated')
                            <div class="bg-success bg-opacity-10 border border-success text-success p-3 rounded mb-4">
                                <strong class="fw-bold">Berhasil!</strong>
                                <span class="ms-1">Data karyawan berhasil diperbarui.</span>
                            </div>
                        @endif

                        @if ($errors->any())
                            <div class="alert alert-danger">
                                <strong>Gagal!</strong> Ada kesalahan:
                                <ul class="mb-0">
                                    @foreach ($errors->all() as $error)
                                        <li>{{ $error }}</li>
                                    @endforeach
                                </ul>
                            </div>
                        @endif

                        <form class="custom-form" method="POST" action="{{ route('karyawan.update') }}"
                            enctype="multipart/form-data">
                            @csrf
                            @method('PUT')
                            {{-- Upload Foto --}}
                            <div class="input-group mb-1">
                                {{-- Foto Preview --}}
                                <div class="me-3">
                                    @if ($karyawan->foto)
                                        <img src="{{ asset('storage/' . $karyawan->foto) }}" class="profile-image img-fluid"
                                            alt="Foto">
                                    @else
                                        <img src="{{ asset('images/default-profile.png') }}" class="profile-image img-fluid"
                                            alt="Foto Default">
                                    @endif
                                </div>

                                {{-- File Input --}}
                                <input type="file" class="form-control" name="foto" id="inputGroupFile02">
                            </div>
                            {{-- NIK, NRP --}}
                            <input class="form-control mb-3" type="text" name="nik" placeholder="NIK"
                                value="{{ old('nik', $karyawan->nik) }}">
                            <input class="form-control mb-3" type="text" name="nrp" placeholder="NRP"
                                value="{{ old('nrp', $karyawan->nrp) }}">

                            {{-- Nama, Email --}}
                            <input class="form-control mb-3" type="text" name="nama" placeholder="Nama"
                                value="{{ old('nama', $karyawan->nama) }}">
                            <input class="form-control mb-3" type="email" name="email" placeholder="Email"
                                value="{{ old('email', $karyawan->email) }}">

                            {{-- No HP --}}
                            <input class="form-control mb-3" type="text" name="no_hp"
                                placeholder="No HP (Contoh: 81234567890)" value="{{ old('no_hp', $karyawan->no_hp) }}">

                            {{-- Tanggal Lahir --}}
                            <input class="form-control mb-3" type="date" name="tanggal_lahir"
                                value="{{ old('tanggal_lahir', $karyawan->tanggal_lahir) }}">

                            {{-- Jenis Kelamin --}}
                            <select name="jenis_kelamin" class="form-control mb-3">
                                <option value="">-- Pilih Jenis Kelamin --</option>
                                <option value="L"
                                    {{ old('jenis_kelamin', $karyawan->jenis_kelamin) == 'L' ? 'selected' : '' }}>
                                    Laki-laki</option>
                                <option value="P"
                                    {{ old('jenis_kelamin', $karyawan->jenis_kelamin) == 'P' ? 'selected' : '' }}>
                                    Perempuan</option>
                            </select>

                            {{-- Agama --}}
                            <select name="agama" class="form-control mb-3">
                                <option value="">-- Pilih Agama --</option>
                                @foreach (['Islam', 'Kristen', 'Hindu', 'Budha', 'Konghucu', 'Lainnya'] as $agama)
                                    <option value="{{ $agama }}"
                                        {{ old('agama', $karyawan->agama) == $agama ? 'selected' : '' }}>
                                        {{ $agama }}</option>
                                @endforeach
                            </select>

                            {{-- Lokasi Kerja --}}
                            <input class="form-control mb-3" type="text" name="lokasi_kerja" placeholder="Lokasi Kerja"
                                value="{{ old('lokasi_kerja', $karyawan->lokasi_kerja) }}">

                            {{-- Alamat --}}
                            <textarea class="form-control mb-3" name="alamat" rows="3" placeholder="Alamat">{{ old('alamat', $karyawan->alamat) }}</textarea>

                            {{-- Kota --}}
                            <input class="form-control mb-3" type="text" name="kota" placeholder="Kota"
                                value="{{ old('kota', $karyawan->kota) }}">

                            {{-- No BPJS --}}
                            <input class="form-control mb-3" type="text" name="no_bpjs_tk" placeholder="No BPJS TK"
                                value="{{ old('no_bpjs_tk', $karyawan->no_bpjs_tk) }}">
                            <input class="form-control mb-3" type="text" name="no_bpjs_kes"
                                placeholder="No BPJS Kesehatan" value="{{ old('no_bpjs_kes', $karyawan->no_bpjs_kes) }}">

                            {{-- No Rekening --}}
                            <input class="form-control mb-3" type="text" name="no_rekening" placeholder="No Rekening"
                                value="{{ old('no_rekening', $karyawan->no_rekening) }}">

                            {{-- Select Relasi --}}
                            <select name="id_jabatan" class="form-control mb-3">
                                <option value="">-- Pilih Jabatan --</option>
                                @foreach ($jabatans as $jabatan)
                                    <option value="{{ $jabatan->id }}"
                                        {{ old('id_jabatan', $karyawan->id_jabatan) == $jabatan->id ? 'selected' : '' }}>
                                        {{ $jabatan->nama }}</option>
                                @endforeach
                            </select>

                            <select name="id_status_pernikahan" class="form-control mb-3">
                                <option value="">-- Pilih Status Pernikahan --</option>
                                @foreach ($statusPernikahan as $status)
                                    <option value="{{ $status->id }}"
                                        {{ old('id_status_pernikahan', $karyawan->id_status_pernikahan) == $status->id ? 'selected' : '' }}>
                                        {{ $status->nama }}</option>
                                @endforeach
                            </select>

                            <select name="id_pendidikan" class="form-control mb-3">
                                <option value="">-- Pilih Pendidikan --</option>
                                @foreach ($pendidikan as $item)
                                    <option value="{{ $item->id }}"
                                        {{ old('id_pendidikan', $karyawan->id_pendidikan) == $item->id ? 'selected' : '' }}>
                                        {{ $item->nama }}</option>
                                @endforeach
                            </select>

                            <select name="id_kantor" class="form-control mb-3">
                                <option value="">-- Pilih Kantor --</option>
                                @foreach ($kantor as $item)
                                    <option value="{{ $item->id }}"
                                        {{ old('id_kantor', $karyawan->id_kantor) == $item->id ? 'selected' : '' }}>
                                        {{ $item->nama }}</option>
                                @endforeach
                            </select>


                            {{-- <div class="mb-3">
                                    <label for="foto">Foto (Opsional)</label>
                                    <input class="form-control" type="file" name="foto" accept="image/*">
                                    @if ($karyawan->foto)
                                        <small class="text-muted">Foto saat ini: {{ $karyawan->foto }}</small>
                                    @endif
                                </div>

                                <div class="input-group mb-1">
                                    <img src="images/profile/senior-man-white-sweater-eyeglasses.jpg"
                                        class="profile-image img-fluid" alt="">

                                    <input type="file" class="form-control" id="inputGroupFile02">
                                </div> --}}


                            {{-- Aksi --}}
                            <div class="d-flex gap-2 mt-4">
                                <button type="button" class="btn btn-outline-secondary w-100"
                                    onclick="window.history.back()">Kembali</button>
                                <button type="submit" class="btn btn-primary w-100">Simpan</button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </main>
    @endsection
</x-app-layout>
