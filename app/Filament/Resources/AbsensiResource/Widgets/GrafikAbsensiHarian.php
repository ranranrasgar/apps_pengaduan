<?php

namespace App\Filament\Resources\AbsensiResource\Widgets;

use App\Models\Absensi;
use Filament\Widgets\ChartWidget;
use Illuminate\Support\Facades\DB;
use Filament\Forms\Components\Select;

class GrafikAbsensiHarian extends ChartWidget
{
    protected static ?string $heading = 'Analisis Absensi Harian';
    protected static ?int $sort = 1;

    // Ukuran chart
    protected static ?string $maxHeight = '400px';
    protected static ?string $maxWidth = 'full';

    // Reactive form
    protected function getFormSchema(): array
    {
        return [
            Select::make('filter')
                ->label('Filter Waktu')
                ->options([
                    'harian' => 'Hari Ini',
                    'mingguan' => 'Minggu Ini',
                    'bulanan' => 'Bulan Ini',
                    'tahunan' => 'Tahun Ini',
                ])
                ->default('bulanan')
                ->reactive(),

            Select::make('chartType')
                ->label('Jenis Grafik')
                ->options([
                    'bar' => 'Bar',
                    'line' => 'Line',
                ])
                ->default('bar')
                ->reactive(),
        ];
    }

    // Jenis grafik (bar, line)
    protected function getType(): string
    {
        return $this->filter['chartType'] ?? 'bar';
    }

    // Ambil data
    protected function getData(): array
    {
        $filter = $this->filter;

        $query = Absensi::query();

        if ($filter === 'harian') {
            $start = now()->startOfDay();
            $end = now()->endOfDay();
        } elseif ($filter === 'mingguan') {
            $start = now()->startOfWeek();
            $end = now()->endOfWeek();
        } elseif ($filter === 'bulanan') {
            $start = now()->startOfMonth();
            $end = now()->endOfMonth();
        } elseif ($filter === 'tahunan') {
            $start = now()->startOfYear();
            $end = now()->endOfYear();
        } else {
            $start = now()->subYear();
            $end = now();
        }

        $data = $query->whereBetween('tgl_masuk', [$start, $end])
            ->selectRaw('DATE(tgl_masuk) as tanggal, status, COUNT(*) as jumlah')
            ->groupBy('tanggal', 'status')
            ->orderBy('tanggal')
            ->get();

        $statuses = ['h' => 'Hadir', 's' => 'Sakit', 'i' => 'Izin', 'a' => 'Alfa', 'c' => 'Cuti', 'o' => 'Off', 'k' => 'Induksi'];
        $colors = ['h' => '#16a34a', 's' => '#facc15', 'i' => '#3b82f6', 'a' => '#ef4444', 'c' => '#facc15', 'o' => '#a3a3a3', 'k' => '#8b5cf6'];
        $allDates = $data->pluck('tanggal')->unique()->sort()->values()->all();

        // Hitung total per status
        $totalPerStatus = $data->groupBy('status')->map(function ($rows) {
            return $rows->sum('jumlah');
        });

        $datasets = [];
        foreach ($statuses as $key => $label) {
            $jumlahOrang = $totalPerStatus[$key] ?? 0;
            if ($jumlahOrang === 0) {
                continue; // Tidak tampilkan jika tidak ada data
            }

            $datasets[] = [
                'label' => $label . ' (' . $jumlahOrang . ')',
                'backgroundColor' => $colors[$key],
                'data' => collect($allDates)->map(function ($tanggal) use ($data, $key) {
                    return $data
                        ->firstWhere(fn($row) => $row->tanggal === $tanggal && $row->status === $key)
                        ->jumlah ?? 0;
                })->toArray(),
            ];
        }

        return [
            'labels' => $allDates,
            'datasets' => $datasets,
        ];
    }

    // protected function getData(): array
    // {
    //     $filter = $this->filter;

    //     $query = Absensi::query();

    //     if ($filter === 'harian') {
    //         $start = now()->startOfDay();
    //         $end = now()->endOfDay();
    //     } elseif ($filter === 'mingguan') {
    //         $start = now()->startOfWeek();
    //         $end = now()->endOfWeek();
    //     } elseif ($filter === 'bulanan') {
    //         $start = now()->startOfMonth();
    //         $end = now()->endOfMonth();
    //     } elseif ($filter === 'tahunan') {
    //         $start = now()->startOfYear();
    //         $end = now()->endOfYear();
    //     } else {
    //         $start = now()->subYear();
    //         $end = now();
    //     }

    //     $data = $query->whereBetween('tgl_masuk', [$start, $end])
    //         ->selectRaw('DATE(tgl_masuk) as tanggal, status, COUNT(*) as jumlah')
    //         ->groupBy('tanggal', 'status')
    //         ->orderBy('tanggal')
    //         ->get();

    //     $statuses = ['h' => 'Hadir', 's' => 'Sakit', 'i' => 'Izin', 'a' => 'Alfa', 'c' => 'Cuti', 'o' => 'Off', 'k' => 'Induksi'];
    //     $colors = ['h' => '#16a34a', 's' => '#facc15', 'i' => '#3b82f6', 'a' => '#ef4444', 'c' => '#facc15', 'o' => '#a3a3a3', 'k' => '#8b5cf6'];
    //     $allDates = $data->pluck('tanggal')->unique()->sort()->values()->all();

    //     $datasets = [];
    //     foreach ($statuses as $key => $label) {
    //         $datasets[] = [
    //             'label' => $label,
    //             'backgroundColor' => $colors[$key],
    //             'data' => collect($allDates)->map(function ($tanggal) use ($data, $key) {
    //                 return $data
    //                     ->firstWhere(fn($row) => $row->tanggal === $tanggal && $row->status === $key)
    //                     ->jumlah ?? 0;
    //             })->toArray(),
    //         ];
    //     }

    //     return [
    //         'labels' => $allDates,
    //         'datasets' => $datasets,
    //     ];
    // }
}
