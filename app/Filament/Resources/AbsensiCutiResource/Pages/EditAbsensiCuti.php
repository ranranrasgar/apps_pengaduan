<?php

namespace App\Filament\Resources\AbsensiCutiResource\Pages;

use App\Filament\Resources\AbsensiCutiResource;
use Filament\Actions;
use Filament\Resources\Pages\EditRecord;

class EditAbsensiCuti extends EditRecord
{
    protected static string $resource = AbsensiCutiResource::class;
    public function getRedirectUrl(): string
    {
        return $this->getResource()::getUrl('index');
    }
    protected function getHeaderActions(): array
    {
        return [
            Actions\DeleteAction::make(),
        ];
    }
}
