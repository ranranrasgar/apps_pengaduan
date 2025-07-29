@php
    $fotos = $getRecord()->relasifoto->pluck('foto')->filter()->values();
@endphp

@if ($fotos->count())
    <div x-data="{ open: false, index: 0, fotos: @js($fotos) }">
        <!-- Thumbnail -->
        <img :src="'{{ asset('storage') }}/' + fotos[0]" @click="open = true"
            class="rounded cursor-pointer hover:opacity-80 transition duration-200"
            style="width: 50px; height: 50px; object-fit: cover;" />

        <!-- Modal -->
        <div x-show="open" x-transition @click.away="open = false"
            class="fixed inset-0 bg-black bg-opacity-75 flex items-center justify-center z-50 px-4 py-6">

            <div class="relative w-full md:w-1/2 max-w-[90vw] flex items-center justify-center">

                <!-- Tombol Close (X) di kiri tengah -->
                <button @click="open = false"
                    class="absolute left-0 top-1/2 transform -translate-y-1/2 -translate-x-full p-1 text-white bg-black bg-opacity-50 hover:bg-opacity-70 rounded-full z-10">
                    <svg xmlns="http://www.w3.org/2000/svg" class="h-6 w-6" fill="none" viewBox="0 0 24 24"
                        stroke="currentColor" stroke-width="2">
                        <path stroke-linecap="round" stroke-linejoin="round" d="M6 18L18 6M6 6l12 12" />
                    </svg>
                </button>

                <!-- Tombol Geser Kiri -->
                <button @click.stop="index = (index - 1 + fotos.length) % fotos.length"
                    class="absolute left-10 top-1/2 transform -translate-y-1/2 p-2 text-white bg-black bg-opacity-50 hover:bg-opacity-70 rounded-full z-10">
                    <svg xmlns="http://www.w3.org/2000/svg" class="h-8 w-8" fill="none" viewBox="0 0 24 24"
                        stroke="currentColor" stroke-width="2">
                        <path stroke-linecap="round" stroke-linejoin="round" d="M15 19l-7-7 7-7" />
                    </svg>
                </button>

                <!-- Gambar Aktif -->
                <img :src="'{{ asset('storage') }}/' + fotos[index]"
                    class="max-h-[80vh] w-auto h-auto object-contain mx-auto rounded shadow-lg transition-transform duration-300" />

                <!-- Tombol Geser Kanan -->
                <button @click.stop="index = (index + 1) % fotos.length"
                    class="absolute right-0 top-1/2 transform -translate-y-1/2 p-2 text-white bg-black bg-opacity-50 hover:bg-opacity-70 rounded-full z-10">
                    <svg xmlns="http://www.w3.org/2000/svg" class="h-8 w-8" fill="none" viewBox="0 0 24 24"
                        stroke="currentColor" stroke-width="2">
                        <path stroke-linecap="round" stroke-linejoin="round" d="M9 5l7 7-7 7" />
                    </svg>
                </button>
            </div>
        </div>
    </div>
@endif


{{--
@php
    $thumbnail = $getRecord()->relasifoto->first()?->foto;
@endphp

@if ($thumbnail)
    <div x-data="{ open: false }">
        <img src="{{ asset('storage/' . $thumbnail) }}" @click="open = true"
            class="rounded cursor-zoom-in hover:opacity-80 transition duration-200"
            style="width: 50px; height: 50px; object-fit: cover;" />

        <!-- Modal -->
        <div x-show="open" x-transition @click.away="open = false"
            class="fixed inset-0 bg-black bg-opacity-75 flex items-center justify-center z-50">
            <img src="{{ asset('storage/' . $thumbnail) }}" class="max-w-4xl max-h-[90vh] rounded shadow-lg"
                @click="open = false" />

        </div>
    </div>
@endif --}}
