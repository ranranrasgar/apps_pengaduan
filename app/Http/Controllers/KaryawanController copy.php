<?php

namespace App\Http\Controllers;

use App\Models\Karyawan;
use Illuminate\Http\Request;
use Barryvdh\DomPDF\Facade\Pdf;
use Illuminate\Support\Facades\Auth;
use Inertia\Inertia;
use Inertia\Response;

class KaryawanControllerasasas extends Controller
{

    public function edit(Request $request): Response
    {
        $user = $request->user();
        $karyawan = $user->karyawan;

        return Inertia::render('Profile/EditKaryawan', [
            'user' => $user,
            'karyawan' => $karyawan,
            'pendidikan' => \App\Models\Pendidikan::all(),
            'statusPernikahan' => \App\Models\StatusPernikahan::all(),
        ]);
    }

    public function update(Request $request)
    {
        $karyawan = $request->user()->karyawan;

        $validated = $request->validate([
            'nik' => 'required|string|max:16|unique:karyawans,nik,' . $karyawan->id,
            'nama' => 'required|string|max:100',
            'email' => 'required|email|max:100|unique:karyawans,email,' . $karyawan->id,
            'no_hp' => 'nullable|string|max:100',
            'alamat' => 'nullable|string',
            'tanggal_lahir' => 'nullable|date',
            'jenis_kelamin' => 'nullable|in:L,P',
            'agama' => 'nullable|string|max:100',
            'id_pendidikan' => 'required|exists:pendidikan,id',
            'id_status_pernikahan' => 'required|exists:status_pernikahan,id',
            'no_bpjs_tk' => 'nullable|string|max:100|unique:karyawans,no_bpjs_tk,' . $karyawan->id,
            'no_bpjs_kes' => 'nullable|string|max:100|unique:karyawans,no_bpjs_kes,' . $karyawan->id,
            'no_rekening' => 'nullable|string|max:100',
            'tanggal_masuk' => 'nullable|date',
            'is_active' => 'required|boolean',
            'foto' => 'nullable|image|max:2048',
            'file_slip_gaji' => 'nullable|file|mimes:pdf,jpg,png|max:2048',
        ]);

        // ✅ Handle Upload Foto
        if ($request->hasFile('foto')) {
            $validated['foto'] = $request->file('foto')->store('foto_karyawan', 'public');
        }

        // ✅ Handle Upload Slip Gaji
        if ($request->hasFile('file_slip_gaji')) {
            $validated['file_slip_gaji'] = $request->file('file_slip_gaji')->store('slip_gaji', 'public');
        }

        $karyawan->update($validated);

        return redirect()->back()->with('status', 'Data karyawan berhasil diperbarui.');
    }


    public function exportPdf(Request $request)
    {
        $kantor = $request->query('id_kantor');
        $kota = $request->query('kota');
        $kelamin = $request->query('jenis_kelamin');

        // dd(request()->all());
        // exit;

        $karyawans = Karyawan::with(['user', 'kantor', 'pendidikan', 'status_pernikahan'])
            ->when($kantor, function ($query) use ($kantor) {
                $query->whereHas('kantor', function ($q) use ($kantor) {
                    $q->where('nama', $kantor);
                });
            })
            ->when($kota, function ($query) use ($kota) {
                $query->whereHas('kantor', function ($q) use ($kota) {
                    $q->where('kota', $kota);
                });
            })
            ->when($kelamin, function ($query) use ($kelamin) {
                $query->where('jenis_kelamin', $kelamin);
            })
            ->limit(100)
            ->get();

        $pdf = Pdf::loadView('pages.karyawan.print.exportpdf', compact('karyawans'))
            ->setPaper('A4', 'landscape');

        return $pdf->download('data_karyawan.pdf');
    }

    public function slipGaji()
    {
        // Ambil user yang sedang login
        $user = Auth::user();

        // Ambil data karyawan terkait user tersebut
        $karyawan = Karyawan::where('id_user', $user->id)
            ->whereNotNull('file_slip_gaji')
            ->first();

        // Kirim data sebagai array agar tetap bisa digunakan di view (loop)
        return view('pages.penggajian.index', [
            'karyawans' => $karyawan ? [$karyawan] : []
        ]);
    }

    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        //
    }

    /**
     * Show the form for creating a new resource.
     */
    public function create()
    {
        //
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        //
    }

    /**
     * Display the specified resource.
     */
    public function show(string $id)
    {
        //
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(string $id)
    {
        //
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, string $id)
    {
        //
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(string $id)
    {
        //
    }
}
