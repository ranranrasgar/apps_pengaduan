<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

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
}
