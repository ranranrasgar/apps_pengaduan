<?php

namespace App\View\Components;

use Closure;
use App\Models\Himbauan;
use Illuminate\View\Component;
use Illuminate\Contracts\View\View;

class HimbauanLayout extends Component
{
    /**
     * Create a new component instance.
     */
    public $dataHimbauan;
    public function __construct()
    {
        // Mabil data himbauanlayout yg berstatus aktif
        $this->dataHimbauan = Himbauan::where('is_active', true)->latest()->first();
    }

    /**
     * Get the view / contents that represent the component.
     */
    public function render(): View|Closure|string
    {
        return view('components.himbauan-layout');
    }
}
