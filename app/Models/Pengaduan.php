<?php

namespace App\Models;

use Illuminate\Support\Facades\DB;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\Storage;
use Illuminate\Database\Eloquent\Factories\HasFactory;

class Pengaduan extends Model
{
    use HasFactory;

    protected $table = 'pengaduan';

    // Kolom-kolom yang dapat diisi (mass assignment)
    protected $fillable = [
        'id_karyawan',
        'no_pengaduan',
        'tgl_pengaduan',
        'judul',
        'deskripsi',
        'lokasi',
        'id_jns_pengaduan',
        'status',
        'is_active',
    ];

    /**
     * Relasi ke model Karyawan
     */

    public function karyawan()
    {
        return $this->belongsTo(Karyawan::class, 'id_karyawan');
    }

    public function relasifoto()
    {
        return $this->hasMany(PengaduanFoto::class, 'id_pengaduan');
    }

    public function jenis_pengaduan()
    {
        return $this->belongsTo(PengaduanJenis::class, 'id_jns_pengaduan');
    }

    // Hapus foto di pengaduan_foto
    protected static function booted()
    {
        // Create nomor pengaduan

        static::creating(function ($pengaduan) {
            DB::transaction(function () use ($pengaduan) {
                $tanggal = now()->format('dmY');

                $latest = DB::table('pengaduan')
                    ->whereDate('created_at', now())
                    ->where('no_pengaduan', 'like', 'P-' . $tanggal . '-%')
                    ->orderByDesc('no_pengaduan')
                    ->sharedLock() // atau ->lockForUpdate()
                    ->first();

                $lastNumber = $latest
                    ? (int) substr($latest->no_pengaduan, -4)
                    : 0;

                $nextNumber = str_pad($lastNumber + 1, 4, '0', STR_PAD_LEFT);

                $pengaduan->no_pengaduan = 'P-' . $tanggal . '-' . $nextNumber;
            });
        });
        // static::creating(function ($pengaduan) {
        //     $tanggal = now()->format('dmY');

        //     // Ambil nomor urut terakhir untuk hari ini
        //     $latest = self::whereDate('created_at', now())
        //         ->where('no_pengaduan', 'like', 'P-' . $tanggal . '-%')
        //         ->orderByDesc('no_pengaduan')
        //         ->first();

        //     if ($latest) {
        //         // Ambil nomor urut terakhir, lalu tambah 1
        //         $lastNumber = (int) substr($latest->no_pengaduan, -4);
        //         $nextNumber = $lastNumber + 1;
        //     } else {
        //         $nextNumber = 1;
        //     }

        //     $nomorUrut = str_pad($nextNumber, 4, '0', STR_PAD_LEFT);
        //     $pengaduan->no_pengaduan = 'P-' . $tanggal . '-' . $nomorUrut;
        // });

        static::deleting(function ($pengaduan) {
            foreach ($pengaduan->relasifoto as $foto) {
                if ($foto->foto && Storage::disk('public')->exists($foto->foto)) {
                    Storage::disk('public')->delete($foto->foto);
                }
                $foto->delete();
            }
        });
    }
}
