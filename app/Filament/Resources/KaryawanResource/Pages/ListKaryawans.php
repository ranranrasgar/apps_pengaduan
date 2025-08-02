<?php

namespace App\Filament\Resources\KaryawanResource\Pages;

use Filament\Actions;
use Filament\Actions\Action;
use Filament\Resources\Pages\ListRecords;
use App\Filament\Resources\KaryawanResource;

class ListKaryawans extends ListRecords
{
    protected static string $resource = KaryawanResource::class;

    protected function getHeaderActions(): array
    {
        return [
            Actions\CreateAction::make(),

            Action::make('export_all')
                ->label('Export PDF')
                ->icon('heroicon-o-arrow-down-tray')
                ->requiresConfirmation()
                ->modalHeading('Yakin ingin export data absensi?')
                ->modalDescription('Data yang diexport akan berdasarkan filter periode dan status yang dipilih.')
                ->modalSubmitActionLabel('Ya')
                ->modalCancelActionLabel('Tidak')
                ->action(function (array $data, \Livewire\Component $livewire) {
                    // Ambil semua data yang difilter (bukan dari getTableFilters)
                    $filteredData = $livewire->getFilteredTableQuery()->get();

                    // Simpan ke session (sementara) untuk dibaca di route export
                    session(['export_karyawan' => $filteredData->pluck('id')->toArray()]);

                    return redirect()->route('karyawan.export-pdf');
                }),


            Action::make('export_excel')
                ->label('Export Excel')
                ->icon('heroicon-o-document-text')
                ->requiresConfirmation()
                ->modalHeading('Yakin ingin export data karyawan ke Excel?')
                ->modalDescription('Data yang diexport akan berdasarkan filter periode dan status yang dipilih.')
                ->modalSubmitActionLabel('Ya')
                ->modalCancelActionLabel('Tidak')
                ->action(function (array $data, \Livewire\Component $livewire) {
                    $filteredData = $livewire->getFilteredTableQuery()->get();

                    session(['export_karyawan' => $filteredData->pluck('id')->toArray()]);

                    return redirect()->route('karyawan.export-excel');
                }),


        ];
    }
}
