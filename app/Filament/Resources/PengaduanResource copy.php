<?php

namespace App\Filament\Resources;

use Filament\Forms;
use Filament\Tables;
use App\Models\Kantor;
use Filament\Forms\Form;
use App\Models\Pengaduan;
use Filament\Tables\Table;
use Illuminate\Support\Str;
use Filament\Facades\Filament;
use Filament\Actions\EditAction;
use Filament\Infolists\Infolist;
use Filament\Resources\Resource;
use Filament\Tables\Filters\Filter;
use Illuminate\Support\Facades\Hash;
use Filament\Forms\Components\Select;
use Filament\Forms\Components\Repeater;
use Filament\Forms\Components\Textarea;
use Filament\Tables\Columns\TextColumn;
use Filament\Tables\Columns\ViewColumn;
use Filament\Forms\Components\TextInput;
use Filament\Infolists\Components\Group;
use Filament\Notifications\Notification;
use Filament\Tables\Columns\ImageColumn;
use Filament\Forms\Components\DatePicker;
use Filament\Forms\Components\FileUpload;
use Filament\Tables\Filters\SelectFilter;
use Filament\Tables\Enums\ActionsPosition;
use Filament\Infolists\Components\ViewEntry;
use Filament\Forms\Components\DateTimePicker;
use Illuminate\Validation\ValidationException;
use App\Filament\Resources\PengaduanResource\Pages;

class PengaduanResource extends Resource
{
    protected static ?string $model = Pengaduan::class;

    // protected static ?string $navigationIcon = 'heroicon-o-clipboard-document-list';
    // protected static ?string $navigationLabel = 'Pelaporan';

    protected static ?string $slug = 'data-pelaporan';
    protected static ?string $pluralModelLabel = 'Data Pelaporan';

