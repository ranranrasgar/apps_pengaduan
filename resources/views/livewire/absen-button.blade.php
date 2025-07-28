<div>
    @push('styles')
        <style>
            .btn-absen {
                width: 55px;
                height: 55px;
                display: flex;
                align-items: center;
                justify-content: center;
            }
        </style>
    @endpush

    @if ($statusAbsen === 'belum_masuk')
        <div class="d-flex flex-wrap gap-3 justify-content-center">
            @foreach ([
                ['kode' => 'h', 'label' => 'Hadir', 'class' => 'btn-primary', 'icon' => 'bi-check-lg'],
                ['kode' => 's', 'label' => 'Sakit', 'class' => 'btn-danger', 'icon' => 'bi-emoji-frown'],
                ['kode' => 'i', 'label' => 'Izin', 'class' => 'btn-warning text-white', 'icon' => 'bi-file-earmark-text'],
                ['kode' => 'a', 'label' => 'Alfa', 'class' => 'btn-dark', 'icon' => 'bi-x-lg'],
                ['kode' => 'c', 'label' => 'Cuti', 'class' => 'btn-secondary', 'icon' => 'bi-power'],
                ['kode' => 'o', 'label' => 'Off', 'class' => 'btn-success', 'icon' => 'bi-briefcase'],
                ['kode' => 'k', 'label' => 'Induksi', 'class' => 'btn-info text-white', 'icon' => 'bi-lightbulb']] as $btn)
                <div class="text-center">
                    <button type="button" class="btn rounded-circle btn-absen {{ $btn['class'] }}"
                        wire:click="$set('selectedStatus', '{{ $btn['kode'] }}')" data-bs-toggle="modal"
                        data-bs-target="#confirmModal">
                        <i class="bi {{ $btn['icon'] }} fs-4"></i>
                    </button>
                    <small class="d-block mt-1">{{ $btn['label'] }}</small>
                </div>
            @endforeach
        </div>
    @elseif ($statusAbsen === 'masuk_belum_keluar')
        <button type="button" wire:click="absenKeluar" class="btn btn-outline-danger w-100 btn-absen rounded-3">
            <i class="bi bi-box-arrow-left me-2"></i> Absen Keluar
        </button>
    @else
        <button type="button" class="btn btn-outline-secondary w-100 btn-absen rounded-3" disabled>
            <i class="bi bi-check-circle me-2"></i> Sudah Absen
        </button>
    @endif

    {{-- Modal Konfirmasi --}}
    @php
        $statusMap = [
            'h' => 'Hadir',
            's' => 'Sakit',
            'i' => 'Izin',
            'a' => 'Alfa',
            'c' => 'Cuti',
            'o' => 'Off',
            'k' => 'Induksi',
        ];
    @endphp

    <div wire:ignore.self class="modal fade" id="confirmModal" tabindex="-1" aria-labelledby="confirmModalLabel"
        aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Konfirmasi Absensi</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    Apakah Anda yakin ingin absen 
                    <strong>{{ $statusMap[$selectedStatus] ?? '...' }}</strong> 
                    hari ini?
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Batal</button>
                    <button type="button" class="btn btn-primary" wire:click="konfirmasiAbsen"
                        data-bs-dismiss="modal">Ya, Absen</button>
                </div>
            </div>
        </div>
    </div>
</div>
