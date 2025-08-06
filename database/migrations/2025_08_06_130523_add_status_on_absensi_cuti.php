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
        Schema::table('absensi_cuti', function (Blueprint $table) {
            $table->enum('status', ['c', 's'])->after('keterangan')->default('c');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('absensi_cuti', function (Blueprint $table) {
            //
        });
    }
};
