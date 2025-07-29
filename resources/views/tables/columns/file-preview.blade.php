@php
    $file = $getRecord()->file;
    $ext = pathinfo($file, PATHINFO_EXTENSION);
    $isImage = in_array(strtolower($ext), ['jpg', 'jpeg', 'png', 'gif', 'webp']);
    $fileUrl = asset('storage/' . $file);
@endphp

@if ($file)
    @if ($isImage)
        <img src="{{ $fileUrl }}" alt="Preview" style="max-width: 100px; max-height: 100px;">
    @else
        <a href="{{ $fileUrl }}" target="_blank" class="text-blue-600 underline">
            Download File ({{ strtoupper($ext) }})
        </a>
    @endif
@else
    <span class="text-gray-500 italic">Tidak ada file</span>
@endif
