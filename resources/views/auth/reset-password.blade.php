@extends('layouts.auth')

@section('content')
    <div class="container mt-5" style="max-width: 500px;">
        <div class="card">
            <div class="custom-block bg-white p-4">
                <div class="d-flex justify-content-center mb-3">
                    <x-application-logo class="w-20 h-20 fill-current text-gray-500" />
                </div>
                <h3 class="card-title mb-4 text-center">Reset Password</h3>

                @if (session('status'))
                    <div class="alert alert-success">
                        {{ session('status') }}
                    </div>
                @endif

                @if ($errors->any())
                    <div class="alert alert-danger">
                        <ul class="mb-0">
                            @foreach ($errors->all() as $error)
                                <li>{{ $error }}</li>
                            @endforeach
                        </ul>
                    </div>
                @endif

                <form class="custom-form" method="POST" action="{{ route('password.store') }}">
                    @csrf

                    <!-- Password Reset Token -->
                    <input type="hidden" name="token" value="{{ $request->route('token') }}">

                    <div class="mb-3">
                        <input type="email" name="email" id="email"
                            class="form-control @error('email') is-invalid @enderror" placeholder="Masukkan email"
                            value="{{ old('email', $request->email) }}" required autofocus autocomplete="username">
                    </div>

                    <div class="mb-3">
                        <input type="password" name="password" id="password"
                            class="form-control @error('password') is-invalid @enderror"
                            placeholder="Masukkan password baru" required autocomplete="new-password">
                    </div>

                    <div class="mb-3">
                        <input type="password" name="password_confirmation" id="password_confirmation"
                            class="form-control @error('password_confirmation') is-invalid @enderror"
                            placeholder="Konfirmasi password baru" required autocomplete="new-password">
                    </div>

                    <div class="d-flex justify-content-end">
                        <button type="submit" class="form-control">Reset Password</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
@endsection
