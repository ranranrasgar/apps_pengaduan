<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\Storage;
use Illuminate\Database\Eloquent\Factories\HasFactory;

class Himbauan extends Model
{
    use HasFactory;
    protected $table = 'himbauan';
    protected $fillable = [
        'judul',
        'isi',
        'file',
        'is_active',
        'id_under',
    ];
    // Relasi dengan kantor / under
    public function under()
    {
        return $this->belongsTo(Kantor::class, 'id_under');
    }

    protected static function booted()
    {
        // Hapus foto lama saat update
        static::updating(function ($himbauan) {
            if ($himbauan->isDirty('file') && $himbauan->getOriginal('file')) {
                Storage::disk('public')->delete($himbauan->getOriginal('file'));
            }
        });

        // Hapus foto saat data karyawan dihapus
        static::deleting(function ($himbauan) {
            if ($himbauan->file) {
                Storage::disk('public')->delete($himbauan->file);
            }
        });
    }
}
