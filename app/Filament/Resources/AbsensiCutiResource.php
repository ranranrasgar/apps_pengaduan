<?php

namespace App\Filament\Resources;

use Filament\Forms;
use Filament\Tables;
use Filament\Forms\Form;
use Filament\Tables\Table;
use App\Models\AbsensiCuti;
use Illuminate\Support\Carbon;
use Filament\Resources\Resource;
use Illuminate\Support\Facades\DB;
use Filament\Tables\Filters\Filter;
use Illuminate\Support\Facades\Auth;
use Filament\Forms\Components\Hidden;
use Filament\Forms\Components\Select;
use Filament\Forms\Components\Textarea;
use Filament\Forms\Components\DatePicker;
use App\Filament\Resources\AbsensiCutiResource\Pages;

class AbsensiCutiResource extends Resource
{
    protected static ?string $model = AbsensiCuti::class;

    protected static ?string $navigationIcon = 'heroicon-o-rectangle-stack';


    public static function form(Form $form): Form
    {
        return $form
            ->schema([
                // form menampilkan smeua inputan yg ada di model Absen

                Hidden::make('id_user')
                    ->default(fn() => Auth::id()),

                Select::make('id_karyawan')
                    ->relationship('karyawan', 'nama')
                    ->required()
                    ->visible()
                    ->searchable()
                    ->label('Karyawan')
                    ->placeholder('Pilih Karyawan'),

                Select::make('status')
                    ->options([
                        'c' => 'Cuti',
                        's' => 'Sakit',
                    ])
                    ->required()
                    ->visible()
                    ->preload()
                    ->searchable()
                    ->label('Status')
                    ->placeholder('Pilih Status'),

                DatePicker::make('tgl_mulai')
                    ->required()
                    ->label('Tanggal Mulai')
                    ->placeholder('Pilih Tanggal Mulai'),

                DatePicker::make('tgl_selesai')
                    ->required()
                    ->label('Tanggal Akhir')
                    ->placeholder('Pilih Tanggal Akhir'),

                Textarea::make('keterangan')
                    ->required()
                    ->visible()
                    ->label('Keterangan')
                    ->placeholder('Pilih Keterangan'),

            ]);
    }

    public static function table(Table $table): Table
    {
        return $table
            ->recordUrl(null)
            ->columns([
                Tables\Columns\TextColumn::make('karyawan.nama')
                    ->label('Nama Karyawan')
                    ->searchable()
                    ->sortable(),
                // status c = Cuti s= sakit
                Tables\Columns\TextColumn::make('status')
                    ->label('Status')
                    ->searchable()
                    ->sortable()
                    // color berdasarkan jenis status
                    ->badge()
                    ->color(fn($state) => $state == 'c' ? 'primary' : 'danger')
                    ->formatStateUsing(fn($state) => $state == 'c' ? 'Cuti' : 'Sakit'),
                Tables\Columns\TextColumn::make('tgl_mulai')
                    ->label('Dari tanggal')
                    ->searchable()
                    ->sortable(),
                Tables\Columns\TextColumn::make('tgl_selesai')
                    ->label('Sampai tanggal')
                    ->searchable()
                    ->sortable(),
                Tables\Columns\TextColumn::make('keterangan')
                    ->label('Keterangan')
                    ->searchable(),
                Tables\Columns\TextColumn::make('user.name')
                    ->label('Opr')
                    ->searchable(),
            ])
            ->filters([
                Tables\Filters\SelectFilter::make('status')
                    ->options([
                        'c' => 'Cuti',
                        's' => 'Sakit',
                    ])
                    ->label('Status')
                    ->placeholder('Pilih Status'),

                // 🔍 Filter Berdasarkan tanggal Mulai Cuti
                Filter::make('periode')
                    ->label('Tanggal Mulai')
                    ->form([
                        DatePicker::make('start_date')
                            ->label('Tanggal Awal')
                            ->default(Carbon::today()),

                        DatePicker::make('end_date')
                            ->label('Tanggal Akhir')
                            ->default(Carbon::today()),
                    ])
                    ->query(function ($query, array $data) {
                        if ($data['start_date'] && $data['end_date']) {
                            $query->whereBetween(DB::raw('DATE(tgl_mulai)'), [$data['start_date'], $data['end_date']]);
                        }
                    }),
                // 🔍 Filter Berdasarkan tanggal Mulai Cuti
                // Filter::make('periodeTglSelesai')
                //     ->label('Tanggal Selesai')
                //     ->form([
                //         DatePicker::make('start_date')
                //             ->label('Tanggal Awal')
                //             ->default(Carbon::today()),

                //         DatePicker::make('end_date')
                //             ->label('Tanggal Akhir')
                //             ->default(Carbon::today()),
                //     ])
                //     ->query(function ($query, array $data) {
                //         if ($data['start_date'] && $data['end_date']) {
                //             $query->whereBetween(DB::raw('DATE(tgl_selesai)'), [$data['start_date'], $data['end_date']]);
                //         }
                //     }),

            ])
            ->actions([
                Tables\Actions\EditAction::make()
                    ->label(false),
                Tables\Actions\DeleteAction::make()
                    ->label(false),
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
            'index' => Pages\ListAbsensiCutis::route('/'),
            'create' => Pages\CreateAbsensiCuti::route('/create'),
            'edit' => Pages\EditAbsensiCuti::route('/{record}/edit'),
        ];
    }
}
