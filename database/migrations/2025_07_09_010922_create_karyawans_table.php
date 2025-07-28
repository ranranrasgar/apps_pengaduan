<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('karyawan', function (Blueprint $table) {
            $table->id();
            // field karyawan sesuai dengan KTP
            $table->string('nik', 16)->unique();
            $table->string('nrp')->nullable();
            $table->string('nama', 100);
            $table->string('email', 100)->unique();
            $table->string('no_hp', 100)->nullable();
            $table->text('alamat')->nullable();
            $table->string('kota')->nullable();
            $table->date('tanggal_lahir')->nullable();
            $table->string('jenis_kelamin', 1)->nullable(); // 'L' untuk laki-laki, 'P' untuk perempuan
            $table->string('agama')->nullable();
            $table->string('foto', 255)->nullable();
            $table->string('file_slip_gaji', 255)->nullable(); // 'aktif' atau 'nonaktif'
            $table->string('lokasi_kerja')->nullable();
            $table->string('no_bpjs_tk', 100)->nullable()->unique();
            $table->string('no_bpjs_kes', 100)->nullable()->unique();
            $table->string('no_rekening', 100)->nullable();
            $table->date('tanggal_masuk')->nullable();
            $table->boolean('is_active')->default(true);

            $table->unsignedBigInteger('id_user');
            $table->unsignedBigInteger('id_status_pernikahan');
            $table->unsignedBigInteger('id_pendidikan');
            $table->unsignedBigInteger('id_jabatan')->nullable();
            $table->unsignedBigInteger('id_kantor');

            $table->timestamps();

            $table->foreign('id_kantor')->references('id')->on('kantor')->onDelete('restrict')->onUpdate('restrict');
            $table->foreign('id_jabatan')->references('id')->on('jabatan')->onDelete('restrict')->onUpdate('restrict');
            $table->foreign('id_pendidikan')->references('id')->on('pendidikan')->onUpdate('restrict')->onDelete('restrict');
            $table->foreign('id_user')->references('id')->on('users')->onDelete('restrict')->onUpdate('restrict');
            $table->foreign('id_status_pernikahan')->references('id')->on('status_pernikahan')->onDelete('restrict')->onUpdate('restrict');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('karyawan');
    }
};
