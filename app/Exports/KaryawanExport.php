<?php

namespace App\Exports;

use App\Models\Karyawan;
use Illuminate\Contracts\View\View;
use Maatwebsite\Excel\Concerns\FromView;

class KaryawanExport implements FromView
{
    protected $ids;

    public function __construct(array $ids)
    {
        $this->ids = $ids;
    }

    public function view(): View
    {
        $karyawan = Karyawan::with(['user', 'kantor', 'jabatan', 'pendidikan', 'status_pernikahan'])
            ->whereIn('id', $this->ids)
            ->get();

        $logo = public_path('logo.png'); // sesuaikan path logo jika perlu

        return view('pages.karyawan.print.exportpdf', [
            'karyawan' => $karyawan,
            'logo' => $logo,
        ]);
    }
}
// class KaryawanExport implements FromCollection
// {
//     /**
//      * @return \Illuminate\Support\Collection
//      */
//     public function collection()
//     {
//         return Karyawan::all();
//     }
// }
