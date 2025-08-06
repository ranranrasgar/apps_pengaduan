<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class AbsensiCuti extends Model
{
    protected $table = 'absensi_cuti';
    protected $fillable = ['id_karyawan', 'id_user', 'tgl_mulai', 'tgl_selesai', 'keterangan', 'status'];

    public function karyawan()
    {
        return $this->belongsTo(Karyawan::class, 'id_karyawan');
    }

    public function user()
    {
        return $this->belongsTo(User::class, 'id_user');
    }
}
