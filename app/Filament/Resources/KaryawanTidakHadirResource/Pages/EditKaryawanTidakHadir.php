<?php

namespace App\Filament\Resources\KaryawanTidakHadirResource\Pages;

use App\Filament\Resources\KaryawanTidakHadirResource;
use Filament\Actions;
use Filament\Resources\Pages\EditRecord;

class EditKaryawanTidakHadir extends EditRecord
{
    protected static string $resource = KaryawanTidakHadirResource::class;

    protected function getHeaderActions(): array
    {
        return [
            Actions\DeleteAction::make(),
        ];
    }
}
