<?php

namespace App\Filament\Resources;

use Filament\Forms;
use App\Models\User;
use Filament\Tables;
use Filament\Forms\Form;
use Filament\Pages\Page;
use Filament\Tables\Table;
use Filament\Facades\Filament;
use Filament\Resources\Resource;
use Filament\Forms\Components\Card;
use Filament\Forms\Components\Grid;
use Illuminate\Support\Facades\Hash;
use Filament\Forms\Components\Select;
use Filament\Tables\Columns\TextColumn;
use Filament\Forms\Components\TextInput;
use Filament\Tables\Columns\ImageColumn;
use Filament\Forms\Components\FileUpload;
use Illuminate\Database\Eloquent\Builder;
use App\Filament\Resources\UserResource\Pages;
use Illuminate\Database\Eloquent\SoftDeletingScope;
use App\Filament\Resources\UserResource\Pages\CreateUser;
use App\Filament\Resources\UserResource\RelationManagers;

class UserResource extends Resource
{
    protected static ?string $model = User::class;

    // protected static ?string $navigationIcon = 'heroicon-o-user-circle';
    // protected static ?string $navigationLabel = 'Users';
    // protected static ?string $navigationGroup = 'User';
    // protected static ?int $navigationShort = 42;

    protected static ?string $pluralModelLabel = 'Data User';


    // If current user is not super_admin, filter out super_admin users
    public static function getEloquentQuery(): Builder
    {
        $query = parent::getEloquentQuery();

        $user = Filament::auth()->user();

        if ($user && ! $user->hasRole('super_admin')) {
            $query->whereDoesntHave('roles', function (Builder $query) {
                $query->where('name', 'super_admin');
            });
        }

        return $query;
    }
    // public static function getEloquentQuery(): Builder
    // {
    //     $query = parent::getEloquentQuery();
    //     if (!auth()->user()->hasRole('super_admin')) {
    //         $query->whereDoesntHave('roles', function ($query) {
    //             $query->where('name', 'super_admin');
    //         });
    //     }

    //     return $query;
    // }

    // public static function getEloquentQuery(): Builder
    // {
    //     return parent::getEloquentQuery()
    //         ->whereDoesntHave('roles', function ($query) {
    //             $query->where('name', 'super_admin');
    //         });
    // }

    public static function form(Form $form): Form
    {
        return $form
            ->schema([
                Grid::make()
                    ->columns([
                        'md' => 2,
                        'lg' => 3,
                        'xl' => 3,
                    ])
                    ->schema([

                        // BAGIAN KIRI - IDENTITAS & ROLE
                        Card::make([
                            TextInput::make('name')
                                ->label('Nama')
                                ->required(),

                            TextInput::make('email')
                                ->label('Email')
                                ->email()
                                ->required(),

                            TextInput::make('password')
                                ->password()
                                ->label('Password')
                                // hanya hash kalau diisi
                                ->dehydrateStateUsing(fn($state) => filled($state) ? Hash::make($state) : null)
                                // tidak disimpan ke DB kalau kosong
                                ->dehydrated(fn($state) => filled($state))
                                // hanya required di halaman Create
                                ->required(fn(Page $livewire) => $livewire instanceof \App\Filament\Resources\UserResource\Pages\CreateUser)
                                ->rules(['nullable', 'min:8'])
                                ->same('password_confirmation')
                                ->live(),


                            TextInput::make('password_confirmation')
                                ->password()
                                ->label('Konfirmasi Password')
                                ->visible(fn($get) => filled($get('password')))
                                ->required(fn($get) => filled($get('password')))
                                ->dehydrated(false),
                            Select::make('roles')
                                ->label('Role')
                                ->relationship('roles', 'name')
                                ->multiple()
                                ->preload()
                                ->required(),
                        ])
                            ->columns(2)
                            ->columnSpan(2), // kiri

                        // BAGIAN KANAN - FOTO
                        Card::make([

                            FileUpload::make('photo')
                                ->label('Foto Profil')
                                ->image()
                                ->disk('public')
                                ->directory('user-photos')
                                ->imagePreviewHeight('350')
                                ->panelAspectRatio('1:1')
                                ->panelLayout('integrated'),
                        ])
                            ->columnSpan(1), // kanan
                    ]),
            ]);
    }

    // public static function form(Form $form): Form
    // {
    //     return $form
    //         ->schema([


    //             TextInput::make('name')->label('Name')->required(),
    //             TextInput::make('email')->label('Email')->email()->required(),

    //             Select::make('roles')
    //                 ->label('Role')
    //                 ->relationship('roles', 'name')
    //                 ->multiple()
    //                 ->preload()
    //                 ->required(),

    //             // tambahkan field password jika membuat user baru
    //             TextInput::make('password')
    //                 ->password()
    //                 ->label('Password')
    //                 ->dehydrateStateUsing(fn($state) => filled($state) ? Hash::make($state) : null)
    //                 ->required(fn(Page $livewire) => $livewire instanceof CreateUser)
    //                 ->rules(['nullable', 'min:8'])
    //                 ->same('password_confirmation')
    //                 ->live(), // Agar konfirmasi bisa divalidasi live saat mengetik

    //             TextInput::make('password_confirmation')
    //                 ->password()
    //                 ->label('Konfirmasi Password')
    //                 ->visible(fn($get) => filled($get('password')))
    //                 ->required(fn($get) => filled($get('password')))
    //                 ->dehydrated(false), // Jangan kirim ke model

    //             FileUpload::make('photo')
    //                 ->label('Foto Profil')
    //                 ->image()
    //                 ->imagePreviewHeight('100')
    //                 ->directory('user-photos') // folder penyimpanan di storage
    //                 ->visibility('public')
    //                 ->previewable(),
    //         ]);
    // }

    public static function table(Table $table): Table
    {
        return $table
            ->columns([
                TextColumn::make('name'),
                TextColumn::make('email'),

                Tables\Columns\TextColumn::make('name')->searchable(),
                Tables\Columns\TextColumn::make('email')->searchable(),
                Tables\Columns\TextColumn::make('roles.name')->label('Role'),
                ImageColumn::make('photo')
                    ->label('Foto')
                    ->circular()
                    ->height(40)
                    ->defaultImageUrl(asset('/storage/karyawan_fotos/no_image.jpg')),
            ])
            ->filters([
                //
            ])
            ->actions([
                Tables\Actions\EditAction::make(),
            ])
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
            'index' => Pages\ListUsers::route('/'),
            'create' => Pages\CreateUser::route('/create'),
            'edit' => Pages\EditUser::route('/{record}/edit'),
        ];
    }
}
