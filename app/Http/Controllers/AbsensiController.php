<?php

namespace App\Http\Controllers;

use App\Models\Absensi;
use App\Models\Karyawan;
use App\Models\AbsensiCuti;
use Illuminate\Http\Request;
use Barryvdh\DomPDF\Facade\Pdf;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Auth;

class AbsensiController extends Controller
{
    public function index()
    {
        $userId = Auth::user()->id;
        $karyawanId = Auth::user()->karyawan->id;
        if (!$karyawanId) {
            $absensiList = collect(); // data kosong
        } else {
            $absensiList = Absensi::with(['karyawan'])
                ->where('id_karyawan', $karyawanId)->latest()->paginate(10);
        }
        return view('pages.absensi.index', compact('absensiList'));
    }
    //  Fungsi untuk cek jika karyawan sedang cuti/sakit pada hari ini dan ambil statusnya Cuti atau Sakit



    public function absenKeluar()
    {
        $user = Auth::user();
        $karyawan = $user->karyawan;

        if (!$karyawan) {
            return back()->with('error', 'Data karyawan tidak ditemukan.');
        }

        $today = now()->format('Y-m-d');

        $absenHariIni = Absensi::where('id_karyawan', $karyawan->id)
            ->whereDate(DB::raw('DATE(tgl_masuk)'), $today)
            ->first();

        if (!$absenHariIni) {
            return back()->with('error', 'Anda belum melakukan absen masuk hari ini.');
        }

        if ($absenHariIni->tgl_keluar) {
            return back()->with('info', 'Anda sudah melakukan absen keluar hari ini.');
        }

        $absenHariIni->update([
            'tgl_keluar' => now(),
            'keterangan' => 'Absen Keluar',
        ]);

        return back()->with('success', 'Absen keluar berhasil.');
    }

    public function exportRekap(Karyawan $karyawan, Request $request)
    {
        // Ambil data absensi
        $startDate = $request->query('start_date');
        $endDate = $request->query('end_date');
        if (!$startDate || !$endDate) {
            return back()->with('error', 'Tanggal mulai dan akhir harus diisi.');
        }
        // $absensi = $karyawan->absensi;
        $absensi = $karyawan->absensi()
            ->whereBetween(DB::raw('DATE(tgl_masuk)'), [$startDate, $endDate])
            ->orderBy('tgl_masuk', 'asc')
            ->get();

        // Hitung kehadiran
        $hadir = $absensi->where('status', 'h')->count();
        $izin = $absensi->where('status', 'i')->count();
        $alfa = $absensi->where('status', 'a')->count();
        $sakit = $absensi->where('status', 's')->count();
        $cuti = $absensi->where('status', 'c')->count();
        $induksi = $absensi->where('status', 'k')->count();
        $off = $absensi->where('status', 'o')->count();

        $data = [
            'karyawan' => $karyawan,
            'hadir' => $hadir,
            'izin' => $izin,
            'alfa' => $alfa,
            'sakit' => $sakit,
            'cuti' => $cuti,
            'induksi' => $induksi,
            'off' => $off,
            'start_date' => $startDate,
            'end_date' => $endDate,
        ];

        $pdf = Pdf::loadView('pages.absensi.print.rekap', $data)
            ->setPaper('A4', 'portrait');

        return $pdf->download('Rekap-Kehadiran-' . $karyawan->nama . '.pdf');
    }

    public function exportDetail(Karyawan $karyawan, Request $request)
    {
        $startDate = $request->query('start_date');
        $endDate = $request->query('end_date');

        // Ambil data absensi sesuai periode
        $absensi = $karyawan->absensi()
            ->whereBetween(DB::raw('DATE(tgl_masuk)'), [$startDate, $endDate])
            ->orderBy('tgl_masuk', 'asc')
            ->get();

        $pdf = \Barryvdh\DomPDF\Facade\Pdf::loadView('pages.absensi.print.detail', [
            'karyawan' => $karyawan,
            'absensi' => $absensi,
            'start_date' => $startDate,
            'end_date' => $endDate,
        ]);

        return $pdf->download('Detail-Kehadiran-' . $karyawan->nama . '.pdf');
    }

    public function print(Request $request, Karyawan $karyawan)
    {
        $start_date = $request->query('start_date');
        $end_date = $request->query('end_date');
        // dd($start_date, $end_date);
        // exit;

        $absensi = $karyawan->absensi()
            ->whereBetween(DB::raw('DATE(tgl_masuk)'), [$start_date, $end_date])
            ->orderBy('tgl_masuk')
            ->get();

        return view('pages.absensi.print.print', compact('karyawan', 'absensi', 'start_date', 'end_date'));
    }

    public function exportAll(Request $request)
    {
        $start_date = $request->query('start_date');
        $end_date = $request->query('end_date');
        $kantor = $request->query('kantor');
        $status = $request->query('status');
        $sortColumn = $request->query('sort_column', 'tgl_masuk');
        $sortDirection = $request->query('sort_direction', 'asc');

        // $query = Absensi::with('karyawan.kantor'); // select satu satu uy
        $query = Absensi::query()
            ->select('absensi.*')
            ->join('karyawan', 'absensi.id_karyawan', '=', 'karyawan.id')
            ->join('kantor', 'karyawan.id_kantor', '=', 'kantor.id')
            ->with('karyawan.kantor');

        // Filter: Tanggal
        if ($start_date && $end_date) {
            $query->whereBetween(DB::raw('DATE(tgl_masuk)'), [$start_date, $end_date]);
        }
        // Filter: Kantor (via relasi karyawan → kantor)
        if ($kantor) {
            $query->whereHas('karyawan.kantor', function ($q) use ($kantor) {
                $q->where('nama', $kantor);
            });
        }
        // Filter: Status
        if ($status) {
            $query->where('status', $status);
        }

        if ($sortColumn === 'karyawan.kantor.nama') {
            $query->orderBy('kantor.nama', $sortDirection);
        } else {
            $query->orderBy($sortColumn, $sortDirection);
        }

        $query->orderBy('karyawan.nama', 'asc');
        // Eksekusi query
        $absensi = $query
            // 🔹 Tambahin sorting column & direction
            //
            // ->orderBy($sortColumn, $sortDirection)

            ->get();
        // Generate PDF
        $pdf = Pdf::loadView('pages.absensi.print.rekap-all', [
            // 🔹 Tambahin sorting column & direction
            'sortColumn' => $sortColumn,
            'sortDirection' => $sortDirection,
            'absensi' => $absensi,
            'start_date' => $start_date,
            'end_date' => $end_date,
        ]);

        return $pdf->download('rekap-absensi-semua.pdf');
    }
}
