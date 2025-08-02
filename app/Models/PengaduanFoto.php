<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\Storage;
use Illuminate\Database\Eloquent\Factories\HasFactory;

class PengaduanFoto extends Model
{
    use HasFactory;
    protected $table = 'pengaduan_foto';
    // protected $fillable = [
    //     'id_pengaduan',
    //     'foto',
    //     'keterangan',
    // ];

    protected $guarded = [];

    public function pengaduan()
    {
        return $this->belongsTo(Pengaduan::class, 'id_pengaduan');
    }

    protected static function booted()
    {
        // Hapus foto lama saat update
        static::updating(function ($pengaduan_foto) {
            if ($pengaduan_foto->isDirty('foto') && $pengaduan_foto->getOriginal('foto')) {
                Storage::disk('public')->delete($pengaduan_foto->getOriginal('foto'));
            }
        });

        // Hapus foto saat data karyawan dihapus
        static::deleting(function ($pengaduan_foto) {
            if ($pengaduan_foto->foto) {
                Storage::disk('public')->delete($pengaduan_foto->foto);
            }
        });
    }

    public function getBase64Attribute()
    {
        $path = storage_path('app/public/' . $this->foto); // Asumsikan fotonya disimpan di storage/app/public
        if (!file_exists($path)) {
            return null;
        }

        $type = pathinfo($path, PATHINFO_EXTENSION);
        $data = file_get_contents($path);
        return 'data:image/' . $type . ';base64,' . base64_encode($data);
    }
}
