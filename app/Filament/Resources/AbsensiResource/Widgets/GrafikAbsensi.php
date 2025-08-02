<?php

namespace App\Filament\Resources\AbsensiResource\Widgets;

use Carbon\Carbon;
use App\Models\Absensi;
use Filament\Widgets\ChartWidget;

class GrafikAbsensi extends ChartWidget
{
    protected static ?string $heading = 'Grafik Absensi';
    protected static ?int $sort = 2;
    protected function getFilters(): ?array
    {
        return [
            'today' => 'Hari Ini',
            'month' => 'Bulan Ini',
        ];
    }
    // Default: tampilkan hari ini
    protected function getFilter(): ?string
    {
        return $this->filter ?? 'today';
    }
    protected function getData(): array
    {
        $statuses = ['h', 's', 'i', 'a', 'c', 'o', 'k'];
        $labels = ['Hadir', 'Sakit', 'Izin', 'Alfa', 'Cuti', 'Off', 'Induksi'];
        $colors = [
            '#16a34a', // Hadir
            '#f87171', // Sakit
            '#3b82f6', // Izin
            '#ef4444', // Alfa
            '#facc15', // Cuti
            '#a3a3a3', // Off
            '#8b5cf6', // Induksi
        ];

        $filter = $this->getFilter();
        $datasets = [];

        foreach ($statuses as $i => $status) {
            $query = Absensi::where('status', $status);

            if ($filter === 'today') {
                $query->whereDate('tgl_masuk', Carbon::today());
            } elseif ($filter === 'month') {
                $query->whereMonth('tgl_masuk', Carbon::now()->month)
                    ->whereYear('tgl_masuk', Carbon::now()->year);
            }

            $count = $query->count();

            $datasets[] = [
                'label' => "{$labels[$i]} ({$count})",
                'data' => [$count], // hanya satu kolom per status
                'backgroundColor' => $colors[$i],
            ];
        }

        return [
            'datasets' => $datasets,
            'labels' => ['Absensi'], // karena data per status akan jadi satu kolom, beri label umum
        ];
    }

    // protected function getData(): array
    // {
    //     $statuses = ['h', 's', 'i', 'a', 'c', 'o', 'k'];
    //     $labels = ['Hadir', 'Sakit', 'Izin', 'Alfa', 'Cuti', 'Off', 'Induksi'];

    //     $colors = [
    //         '#16a34a', // Hadir - Hijau
    //         '#f87171', // Sakit - Merah muda
    //         '#3b82f6', // Izin - Biru
    //         '#ef4444', // Alfa - Merah
    //         '#facc15', // Cuti - Kuning
    //         '#a3a3a3', // Off - Abu-abu
    //         '#8b5cf6', // Induksi - Ungu
    //     ];

    //     $filter = $this->getFilter();

    //     $counts = collect($statuses)->map(function ($status) use ($filter) {
    //         $query = Absensi::where('status', $status);

    //         if ($filter === 'today') {
    //             $query->whereDate('tgl_masuk', Carbon::today());
    //         } elseif ($filter === 'month') {
    //             $query->whereMonth('tgl_masuk', Carbon::now()->month)
    //                 ->whereYear('tgl_masuk', Carbon::now()->year);
    //         }

    //         return $query->count();
    //     });

    //     $deskripsi = collect($labels)->zip($counts)->map(function ($item) {
    //         return "{$item[0]} {$item[1]} Orang";
    //     })->implode(' | ');

    //     return [
    //         'datasets' => [
    //             [
    //                 'label' => 'Jumlah',
    //                 'data' => $counts->toArray(),
    //                 'backgroundColor' => $colors,
    //             ],
    //         ],
    //         'labels' => $labels,
    //         'keterangan' => $deskripsi,

    //     ];
    // }

    protected function getType(): string
    {
        return 'bar';
    }
}