    // protected static ?int $navigationShort = 21;
    // public static function shouldRegisterNavigation(): bool
    // {
    //     return Filament::auth()->user()?->can('view_pengaduan');
    // }
    public static function form(Form $form): Form
    {
        return $form
            ->schema([
                DateTimePicker::make('tgl_pengaduan')
                    ->default(now())
                    ->required(),
                // ->disabled(),
                TextInput::make('no_pengaduan')
                    ->default(function () {
                        $tanggal = now()->format('dmY'); // Misalnya 09072025
                        $count = \App\Models\Pengaduan::whereDate('created_at', now())->count() + 1;
                        $nomorUrut = str_pad($count, 4, '0', STR_PAD_LEFT); // jadi 0001, 0002, dst
                        return 'P-' . $tanggal . '-' . $nomorUrut;
                    })
                    ->disabled()
                    ->required(),

                // TextInput::make('judul')
                //     ->required(),


                TextInput::make('judul')
                    // bikin 1 column
                    ->required(),
                Select::make('id_jns_pengaduan')
                    ->relationship('jenis_pengaduan', 'nama')
                    ->required(),

                Textarea::make('deskripsi')
                    ->required(),
                // bikin 1 column
                // ->columnSpanFull(),
                TextInput::make('lokasi')
                    ->required(),
                Select::make('id_karyawan')
                    ->relationship('karyawan', 'nama')
                    ->label('Pelapor')
                    ->searchable()
                    ->required(),
                //Status
                Select::make('status')
                    ->options([
                        'baru' => 'Baru',
                        'proses' => 'Proses',
                        'selesai' => 'Selesai',
                    ])
                    ->default('baru')
                    ->required(),


                // TextInput::make('latitude')->reactive()->required(),
                // TextInput::make('longitude')->reactive()->required(),

                // View::make('components.auto-location')
                //     ->columnSpanFull(),

                // View::make('components.map-picker')
                //     ->label('Klik Didieu'),

                // Repeater::make('relasifoto')
                //     ->label('Foto Terkait Laporan')
                //     ->relationship('relasifoto')
                //     ->maxItems(3)
                //     ->defaultItems(0) // default kosong
                //     ->schema([
                //         TextInput::make('keterangan'),
                //         FileUpload::make('foto')
                //             ->image()
                //             ->disk('public')
                //             ->directory('pengaduan_fotos')
                //             ->acceptedFileTypes(['image/jpeg', 'image/jpg', 'image/png'])
                //             ->nullable(),
                //     ])



            ]);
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
                ViewColumn::make('relasifoto')
                    ->label('Foto')
                    ->view('components.pengaduan-thumbnail'),
                // ImageColumn::make('relasifoto.foto')
                //     ->label('Foto')
                //     ->height(50)
                //     ->width(50)
                //     ->rounded(),
                // TextColumn::make('tgl_pengaduan')
                //     ->label('Tanggal')
                //     ->html() // Aktifkan HTML
                //     ->description(fn($record) => '<span class="text-xs text-gray-500">No: ' . e($record->no_pengaduan) . '</span>'),
                // ->wrap(),
                TextColumn::make('tgl_pengaduan')
                    ->label('Tanggal')
                    ->searchable()
                    ->sortable()
                    ->html() // Ini penting untuk render HTML
                    ->formatStateUsing(fn($record) => "
        <div>
            <div>{$record->tgl_pengaduan}</div>
            <div style='font-size: 11px; color: #666;'>No: {$record->no_pengaduan}</div>
        </div>
    "),
                // TextColumn::make('karyawan.kantor.nama')
                //     ->searchable()
                //     ->label('Under'),
                // TextColumn::make('judul'),
                // TextColumn::make('deskripsi')
                //     ->searchable()
                //     ->limit(50),
                TextColumn::make('jenis_pengaduan.nama')
                    ->label(false)

                    ->searchable()
                    ->html()
                    ->tooltip(fn($state) => $state) // Menampilkan nama asli di tooltip

                    ->formatStateUsing(function ($state) {
                        if ($state === 'Kondisi Tidak Aman') {
                            return '<span style="color: red;">⚠️</span>';
                        }

                        if ($state === 'Tindakan Tidak Aman') {
                            return '<span style="color: orange;">🚧</span>';
                        }

                        return e($state); // fallback jika ada nama jenis lain
                    }),
                TextColumn::make('deskripsi')
                    ->label('Deskripsi')
                    ->searchable()
                    ->sortable()
                    ->html()
                    ->formatStateUsing(fn($record) => "
        <div>
            <div>" . e($record->judul) . "</div>
            <div style='font-size: 11px; color: #666;'>" . e(Str::limit($record->deskripsi, 50)) . "</div>
        </div>
    "),
                TextColumn::make('karyawan')
                    ->label('Pelapor')
                    ->searchable()
                    ->sortable()
                    ->html()
                    ->formatStateUsing(fn($record) => "
        <div>
            <div>" . e($record->karyawan->nama) . "</div>
            <div style='font-size: 11px; color: #666;'>" . e(Str::limit($record->karyawan->kantor->nama, 50)) . "</div>
        </div>
    "),

                TextColumn::make('lokasi')
                    ->searchable(),

                TextColumn::make('karyawan.nrp')
                    ->label('NRP')
                    ->searchable(),


                // TextColumn::make('latitude')
                //     ->label('Maps') // kosongkan label
                //     ->url(fn($record) => "https://www.google.com/maps?q={$record->latitude},{$record->longitude}")
                //     ->openUrlInNewTab()
                //     ->icon('heroicon-o-map-pin')
                //     ->tooltip('Lihat di Google Maps'),
            ])
            ->filters([
                // Pencarian ebrdasarkan no pengaduan
                Filter::make('no_pengaduan')
                    ->label('No Pengaduan')
                    ->form([
                        TextInput::make('no_pengaduan')
                            ->label('No Pengaduan'),
                    ])
                    ->query(function ($query, $data) {
                        if ($data['no_pengaduan']) {
                            $query->where('no_pengaduan', 'like', '%' . $data['no_pengaduan'] . '%');
                        }
                    }),
                // Filter Periode Tanggal
                Filter::make('periode')
                    ->label('Periode Tanggal Laporan')
                    ->form([
                        DatePicker::make('start_date')
                            ->label('Tanggal Awal'),
                        DatePicker::make('end_date')
                            ->label('Tanggal Akhir'),
                    ])
                    ->query(function ($query, array $data) {
                        if ($data['start_date'] && $data['end_date']) {
                            $query->whereBetween('tgl_pengaduan', [$data['start_date'], $data['end_date']]);
                        }
                    }),

                // Filter Kota (dari kantor)
                SelectFilter::make('kota')
                    ->label('Kota')
                    ->options(fn() => \App\Models\Kantor::pluck('kota', 'kota')->unique()->toArray())
                    ->query(function ($query, $data) {
                        if ($data['value']) {
                            $query->whereHas(
                                'karyawan.kantor',
                                fn($q) =>
                                $q->where('kota', $data['value'])
                            );
                        }
                    }),

                // Filter Kantor
                Tables\Filters\SelectFilter::make('kantor')
                    ->label('Kantor')
                    ->options(fn() => \App\Models\Kantor::pluck('nama', 'nama')->toArray())
                    ->query(function ($query, $data) {
                        if ($data['value']) {
                            $query->whereHas(
                                'karyawan.kantor',
                                fn($q) =>
                                $q->where('nama', $data['value'])
                            );
                        }
                    }),
                // slider status (baru, proses, selesai)
                Tables\Filters\SelectFilter::make('status')
                    ->label('Status')
                    ->options([
                        'baru' => 'Baru',
                        'proses' => 'Proses',
                        'selesai' => 'Selesai',
                    ])
                    ->query(function ($query, $data) {
                        if ($data['value']) {
                            $query->where('status', $data['value']);
                        }
                    }),
                // Filter Nama Karyawan
                Tables\Filters\SelectFilter::make('karyawan')
                    ->label('Nama Karyawan')
                    ->options(fn() => \App\Models\Karyawan::pluck('nama', 'nama')->toArray())
                    ->query(function ($query, $data) {
                        if ($data['value']) {
                            $query->whereHas(
                                'karyawan',
                                fn($q) =>
                                $q->where('nama', $data['value'])
                            );
                        }
                    }),

                // Filter Jenis Pengaduan
                Tables\Filters\SelectFilter::make('jenis_pengaduan')
                    ->label('Jenis Pengaduan')
                    ->options(fn() => \App\Models\PengaduanJenis::pluck('nama', 'nama')->toArray())
                    ->query(function ($query, $data) {
                        if ($data['value']) {
                            $query->whereHas(
                                'jenis_pengaduan',
                                fn($q) =>
                                $q->where('nama', $data['value'])
                            );
                        }
                    }),
            ])


            ->actions([
                Tables\Actions\EditAction::make()
                    ->label(false),

                Tables\Actions\Action::make('ubah_status')
                    ->tooltip(fn($record) => match ($record->status) {
                        'Baru' => 'Status baru: menunggu proses',
                        'Proses' => 'Sedang dalam proses',
                        'Selesai' => 'Sudah diselesaikan',
                        default => 'Status tidak diketahui',
                    })
                    ->label(false)
                    ->visible(fn() => in_array(Filament::auth()->user()->getRoleNames()->first(), ['super_admin', 'Admin']))
                    // ->form([
                    //     Forms\Components\TextInput::make('password')
                    //         ->label('Konfirmasi Password')
                    //         ->password()
                    //         ->required(),
                    // ])
                    ->action(function ($record) {
                        // Logika rotasi status

                        $record->is_active = 1;
                        $record->status = match ($record->status) {
                            'Baru' => 'Proses',
                            'Proses' => 'Selesai',
                            default => 'Baru',
                        };

                        $record->save();

                        Notification::make()
                            ->title("Status diubah menjadi: {$record->status}")
                            ->success()
                            ->send();
                    })
                    ->icon('heroicon-m-arrow-path')
                    ->color(fn($record) => match ($record->status) {
                        'Baru' => 'warning',
                        'Proses' => 'danger',
                        'Selesai' => 'success',
                        default => 'gray',
                    }),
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

    protected function getListeners(): array
    {
        return [
            'setLocation',
        ];
    }


    public static function getPages(): array
    {
        return [
            'index' => Pages\ListPengaduans::route('/'),
            'create' => Pages\CreatePengaduan::route('/create'),
            'edit' => Pages\EditPengaduan::route('/{record}/edit'),
        ];
    }

    public static function mutateFormDataBeforeCreate(array $data): array
    {
        if (isset($data['relasifoto'])) {
            $data['relasifoto'] = collect($data['relasifoto'])
                ->filter(fn($item) => !empty($item['foto']))
                ->values()
                ->toArray();

            // Jika tidak ada foto tersisa, hapus relasifoto
            if (count($data['relasifoto']) === 0) {
                unset($data['relasifoto']);
            }
        }

        return $data;
    }

    public static function mutateFormDataBeforeSave(array $data): array
    {
        if (isset($data['relasifoto'])) {
            $data['relasifoto'] = collect($data['relasifoto'])
                ->filter(fn($item) => !empty($item['foto']))
                ->values()
                ->toArray();

            // Jika tidak ada foto tersisa, hapus relasifoto
            if (count($data['relasifoto']) === 0) {
                unset($data['relasifoto']);
            }
        }
        return $data;
    }

    // public static function canViewAny(): bool
    // {
    //     return Filament::auth()->user()?->can('view_pengaduan');
    // }

    // public static function canCreate(): bool
    // {
    //     return Filament::auth()->user()?->can('create_pengaduan');
    // }

    // public static function canEdit(?Model $record = null): bool
    // {
    //     return Filament::auth()->user()?->can('update_pengaduan') ?? false;
    // }

    // public static function canDelete(?Model $record = null): bool
    // {
    //     return Filament::auth()->user()?->can('delete_pengaduan') ?? false;
    // }
}
