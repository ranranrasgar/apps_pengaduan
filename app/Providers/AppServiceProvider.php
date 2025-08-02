<?php

namespace App\Providers;

use App\Models\Himbauan;
use App\Models\Pengaduan;
use App\Traits\HasBase64Helper;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\View;
use Illuminate\Support\ServiceProvider;

class AppServiceProvider extends ServiceProvider
{
    use HasBase64Helper;
    /**
     * Register any application services.
     */
    public function register(): void
    {
        //
    }

    /**
     * Bootstrap any application services.
     */
    public function boot(): void
    {
        // Share logo ke semua view
        $logoPath = public_path('images/logo.png');
        if (file_exists($logoPath)) {
            $logo = $this->convertToBase64($logoPath);
            View::share('logo', $logo);
        }

        View::composer('*', function ($view) {
            $user = Auth::user();
            $defaultFoto = asset('fe/images/medium-shot-happy-man-smiling.jpg');

            $nama = 'Guest';
            $email = 'guest@example.com';
            $foto = $defaultFoto;
            $userId = null;
            $pengaduanNotif = collect(); // default empty collection
            $dataHimbauan = null;

            if ($user) {
                $karyawan = $user->karyawan;
                $nama = $user->name ?? 'Guest';
                $email = $user->email ?? 'guest@example.com';
                //  $nama = $karyawan->nama ?? $user->name ?? 'Guest';
                // $email = $karyawan->email ?? $user->email ?? 'guest@example.com';
                $foto = $karyawan && $karyawan->foto
                    ? asset('storage/' . $karyawan->foto)
                    : $defaultFoto;
                $userId = $user->id;

                // Cek kalau punya karyawan dan ID valid
                if ($karyawan && $karyawan->id) {
                    $pengaduanNotif = Pengaduan::with('relasifoto')
                        ->where('id_karyawan', $karyawan->id) // <--- hanya milik user ini
                        ->whereIn('status', ['Baru', 'Proses', 'Selesai'])
                        ->where('is_active', 1)
                        ->latest()
                        ->take(5)
                        ->get();
                }
            }
            // Ambil 1 himbauan aktif (misalnya status = aktif)
            // $dataHimbauan = Himbauan::where('is_active', 1)
            //     ->latest()
            //     ->first();
            // ambil data himbauan berdasarkan user yang login
            // jika user tidak ada, maka data himbauan tidak akan diambil
            // jika user ada, maka akan diambil himbauan yang sesuai dengan karyawan
            // dan berdasarkan under.karyawan
            if ($user && $user->id) {
                $dataHimbauan = Himbauan::where('is_active', 1)
                    ->whereHas('under.karyawan', function ($query) use ($user) {
                        $query->where('id_user', $user->id);
                    })
                    ->latest()
                    ->first();
            }
            // Share semua data ke view
            $view->with(compact(
                'nama',
                'email',
                'foto',
                'userId',
                'pengaduanNotif',
                'dataHimbauan',
            ));
        });
    }
}
