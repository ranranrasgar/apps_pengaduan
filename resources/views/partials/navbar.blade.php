<header class="navbar sticky-top flex-md-nowrap">
    <div class="col-md-3 col-lg-3 me-0 px-3 fs-6">
        <a class="navbar-brand d-flex align-items-center gap-2" href="{{ url('/') }}">

            <img src="{{ asset('images/logo.png') }}" alt="Logo" style="width: 40px; height: 40px;">
            <span>{{ config('app.name', 'RRM') }}</span>
        </a>
    </div>

    <button class="navbar-toggler position-absolute d-md-none collapsed" type="button" data-bs-toggle="collapse"
        data-bs-target="#sidebarMenu" aria-controls="sidebarMenu" aria-expanded="false" aria-label="Toggle navigation">
        <span class="navbar-toggler-icon"></span>
    </button>

    <form class="custom-form header-form order-2 order-lg-0 order-md-0" action="{{ route('pelaporan.search') }}"
        method="get">
        <input class="form-control" name="search" type="text" placeholder="Cari laporan..."
            value="{{ request('search') }}" />
    </form>

    <div class="navbar-nav me-lg-2">
        <div class="nav-item text-nowrap d-flex align-items-center">

            {{-- Notifikasi --}}
            <div class="dropdown ps-3">
                <a class="nav-link dropdown-toggle text-center" href="#" role="button" data-bs-toggle="dropdown"
                    aria-expanded="false" id="navbarLightDropdownMenuLink">
                    <i class="bi-bell"></i>

                    @if (count($pengaduanNotif) + (!empty($dataHimbauan) ? 1 : 0) > 0)
                        <span class="position-absolute start-100 translate-middle badge rounded-pill bg-danger">
                            {{ count($pengaduanNotif) + (!empty($dataHimbauan) ? 1 : 0) }}
                        </span>
                    @endif
                </a>

                <ul class="dropdown-menu dropdown-menu-lg-end notifications-block-wrap bg-white shadow"
                    aria-labelledby="navbarLightDropdownMenuLink">
                    {{-- Notifikasi Himbauan --}}
                    <small>Notifikasi</small>
                    @if ($dataHimbauan)
                        <li class="notifications-block border-bottom pb-2 mb-2">
                            <a class="dropdown-item d-flex align-items-center"
                                href="{{ route('himbauan.show', $dataHimbauan->id) }}">
                                <div class="notifications-icon-wrap bg-warning">
                                    {{-- @if ($dataHimbauan->file)
                                        <img src="{{ asset('storage/' . $dataHimbauan->file) }}"
                                            class="img-fluid rounded-circle"
                                            style="width: 32px; height: 32px; object-fit: cover;">
                                    @else --}}
                                    <i class="notifications-icon bi-megaphone"></i>
                                    {{-- @endif --}}
                                </div>
                                <div>
                                    <span class="fw-bold">{{ $dataHimbauan->judul }}</span>
                                    <p>
                                        {{ \Illuminate\Support\Str::limit(Str::substr($dataHimbauan->isi, 0, 30), 30, '') }}<br>
                                        {{ \Illuminate\Support\Str::limit(Str::substr($dataHimbauan->isi, 30, 30), 30) }}
                                    </p>
                                </div>
                            </a>
                        </li>
                    @endif

                    {{-- <small>Info Pelaporan</small> --}}
                    {{-- pengaduanNotif di kriim dari AppServiceProvider --}}
                    @forelse ($pengaduanNotif as $item)
                        <li class="notifications-block border-bottom pb-2 mb-2">
                            <a class="dropdown-item d-flex align-items-center"
                                href="{{ route('pelaporan.show', $item->id) }}">
                                <div
                                    class="notifications-icon-wrap {{ $item->status == 'Baru' ? 'bg-info' : ($item->status == 'Proses' ? 'bg-danger' : 'bg-success') }}">
                                    @php
                                        $icon = match ($item->status) {
                                            'Baru' => 'bi-exclamation-circle',
                                            'Proses' => 'bi-hourglass-split',
                                            'Selesai' => 'bi-check-circle',
                                            default => 'bi-question-circle',
                                        };
                                    @endphp
                                    <i class="notifications-icon {{ $icon }}"></i>
                                </div>
                                <div class="ms-2 flex-grow-1">
                                    <span class="fw-bold">{{ $item->judul }}</span>
                                    <div class="text-muted small">
                                        <p>
                                            {{ \Illuminate\Support\Str::limit(Str::substr($item->deskripsi, 0, 30), 30, '') }}<br>
                                            {{ \Illuminate\Support\Str::limit(Str::substr($item->deskripsi, 30, 30), 30) }}
                                        </p>
                                    </div>
                                    <div class="text-muted small">
                                        <i class="bi bi-calendar-event me-1"></i>
                                        {{ \Carbon\Carbon::parse($item->tgl_pengaduan)->format('d M Y H:i:s') }}
                                    </div>

                                </div>

                            </a>
                        </li>
                    @empty
                    @endforelse

                </ul>
            </div>

            {{-- Sosial Media Dropdown --}}
            {{-- <div class="dropdown ps-1">
                <a class="nav-link dropdown-toggle text-center" href="#" role="button" data-bs-toggle="dropdown"
                    aria-expanded="false">
                    <i class="bi-three-dots-vertical"></i>
                </a>

                <div class="dropdown-menu dropdown-menu-social bg-white shadow">
                    <div class="container">
                        <div class="row">
                            @foreach (['search', 'spotify', 'telegram', 'snapchat', 'tiktok', 'youtube'] as $platform)
                                <div class="col-lg-4 col-md-4 col-4">
                                    <a class="dropdown-item text-center" href="#">
                                        <img src="{{ asset('fe/images/social/' . $platform . '.png') }}"
                                            class="profile-image img-fluid" alt="{{ ucfirst($platform) }}" />
                                        <span class="d-block">{{ ucfirst($platform) }}</span>
                                    </a>
                                </div>
                            @endforeach
                        </div>
                    </div>
                </div>
            </div> --}}

            {{-- Profil Pengguna --}}
            <div class="dropdown px-3">
                <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown"
                    aria-expanded="false">
                    <img src="{{ asset($foto) }}" class="profile-image img-fluid rounded-circle"
                        alt="{{ $nama }}" />
                </a>
                <ul class="dropdown-menu bg-white shadow">
                    <li>
                        <div class="dropdown-menu-profile-thumb d-flex">
                            <img src="{{ asset($foto) }}" class="profile-image img-fluid me-3 rounded-circle"
                                alt="{{ $nama }}" />
                            <div class="d-flex flex-column">
                                <small>{{ $nama }}</small>
                                <a href="#">{{ $email }}</a>
                            </div>
                        </div>
                    </li>
                    <li>
                        <a class="dropdown-item" href="{{ route('profile.edit') }}">
                            <i class="bi-person me-2"></i>
                            Profil
                        </a>
                    </li>
                    <li>
                        <a class="dropdown-item" href="{{ route('karyawan.edit') }}">
                            <i class="bi-gear me-2"></i>
                            Pengaturan
                        </a>
                    </li>
                    <li>
                        <a class="dropdown-item" href="{{ url('bantuan') }}">
                            <i class="bi-question-circle me-2"></i>
                            Bantuan
                        </a>
                    </li>
                    <li class="border-top mt-3 pt-2 mx-4">
                        <form method="POST" action="{{ route('logout') }}">
                            @csrf
                            <button class="dropdown-item text-danger ms-0 me-0" type="submit">
                                <i class="bi-box-arrow-left me-2"></i>
                                Logout
                            </button>
                        </form>
                    </li>
                </ul>
            </div>

        </div>
    </div>
</header>
