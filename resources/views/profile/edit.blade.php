<x-app-layout>
    @section('content')
        <main class="main-wrapper ms-sm-auto py-4 px-md-4 border-start">
            <div class="title-group mb-3">
                <h1 class="h2 mb-0">Pengaturan Akun</h1>
            </div>

            <div class="row my-4">
                <div class="col-12">
                    <div class="custom-block bg-white">
                        {{-- <div class="tab-content" id="myTabContent"> --}}
                        <!-- User Tab -->
                        {{-- <div class="tab-pane fade show active p-4" id="user-tab-pane" role="tabpanel"
                                aria-labelledby="user-tab" tabindex="0"> --}}
                        <h6 class="mb-4">Profil Pengguna</h6>
                        {{-- ✅ Notifikasi Berhasil Update --}}
                        @if (session('status') === 'profile-updated')
                            <div class="bg-success bg-opacity-10 border border-success text-success p-3 rounded mb-4"
                                role="alert">
                                <strong class="fw-bold">Berhasil!</strong>
                                <span class="ms-1">Profil berhasil diperbarui.</span>
                            </div>
                        @endif
                        @if ($errors->any())
                            <div class="alert alert-danger">
                                <strong>Gagal!</strong> Ada kesalahan:
                                <ul>
                                    @foreach ($errors->all() as $error)
                                        <li>{{ $error }}</li> {{-- Menampilkan error seperti "The password must be at least 8 characters." --}}
                                    @endforeach
                                </ul>
                            </div>
                        @endif
                        <form class="custom-form" method="POST" action="{{ route('profile.update') }}">
                            @csrf
                            @method('PATCH')

                            <input class="form-control" type="text" name="name" value="{{ old('name', $user->name) }}"
                                placeholder="Nama Lengkap">

                            <input class="form-control" type="email" name="email"
                                value="{{ old('email', $user->email) }}" placeholder="Email">

                            <input class="form-control mb-3" type="password" name="password"
                                placeholder="Password baru (opsional)">
                            @error('password')
                                <div class="text-danger">{{ $message }}</div>
                            @enderror

                            <input class="form-control mb-4" type="password" name="password_confirmation"
                                placeholder="Konfirmasi password baru">
                            {{-- @error('password_confirmation')
                                        <div class="text-danger">{{ $message }}</div>
                                    @enderror --}}

                            <div class="d-flex mt-4">
                                <button type="button" class="btn btn-outline-secondary w-100"
                                    onclick="window.history.back()">Kembali</button>
                                <button type="submit" class="btn btn-primary w-100">Update</button>
                            </div>
                            {{--
                                    <div class="d-flex gap-2 mt-4">
                                        <button type="button" class="btn btn-outline-secondary w-100"
                                            onclick="window.history.back()">Kembali</button>
                                        <button type="submit" class="btn btn-primary w-100">Simpan</button>
                                    </div> --}}

                        </form>
                        {{-- </div> --}}


                        {{-- </div> --}}
                    </div>
                </div>
            </div>
        </main>
    @endsection
</x-app-layout>
