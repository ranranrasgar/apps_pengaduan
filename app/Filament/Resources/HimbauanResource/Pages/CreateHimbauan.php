<?php

namespace App\Filament\Resources\HimbauanResource\Pages;

use App\Filament\Resources\HimbauanResource;
use Filament\Actions;
use Filament\Resources\Pages\CreateRecord;

class CreateHimbauan extends CreateRecord
{
    protected static string $resource = HimbauanResource::class;

    public function getRedirectUrl(): string
    {
        return $this->getResource()::getUrl('index');
    }
}
