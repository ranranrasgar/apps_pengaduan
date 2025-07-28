<?php

namespace App\Filament\Resources\HimbauanResource\Pages;

use App\Filament\Resources\HimbauanResource;
use Filament\Actions;
use Filament\Resources\Pages\ListRecords;

class ListHimbauans extends ListRecords
{
    protected static string $resource = HimbauanResource::class;

    protected function getHeaderActions(): array
    {
        return [
            Actions\CreateAction::make(),
        ];
    }
}
