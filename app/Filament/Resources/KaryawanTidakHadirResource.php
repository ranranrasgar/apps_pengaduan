<?php

namespace App\Filament\Resources;

use Filament\Forms;
use Filament\Tables;
use App\Models\Karyawan;
use Filament\Forms\Form;
use Filament\Tables\Table;
use Filament\Resources\Resource;
use App\Models\KaryawanTidakHadir;
use Filament\Tables\Filters\Filter;
use Filament\Tables\Columns\TextColumn;
use Filament\Forms\Components\DatePicker;
use Filament\Tables\Filters\SelectFilter;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\SoftDeletingScope;
use App\Filament\Resources\KaryawanTidakHadirResource\Pages;
use App\Filament\Resources\KaryawanTidakHadirResource\RelationManagers;

class KaryawanTidakHadirResource extends Resource
{
    protected static ?string $model = Karyawan::class;

    protected static ?string $navigationIcon = 'heroicon-o-rectangle-stack';
    protected static ?string $slug = 'karyawan-tidak-absen';
    protected static ?string $pluralModelLabel = 'Karyawan Tidak Absen';
    public static function getEloquentQuery(): Builder
    {
        // Ganti tanggal di bawah sesuai kebutuhan (bisa dynamic via filter juga)
        $tanggal = now()->format('Y-m-d');

        return Karyawan::whereDoesntHave('absensi', function ($query) use ($tanggal) {
            $query->whereDate('tgl_masuk', $tanggal);
        });
    }


    public static function table(Table $table): Table
    {
        return $table
            ->recordUrl(null)
            ->columns([
                TextColumn::make('id')
                    ->label('No')
                    ->width(10)
                    ->rowIndex(), // Nomor urut otomatis
                TextColumn::make('nrp')->label('NRP')
                    ->sortable()
                    ->searchable(),
                TextColumn::make('nama')->label('Nama')
                    ->sortable()
                    ->searchable(),
                TextColumn::make('no_hp')->label('No HP')
                    ->sortable()
                    ->searchable(),
                // Nama kantor
                TextColumn::make('kantor.nama')->label('Under')
                    ->sortable()
                    ->searchable(),
                // Jabatan
                TextColumn::make('jabatan.nama')->label('Jabatan')
                    ->sortable()
                    ->searchable(),
                // lokasi kerja
                TextColumn::make('lokasi_kerja')->label('Lokasi Kerja')
                    ->sortable()
                    ->searchable(),
                // Tanggal masuk
                TextColumn::make('tanggal_masuk')
                    ->label('Tgl Masuk'),

                // jumlahkan tidak bernah absen
                // TextColumn::make('absensi_count')
                //     ->label('Tidak Hadir')
                //     ->counts('absensi')
                //     ->sortable()
                //     ->toggleable(),
            ])
            ->filters([
                // under
                // SelectFilter::make('kantor_id')
                //     ->label('Under')
                //     ->relationship('kantor', 'nama')
                //     ->searchable()
                //     ->placeholder('Semua Kantor'),
                // under
                Tables\Filters\SelectFilter::make('id_kantor')
                    ->label('Under')
                    ->options(function () {
                        return \App\Models\Kantor::query()
                            ->pluck('nama', 'nama')
                            ->toArray();
                    })
                    ->attribute('nama')  // ⬅️ Penting agar $value terisi
                    ->query(function ($query, $data) {
                        if ($data['value']) {
                            $query->whereHas('kantor', function ($q) use ($data) {
                                $q->where('nama', $data['value']);
                            });
                        }
                    }),

                // jabatan
                Tables\Filters\SelectFilter::make('id_jabatan')
                    ->label('Jabatan')
                    ->options(function () {
                        return \App\Models\Jabatan::query()
                            ->pluck('nama', 'nama')
                            ->toArray();
                    })
                    ->attribute('nama')  // ⬅️ Penting agar $value terisi
                    ->query(function ($query, $data) {
                        if ($data['value']) {
                            $query->whereHas('jabatan', function ($q) use ($data) {
                                $q->where('nama', $data['value']);
                            });
                        }
                    }),
                // lokasi kerja baca dari tabel karyawan
                Tables\Filters\SelectFilter::make('lokasi_kerja')
                    ->label('Lokasi Kerja')
                    ->options(function () {
                        return Karyawan::query()
                            ->pluck('lokasi_kerja', 'lokasi_kerja')
                            ->toArray();
                    })
                    ->searchable()
                    ->query(function ($query, $data) {
                        if ($data['value']) {
                            $query->where('lokasi_kerja', $data['value']);
                        }
                    }),


                // periode pabe beenween
                Filter::make('periode')
                    ->label('Periode Tidak Absen')
                    ->form([
                        DatePicker::make('start_date')->label('Tanggal Awal'),
                        DatePicker::make('end_date')->label('Tanggal Akhir'),
                    ])
                    ->query(function ($query, array $data) {
                        if ($data['start_date'] && $data['end_date']) {
                            $query->whereNotIn('id', function ($sub) use ($data) {
                                $sub->select('id_karyawan')
                                    ->from('absensi')
                                    ->whereRaw('DATE(tgl_masuk) BETWEEN ? AND ?', [
                                        $data['start_date'],
                                        $data['end_date'],
                                    ]);
                            });
                        }
                    }),

            ])
            ->actions([
                //  Tables\Actions\EditAction::make(),
            ])
            ->bulkActions([
                //
            ]);
    }
    // public static function shouldRegisterNavigation(): bool
    // {
    //     return true;
    // }
    public static function getRelations(): array
    {
        return [
            //
        ];
    }

    public static function getPages(): array
    {
        return [
            'index' => Pages\ListKaryawanTidakHadirs::route('/'),
            'create' => Pages\CreateKaryawanTidakHadir::route('/create'),
            'edit' => Pages\EditKaryawanTidakHadir::route('/{record}/edit'),
        ];
    }
}
