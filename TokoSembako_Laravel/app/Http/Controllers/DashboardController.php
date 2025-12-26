<?php

namespace App\Http\Controllers;

use App\Models\Produk;
use mysqli;

class DashboardController extends Controller
{
    public function index()
    {
        $produkCount = \App\Models\Produk::count();
        $supplierCount = \App\Models\Supplier::count();
        $konsumenCount = \App\Models\Konsumen::count();
        $transaksiCount = \App\Models\Transaksi::count();

        $produkss = Produk::where('stok', '<', 31)->get();

        return view('dashboard', compact('produkCount', 'supplierCount', 'konsumenCount', 'transaksiCount', 'produkss'));
    }
}
