<?php

namespace App\Filament\Resources\HimbauanResource\Pages;

use App\Filament\Resources\HimbauanResource;
use Filament\Actions;
use Filament\Resources\Pages\EditRecord;

class EditHimbauan extends EditRecord
{
    protected static string $resource = HimbauanResource::class;

    protected function getHeaderActions(): array
    {
        return [
            Actions\DeleteAction::make(),
        ];
    }

    public function getRedirectUrl(): string
    {
        return $this->getResource()::getUrl('index');
    }
}
