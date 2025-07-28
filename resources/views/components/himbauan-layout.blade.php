       {{-- Cek waktu per 1 menit --}}
       @php
           $dismissedAt = session('himbauan_dismissed_at');
           $showHimbauan = true;

           if ($dismissedAt) {
               // Hitung selisih waktu dari dismiss ke sekarang
               $showHimbauan = \Carbon\Carbon::parse($dismissedAt)->diffInSeconds(now()) >= 60;
           }
       @endphp


       {{-- isi seperti sebelumnya --}}
       @if ($dataHimbauan && $showHimbauan)
           {{-- @if ($dataHimbauan) --}}

           <div class="alert alert-warning d-flex flex-column align-items-start shadow-sm p-3 mb-3 rounded-3"
               role="alert">

               {{-- Jika ada gambar --}}
               @if ($dataHimbauan->file && file_exists(public_path('storage/' . $dataHimbauan->file)))
                   <img src="{{ asset('storage/' . $dataHimbauan->file) }}" alt="Himbauan" class="img-fluid rounded mb-3"
                       style="max-height: 300px; object-fit: cover; width: 100%;">
               @else
                   {{-- Heroicon - Exclamation Triangle --}}
                   <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke="currentColor"
                       class="mb-3 text-warning" style="width: 60px; height: 60px;">
                       <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                           d="M12 9v2m0 4h.01M5.07 19h13.86c.74 0 1.17-.8.82-1.45L13.82 5.6a1 1 0 00-1.64 0L4.25 17.55c-.35.65.08 1.45.82 1.45z" />
                   </svg>
               @endif

               <div class="mb-2">
                   <strong>{{ $dataHimbauan->judul }}</strong><br>
                   {{-- <span>{{ $dataHimbauan->isi }}</span> --}}
                   <span>
                       {{ Str::limit(strip_tags($dataHimbauan->isi), 100, '...') }}
                       <a href="{{ route('himbauan.show', $dataHimbauan->id) }}">[selengkapnya]</a>
                   </span>
               </div>

               <form action="{{ route('himbauan.dismiss') }}" method="POST" class="ms-auto">
                   @csrf
                   <button type="submit" class="btn-close" aria-label="Close"></button>
               </form>
           </div>

       @endif
