<?php

namespace App\Filament\Resources\AbsensiCutiResource\Pages;

use App\Filament\Resources\AbsensiCutiResource;
use Filament\Actions;
use Filament\Resources\Pages\CreateRecord;

class CreateAbsensiCuti extends CreateRecord
{
    protected static string $resource = AbsensiCutiResource::class;

    public function getRedirectUrl(): string
    {
        return $this->getResource()::getUrl('index');
    }
}
