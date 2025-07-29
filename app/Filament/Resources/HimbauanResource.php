<?php

namespace App\Filament\Resources;

use Filament\Forms;
use Filament\Tables;
use App\Models\Kantor;
use App\Models\Himbauan;
use Filament\Forms\Form;
use Filament\Tables\Table;
use Filament\Facades\Filament;
use Filament\Resources\Resource;
use Filament\Tables\Columns\ToggleColumn;
use Filament\Tables\Filters\SelectFilter;
use Illuminate\Database\Eloquent\Builder;
use Filament\Tables\Enums\ActionsPosition;
use App\Filament\Resources\HimbauanResource\Pages;
use Illuminate\Database\Eloquent\SoftDeletingScope;
use App\Filament\Resources\HimbauanResource\RelationManagers;

class HimbauanResource extends Resource
{
    protected static ?string $model = Himbauan::class;

    protected static ?string $navigationIcon = 'heroicon-o-rectangle-stack';
    protected static ?string $slug = 'data-himbauan';
    protected static ?string $pluralModelLabel = 'Data Himbauan';

    // public static function shouldRegisterNavigation(): bool
    // {
    //     return Filament::auth()->user()?->can('view_himbauan');
    // }

    public static function form(Form $form): Form
    {
        return $form
            ->schema([

                Forms\Components\TextInput::make('judul')
                    ->required(),

                Forms\Components\Select::make('id_under')
                    ->label('Under')
                    ->relationship('under', 'nama')
                    ->required(),
                Forms\Components\Textarea::make('isi')
                    ->required()
                    ->rows(10),
                // ->extraAttributes([
                //     'style' => 'height: 200px;',
                // ]),
                Forms\Components\FileUpload::make('file')
                    ->directory('himbauan')
                    ->preserveFilenames()
                    ->nullable(),
                Forms\Components\Toggle::make('is_active')
                    ->label('Status')
                    ->default(true),
            ]);
    }

    public static function table(Table $table): Table
    {
        return $table
            ->recordUrl(null)
            ->columns([
                ToggleColumn::make('is_active')
                    ->label(false)
                    ->onColor('success')
                    ->offColor('danger'),
                Tables\Columns\ViewColumn::make('file')
                    ->label('File')
                    ->view('tables.columns.file-preview'),
                // Tables\Columns\ImageColumn::make('file')
                //     // ->circular()
                //     ->label(false)
                //     ->defaultImageUrl(asset('storage/himbauan/no_image.png')),

                Tables\Columns\TextColumn::make('under.nama')
                    ->label('Under')
                    ->searchable()
                    ->sortable(),


                Tables\Columns\TextColumn::make('judul')
                    ->searchable()
                    ->sortable(),
                Tables\Columns\TextColumn::make('isi')
                    ->limit(50)
                    ->searchable()
                    ->sortable()
                    ->tooltip(fn(Himbauan $record) => $record->isi),

                Tables\Columns\TextColumn::make('created_at')
                    ->label('Dibuat')
                    ->searchable()
                    ->sortable(),


            ])
            ->filters([
                // filter by under
                SelectFilter::make('id_under')
                    ->label('Under')
                    ->relationship('under', 'nama')
            ])
            ->actions([
                Tables\Actions\EditAction::make()
                    ->label(false),
            ])
            ->actionsPosition(ActionsPosition::BeforeColumns)
            ->bulkActions([
                Tables\Actions\BulkActionGroup::make([
                    Tables\Actions\DeleteBulkAction::make(),
                ]),
            ]);
    }

    public static function getRelations(): array
    {
        return [
            //
        ];
    }

    public static function getPages(): array
    {
        return [
            'index' => Pages\ListHimbauans::route('/'),
            'create' => Pages\CreateHimbauan::route('/create'),
            'edit' => Pages\EditHimbauan::route('/{record}/edit'),
        ];
    }
}
