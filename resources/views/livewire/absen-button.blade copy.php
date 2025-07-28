<div class="custom-block custom-block-balance bg-white w-100 mt-3" id="absen-box">
    <div class="d-flex justify-content-center">
        <small class="fw-semibold">ABSENSI HARI INI</small>
    </div>

    <div class="d-flex align-items-center justify-content-between mt-3 mb-3">
        @if ($statusAbsen === 'belum_masuk')
            <div class="d-flex flex-wrap gap-3 justify-content-center w-100">

                @php
                    $absenButtons = [
                        ['kode' => 'h', 'label' => 'Hadir', 'class' => 'btn-primary', 'icon' => 'bi-check-lg'],
                        ['kode' => 's', 'label' => 'Sakit', 'class' => 'btn-danger', 'icon' => 'bi-emoji-frown'],
                        [
                            'kode' => 'i',
                            'label' => 'Izin',
                            'class' => 'btn-warning text-white',
                            'icon' => 'bi-file-earmark-text',
                        ],
                        ['kode' => 'a', 'label' => 'Alfa', 'class' => 'btn-dark', 'icon' => 'bi-x-lg'],
                        ['kode' => 'c', 'label' => 'Cuti', 'class' => 'btn-secondary', 'icon' => 'bi-power'],
                        ['kode' => 'o', 'label' => 'Off', 'class' => 'btn-success', 'icon' => 'bi-briefcase'],
                        [
                            'kode' => 'k',
                            'label' => 'Induksi',
                            'class' => 'btn-info text-white',
                            'icon' => 'bi-lightbulb',
                        ],
                    ];
                @endphp

                @foreach ($absenButtons as $btn)
                    <div class="text-center">
                        <button wire:click.prevent="absen('{{ $btn['kode'] }}')"
                            class="btn rounded-circle btn-absen {{ $btn['class'] }}" data-bs-toggle="tooltip"
                            data-bs-placement="top" title="{{ $btn['label'] }}">
                            <i class="bi {{ $btn['icon'] }} fs-4"></i>
                        </button>
                        <small class="d-block mt-1">{{ $btn['label'] }}</small>
                    </div>
                @endforeach

            </div>
        @elseif ($statusAbsen === 'masuk_belum_keluar')
            <button type="button" wire:click.prevent="absenKeluar"
                class="btn btn-outline-danger w-100 btn-absen rounded-3">
                <i class="bi bi-box-arrow-left me-2"></i> Absen Keluar
            </button>
        @else
            <button type="button" class="btn btn-outline-secondary w-100 btn-absen rounded-3" disabled>
                <i class="bi bi-check-circle me-2"></i> Sudah Absen
            </button>
        @endif
    </div>

    {{-- Absen Terakhir --}}
    <div class="d-flex justify-content-center mt-2 mb-2 flex-column text-center">
        <small class="fw-bold">Absen Terakhir</small>

        @php
            $statusMap = [
                'h' => ['label' => 'Hadir', 'class' => 'badge bg-primary'],
                's' => ['label' => 'Sakit', 'class' => 'badge bg-danger'],
                'i' => ['label' => 'Izin', 'class' => 'badge bg-warning text-dark'],
                'a' => ['label' => 'Alfa', 'class' => 'badge bg-dark'],
                'c' => ['label' => 'Cuti', 'class' => 'badge bg-purple'],
                'o' => ['label' => 'Off', 'class' => 'badge bg-gray'],
                'k' => ['label' => 'Induksi', 'class' => 'badge bg-info'],
            ];
        @endphp

        @if ($absenTerakhir)
            @php
                $status = $statusMap[$absenTerakhir->status] ?? [
                    'label' => 'Tidak Diketahui',
                    'class' => 'badge bg-secondary',
                ];
            @endphp
            <div class="d-flex justify-content-center mb-2">
                <div class="text-center {{ $status['class'] }}" style="min-width: 100px;">
                    {{ $status['label'] }}
                </div>
            </div>
            <small>
                {{ \Carbon\Carbon::parse($absenTerakhir->tgl_masuk)->format('d/m/Y H:i') }}
                @if ($absenTerakhir->tgl_keluar)
                    {{ ' # ' . \Carbon\Carbon::parse($absenTerakhir->tgl_keluar)->format('d/m/Y H:i') }}
                @endif
            </small>
        @else
            <div class="d-flex justify-content-center mb-2">
                <div class="badge bg-secondary mt-1 text-center" style="min-width: 100px;">
                    Belum Absen
                </div>
            </div>
        @endif
    </div>
</div>
