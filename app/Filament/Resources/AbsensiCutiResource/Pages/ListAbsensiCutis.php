<?php

namespace App\Filament\Resources\AbsensiCutiResource\Pages;

use App\Filament\Resources\AbsensiCutiResource;
use Filament\Actions;
use Filament\Resources\Pages\ListRecords;

class ListAbsensiCutis extends ListRecords
{
    protected static string $resource = AbsensiCutiResource::class;

    protected function getHeaderActions(): array
    {
        return [
            Actions\CreateAction::make(),
        ];
    }
}
