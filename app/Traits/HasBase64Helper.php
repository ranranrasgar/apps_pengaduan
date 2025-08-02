<?php

namespace App\Traits;

use Illuminate\Support\Facades\Storage;

trait HasBase64Helper
{
    public function convertToBase64($path, $fromDisk = null)
    {
        // 1. Jika dari storage (public), pakai Storage
        if ($fromDisk === 'public') {
            if (Storage::disk('public')->exists($path)) {
                $type = pathinfo($path, PATHINFO_EXTENSION);
                $data = Storage::disk('public')->get($path);
                return 'data:image/' . $type . ';base64,' . base64_encode($data);
            }
        }

        // 2. Jika path absolut (atau dari public_path / asset)
        if (file_exists($path)) {
            $type = pathinfo($path, PATHINFO_EXTENSION);
            $data = file_get_contents($path);
            return 'data:image/' . $type . ';base64,' . base64_encode($data);
        }

        // 3. Jika dari asset (URL), convert ke public path
        $relativePath = public_path($path);
        if (file_exists($relativePath)) {
            $type = pathinfo($relativePath, PATHINFO_EXTENSION);
            $data = file_get_contents($relativePath);
            return 'data:image/' . $type . ';base64,' . base64_encode($data);
        }

        return null;
    }
}
