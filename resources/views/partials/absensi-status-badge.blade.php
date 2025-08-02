@switch($status)
    @case('h')
        <span class="badge text-bg-info">Hadir</span>
    @break

    @case('i')
        <span class="badge text-bg-success">Izin</span>
    @break

    @case('s')
        <span class="badge text-bg-secondary">Sakit</span>
    @break

    @case('a')
        <span class="badge text-bg-warning">Alfa</span>
    @break

    @case('c')
        <span class="badge text-bg-warning">Cuti</span>
    @break

    @case('o')
        <span class="badge text-bg-secondary">Off</span>
    @break

    @case('k')
        <span class="badge text-bg-secondary">Induksi</span>
    @break

    @default
        <span class="badge text-bg-dark">-</span>
@endswitch
