<?php

namespace App\Filament\Resources\KaryawanTidakHadirResource\Pages;

use Filament\Actions;
use Filament\Actions\Action;
use Filament\Resources\Pages\ListRecords;
use App\Filament\Resources\KaryawanTidakHadirResource;

class ListKaryawanTidakHadirs extends ListRecords
{
    protected static string $resource = KaryawanTidakHadirResource::class;

    protected function getHeaderActions(): array
    {
        return [
            // Actions\CreateAction::make(),

            Action::make('export_all')
                ->label('Export PDF')
                ->icon('heroicon-o-arrow-down-tray')
                ->requiresConfirmation()
                ->modalHeading('Yakin ingin export data Karyawan tidak Absen?')
                ->modalDescription('Data yang diexport akan berdasarkan filter periode dan status yang dipilih.')
                ->modalSubmitActionLabel('Ya')
                ->modalCancelActionLabel('Tidak')
                ->action(function (array $data, \Livewire\Component $livewire) {
                    // Ambil semua data yang difilter (bukan dari getTableFilters)
                    // $filteredData = $livewire->getTableRecords(); // hasil Collection per halaman dari resource
                    // Ambil SEMUA data hasil filter (tanpa pagination)
                    $filteredData = $livewire->getFilteredTableQuery()->get();

                    // Simpan ke session (sementara) untuk dibaca di route export
                    session(['export_karyawan_tidak_hadir' => $filteredData->pluck('id')->toArray()]);

                    return redirect()->route('karyawan.export-pdf-tidak-absen');
                }),

            //->url(route('karyawan.export-pdf-tidak-absen')), // arahkan ke route export
        ];
    }
}
