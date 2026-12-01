<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manajemen Voucher - Admin KlikKompor</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <script src="https://unpkg.com/lucide@latest"></script>
    <style>
        body { font-family: 'Inter', sans-serif; background-color: #f8fafc; }
        @keyframes float {
            0%, 100% { transform: translateY(0px); }
            50% { transform: translateY(-6px); }
        }
        @keyframes pulseGlow {
            0%, 100% { opacity: 0.6; transform: scale(1); }
            50% { opacity: 1; transform: scale(1.05); }
        }
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }
        .animate-float { animation: float 4s ease-in-out infinite; }
        .animate-glow { animation: pulseGlow 3s ease-in-out infinite; }
        .animate-fade-in { animation: fadeIn 0.5s ease-out forwards; }
    </style>
</head>
<body class="flex h-screen overflow-hidden bg-[#090b27]">

    <!-- Sidebar -->
    <aside class="w-68 bg-[#090b27] text-white flex flex-col justify-between hidden md:flex shrink-0 relative overflow-hidden border-r border-slate-800">
        <div class="absolute -top-24 -left-24 w-64 h-64 bg-orange-500/20 rounded-full blur-3xl animate-glow pointer-events-none"></div>

        <div class="relative z-10">
            <div class="h-32 flex items-center px-6 gap-3">
                <img src="{{ asset('images/logo.png') }}" alt="Logo" class="w-20 h-16 object-contain animate-float drop-shadow-md" onerror="this.src='https://via.placeholder.com/80?text=KK'" />
                <span class="font-extrabold text-2xl text-orange-500 tracking-tight">KlikKompor</span>
            </div>

            <nav class="px-3 space-y-1.5">
                <a href="{{ route('admin.dashboard') }}" class="flex items-center gap-4 px-5 py-3.5 rounded-xl text-white/70 hover:bg-white/10 hover:text-white font-bold transition">
                    <i data-lucide="layout-dashboard" class="w-5 h-5"></i> Dashboard
                </a>
                <a href="{{ route('admin.orders') }}" class="flex items-center gap-4 px-5 py-3.5 rounded-xl text-white/70 hover:bg-white/10 hover:text-white font-bold transition">
                    <i data-lucide="clipboard-list" class="w-5 h-5"></i> Pesanan
                </a>
                <a href="{{ route('admin.customers') }}" class="flex items-center gap-4 px-5 py-3.5 rounded-xl text-white/70 hover:bg-white/10 hover:text-white font-bold transition">
                    <i data-lucide="users" class="w-5 h-5"></i> Pelanggan
                </a>
                <a href="{{ route('admin.technicians') }}" class="flex items-center gap-4 px-5 py-3.5 rounded-xl text-white/70 hover:bg-white/10 hover:text-white font-bold transition">
                    <i data-lucide="wrench" class="w-5 h-5"></i> Teknisi
                </a>
                <a href="{{ route('admin.services') }}" class="flex items-center gap-4 px-5 py-3.5 rounded-xl text-white/70 hover:bg-white/10 hover:text-white font-bold transition">
                    <i data-lucide="briefcase" class="w-5 h-5"></i> Layanan
                </a>
                <a href="{{ route('admin.payments') }}" class="flex items-center gap-4 px-5 py-3.5 rounded-xl text-white/70 hover:bg-white/10 hover:text-white font-bold transition">
                    <i data-lucide="credit-card" class="w-5 h-5"></i> Pembayaran
                </a>
                <a href="{{ route('admin.reviews') }}" class="flex items-center gap-4 px-5 py-3.5 rounded-xl text-white/70 hover:bg-white/10 hover:text-white font-bold transition">
                    <i data-lucide="message-square" class="w-5 h-5"></i> Ulasan
                </a>
                <a href="{{ route('admin.reports') }}" class="flex items-center gap-4 px-5 py-3.5 rounded-xl text-white/70 hover:bg-white/10 hover:text-white font-bold transition">
                    <i data-lucide="bar-chart-2" class="w-5 h-5"></i> Laporan
                </a>
                <a href="{{ route('admin.dashboard_management') }}" class="flex items-center gap-4 px-5 py-3.5 rounded-xl text-white/70 hover:bg-white/10 hover:text-white font-bold transition">
                    <i data-lucide="image" class="w-5 h-5"></i> Banner Dashboard
                </a>
                <a href="{{ route('admin.vouchers') }}" class="flex items-center gap-4 px-5 py-3.5 rounded-xl bg-gradient-to-r from-orange-500 to-amber-500 text-white font-bold transition shadow-lg shadow-orange-500/25">
                    <i data-lucide="ticket" class="w-5 h-5"></i> Voucher
                </a>
                <a href="{{ route('admin.settings') }}" class="flex items-center gap-4 px-5 py-3.5 rounded-xl text-white/70 hover:bg-white/10 hover:text-white font-bold transition">
                    <i data-lucide="settings" class="w-5 h-5"></i> Pengaturan
                </a>
            </nav>
        </div>

        <div class="p-4 mb-4 relative z-10 space-y-3">
            <div class="p-3.5 rounded-2xl bg-slate-800/60 border border-slate-700/60 text-xs text-slate-300 flex items-center gap-3 shadow-inner">
                <div class="w-3 h-3 rounded-full bg-emerald-500 animate-ping shrink-0"></div>
                <div>
                    <span class="font-bold block text-white text-xs">Server Online</span>
                    <span class="text-[10px] text-slate-400">Laravel • Promo Aktif</span>
                </div>
            </div>
            <form method="POST" action="{{ route('admin.logout') }}">
                @csrf
                <button type="submit" class="w-full flex items-center gap-4 px-5 py-3.5 rounded-xl text-white/70 hover:bg-red-500/20 hover:text-red-400 font-bold transition">
                    <i data-lucide="log-out" class="w-5 h-5"></i> Keluar
                </button>
            </form>
        </div>
    </aside>

    <!-- Main Content Area -->
    <main class="flex-1 flex flex-col h-screen overflow-y-auto bg-gradient-to-br from-slate-50 via-orange-50/40 to-amber-50/20 rounded-tl-3xl shadow-2xl relative">
        <div class="absolute top-10 right-20 w-96 h-96 bg-orange-500/10 rounded-full blur-3xl animate-glow pointer-events-none"></div>
        <div class="absolute top-96 left-20 w-96 h-96 bg-amber-500/10 rounded-full blur-3xl animate-glow pointer-events-none" style="animation-delay: 1.5s;"></div>

        <!-- Header -->
        <header class="h-28 border-b border-slate-200/80 flex items-center justify-between px-10 py-6 sticky top-0 bg-white/90 backdrop-blur-md z-20 shadow-sm">
            <div class="flex items-center gap-4">
                <a href="{{ route('admin.dashboard') }}" class="w-12 h-12 rounded-xl bg-slate-100 flex items-center justify-center text-slate-700 hover:text-black hover:bg-slate-200 transition shadow-sm transform hover:-translate-x-0.5">
                    <i data-lucide="arrow-left" class="w-6 h-6"></i>
                </a>
                <div>
                    <h1 class="text-xl font-extrabold text-slate-900">Manajemen Kode Voucher</h1>
                    <p class="text-xs text-slate-500">Buat dan kelola kode promo diskon pelanggan KlikKompor</p>
                </div>
            </div>
            <div class="flex items-center gap-8">
                @php
                    $unreadCount = \App\Models\Notification::where('user_id', auth()->id())->whereNull('read_at')->count();
                @endphp
                <a href="{{ route('admin.notifications') }}" class="relative w-12 h-12 mx-2 rounded-2xl bg-slate-100/90 flex items-center justify-center text-slate-700 hover:bg-slate-200 transition shadow-sm hover:scale-105">
                    <i data-lucide="bell" class="w-6 h-6"></i>
                    @if($unreadCount > 0)
                        <span class="absolute top-2.5 right-2.5 w-3 h-3 rounded-full bg-orange-500 animate-ping"></span>
                        <span class="absolute top-2.5 right-2.5 w-3 h-3 rounded-full bg-orange-500 border-2 border-white"></span>
                    @endif
                </a>
                <a href="{{ route('admin.profile') }}" class="flex items-center gap-3.5 bg-slate-50 border border-slate-200 rounded-2xl px-4 py-2.5 shadow-sm hover:border-orange-300 hover:bg-orange-50/50 transition">
                    <div class="w-10 h-10 rounded-full bg-gradient-to-tr from-orange-500 to-amber-400 overflow-hidden flex items-center justify-center font-bold text-white shadow">
                        {{ strtoupper(substr(auth()->user()->name, 0, 2)) }}
                    </div>
                    <div>
                        <h4 class="text-xs font-bold text-slate-900">{{ auth()->user()->name }}</h4>
                        <span class="text-[10px] text-slate-500 font-medium">Administrator</span>
                    </div>
                </a>
            </div>
        </header>

        <!-- Body -->
        <div class="p-8 space-y-8 animate-fade-in relative z-10">

            @if(session('success'))
                <div class="p-4 rounded-2xl bg-emerald-50 border border-emerald-200 text-emerald-800 text-sm font-bold flex items-center gap-3 shadow-sm">
                    <i data-lucide="check-circle" class="w-5 h-5 text-emerald-600"></i>
                    <span>{{ session('success') }}</span>
                </div>
            @endif

            @if(session('error'))
                <div class="p-4 rounded-2xl bg-rose-50 border border-rose-200 text-rose-800 text-sm font-bold flex items-center gap-3 shadow-sm">
                    <i data-lucide="alert-circle" class="w-5 h-5 text-rose-600"></i>
                    <span>{{ session('error') }}</span>
                </div>
            @endif

            @if($errors->any())
                <div class="p-4 rounded-2xl bg-rose-50 border border-rose-200 text-rose-800 text-xs font-semibold space-y-1 shadow-sm">
                    <div class="font-bold flex items-center gap-2 text-sm text-rose-700">
                        <i data-lucide="alert-circle" class="w-4 h-4"></i> Gagal menyimpan voucher:
                    </div>
                    <ul class="list-disc pl-5">
                        @foreach($errors->all() as $err)
                            <li>{{ $err }}</li>
                        @endforeach
                    </ul>
                </div>
            @endif

            <!-- 4 Metric Cards -->
            <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6">
                <div class="bg-white/90 backdrop-blur-md p-6 rounded-2xl border border-orange-100 shadow-sm">
                    <p class="text-xs font-bold text-slate-500 uppercase">Total Voucher</p>
                    <h3 class="text-3xl font-extrabold text-slate-900 mt-1">{{ number_format($stats['total_vouchers']) }}</h3>
                    <span class="text-[10px] text-slate-400">Terdaftar di sistem</span>
                </div>
                <div class="bg-white/90 backdrop-blur-md p-6 rounded-2xl border border-orange-100 shadow-sm">
                    <p class="text-xs font-bold text-emerald-600 uppercase">Voucher Aktif</p>
                    <h3 class="text-3xl font-extrabold text-emerald-700 mt-1">{{ number_format($stats['active_vouchers']) }}</h3>
                    <span class="text-[10px] text-slate-400">Dapat dipakai pelanggan</span>
                </div>
                <div class="bg-white/90 backdrop-blur-md p-6 rounded-2xl border border-orange-100 shadow-sm">
                    <p class="text-xs font-bold text-orange-600 uppercase">Total Klaim</p>
                    <h3 class="text-3xl font-extrabold text-orange-600 mt-1">{{ number_format($stats['total_usages']) }}</h3>
                    <span class="text-[10px] text-slate-400">Voucher digunakan</span>
                </div>
                <div class="bg-white/90 backdrop-blur-md p-6 rounded-2xl border border-orange-100 shadow-sm">
                    <p class="text-xs font-bold text-slate-500 uppercase">Nonaktif / Berakhir</p>
                    <h3 class="text-3xl font-extrabold text-slate-700 mt-1">{{ number_format($stats['inactive_vouchers']) }}</h3>
                    <span class="text-[10px] text-slate-400">Tidak berlaku saat ini</span>
                </div>
            </div>

            <!-- Voucher Table Card -->
            <div class="bg-white/90 backdrop-blur-md rounded-3xl border border-orange-100 shadow-sm p-8 space-y-6 hover:shadow-md transition">
                <div class="flex flex-col md:flex-row md:items-center justify-between gap-4">
                    <div>
                        <h2 class="text-xl font-extrabold text-slate-900">Daftar Kode Voucher</h2>
                        <p class="text-xs text-slate-500 mt-0.5">Atur kode promo, potongan harga, kuota, dan masa berlaku</p>
                    </div>
                    <button type="button" onclick="openAddVoucherModal()" class="px-5 py-2.5 rounded-xl bg-orange-500 hover:bg-orange-600 text-white font-bold text-xs flex items-center gap-2 shadow-md shadow-orange-500/25 transition">
                        <i data-lucide="plus" class="w-4 h-4"></i> Buat Kode Voucher
                    </button>
                </div>

                <div class="overflow-x-auto">
                    <table class="w-full text-left border-collapse">
                        <thead>
                            <tr class="border-b border-slate-200 text-[11px] font-extrabold text-slate-500 uppercase tracking-wider">
                                <th class="py-3.5 px-4">Kode & Nama</th>
                                <th class="py-3.5 px-4">Diskon</th>
                                <th class="py-3.5 px-4">Syarat</th>
                                <th class="py-3.5 px-4">Kuota</th>
                                <th class="py-3.5 px-4">Masa Berlaku</th>
                                <th class="py-3.5 px-4">Status</th>
                                <th class="py-3.5 px-4 text-right">Aksi</th>
                            </tr>
                        </thead>
                        <tbody class="divide-y divide-slate-100 text-xs">
                            @forelse($vouchers as $voucher)
                                @php
                                    $isExpired = now()->gt($voucher->end_date);
                                    $isUpcoming = now()->lt($voucher->start_date);
                                    $usedCount = (int) ($voucher->active_usages_count ?? 0);
                                @endphp
                                <tr class="hover:bg-orange-50/40 transition">
                                    <td class="py-4 px-4">
                                        <div class="flex items-center gap-2">
                                            <span class="px-2.5 py-1 rounded-lg bg-orange-100 text-orange-700 font-mono font-extrabold tracking-wide border border-orange-200">
                                                {{ $voucher->code }}
                                            </span>
                                        </div>
                                        <div class="font-bold text-slate-800 mt-1.5">{{ $voucher->name }}</div>
                                        @if($voucher->description)
                                            <div class="text-[11px] text-slate-400 line-clamp-1">{{ $voucher->description }}</div>
                                        @endif
                                    </td>
                                    <td class="py-4 px-4">
                                        @if($voucher->type === 'percentage')
                                            <span class="font-extrabold text-slate-900">{{ $voucher->discount_amount }}%</span>
                                            @if($voucher->max_discount)
                                                <div class="text-[11px] text-slate-500">Maks. Rp {{ number_format($voucher->max_discount, 0, ',', '.') }}</div>
                                            @endif
                                        @else
                                            <span class="font-extrabold text-slate-900">Rp {{ number_format($voucher->discount_amount, 0, ',', '.') }}</span>
                                            <div class="text-[11px] text-slate-500">Potongan langsung</div>
                                        @endif
                                    </td>
                                    <td class="py-4 px-4 text-slate-600">
                                        <div>Min. Rp {{ number_format($voucher->min_order_amount, 0, ',', '.') }}</div>
                                        <div class="text-[11px] text-slate-400 mt-0.5">
                                            Metode:
                                            @if(!empty($voucher->applicable_payment_methods))
                                                {{ strtoupper(implode(', ', $voucher->applicable_payment_methods)) }}
                                            @else
                                                SEMUA
                                            @endif
                                        </div>
                                    </td>
                                    <td class="py-4 px-4">
                                        <span class="font-bold text-slate-800">{{ $usedCount }} / {{ $voucher->total_quota }}</span>
                                        <div class="text-[11px] text-slate-400">Maks {{ $voucher->quota_per_user }}x / user</div>
                                    </td>
                                    <td class="py-4 px-4 text-slate-600">
                                        <div>{{ $voucher->start_date->format('d M Y') }}</div>
                                        <div class="text-[11px] text-slate-400">s/d {{ $voucher->end_date->format('d M Y') }}</div>
                                    </td>
                                    <td class="py-4 px-4">
                                        @if(!$voucher->is_active)
                                            <span class="px-2.5 py-1 rounded-full text-[10px] font-extrabold bg-slate-200 text-slate-700">NONAKTIF</span>
                                        @elseif($isExpired)
                                            <span class="px-2.5 py-1 rounded-full text-[10px] font-extrabold bg-rose-100 text-rose-700">KEDALUWARSA</span>
                                        @elseif($isUpcoming)
                                            <span class="px-2.5 py-1 rounded-full text-[10px] font-extrabold bg-amber-100 text-amber-700">TERJADWAL</span>
                                        @else
                                            <span class="px-2.5 py-1 rounded-full text-[10px] font-extrabold bg-emerald-100 text-emerald-700">AKTIF</span>
                                        @endif
                                    </td>
                                    <td class="py-4 px-4 text-right">
                                        <div class="inline-flex items-center gap-2">
                                            <button type="button"
                                                onclick='openEditVoucherModal(@json($voucher))'
                                                class="px-3 py-1.5 rounded-lg bg-slate-100 hover:bg-slate-200 text-slate-700 font-bold text-[11px] transition">
                                                Edit
                                            </button>
                                            <form method="POST" action="{{ route('admin.vouchers.toggle', $voucher->id) }}" class="inline">
                                                @csrf
                                                <button type="submit" class="px-3 py-1.5 rounded-lg {{ $voucher->is_active ? 'bg-amber-100 hover:bg-amber-200 text-amber-800' : 'bg-emerald-100 hover:bg-emerald-200 text-emerald-800' }} font-bold text-[11px] transition">
                                                    {{ $voucher->is_active ? 'Nonaktifkan' : 'Aktifkan' }}
                                                </button>
                                            </form>
                                            <form method="POST" action="{{ route('admin.vouchers.destroy', $voucher->id) }}" class="inline" onsubmit="return confirm('Hapus voucher {{ $voucher->code }}?')">
                                                @csrf
                                                @method('DELETE')
                                                <button type="submit" class="px-3 py-1.5 rounded-lg bg-rose-50 hover:bg-rose-100 text-rose-600 font-bold text-[11px] transition">
                                                    Hapus
                                                </button>
                                            </form>
                                        </div>
                                    </td>
                                </tr>
                            @empty
                                <tr>
                                    <td colspan="7" class="py-12 text-center text-slate-400">
                                        <i data-lucide="ticket" class="w-10 h-10 mx-auto mb-2 text-slate-300"></i>
                                        <p class="font-bold text-slate-600">Belum ada kode voucher</p>
                                        <p class="text-[11px]">Klik tombol "Buat Kode Voucher" untuk membuat promo pertama Anda.</p>
                                    </td>
                                </tr>
                            @endforelse
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </main>

    <!-- Add / Edit Voucher Modal -->
    <div id="voucherModal" class="fixed inset-0 bg-slate-950/60 backdrop-blur-sm z-50 hidden items-center justify-center p-4">
        <div class="bg-white rounded-3xl shadow-2xl w-full max-w-2xl overflow-hidden animate-fade-in">
            <div class="px-6 py-5 border-b border-slate-100 flex items-center justify-between">
                <div>
                    <h3 id="voucherModalTitle" class="text-lg font-extrabold text-slate-900">Buat Kode Voucher</h3>
                    <p class="text-xs text-slate-500">Isi detail kode promo yang dapat digunakan pelanggan saat checkout</p>
                </div>
                <button type="button" onclick="closeVoucherModal()" class="w-9 h-9 rounded-xl bg-slate-100 hover:bg-slate-200 flex items-center justify-center text-slate-600">
                    <i data-lucide="x" class="w-5 h-5"></i>
                </button>
            </div>

            <form id="voucherForm" method="POST" action="{{ route('admin.vouchers.store') }}" class="p-6 space-y-4 max-h-[80vh] overflow-y-auto">
                @csrf

                <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
                    <div>
                        <label class="block text-xs font-bold text-slate-700 mb-1">Kode Voucher *</label>
                        <input type="text" name="code" id="vCode" required maxlength="30" placeholder="Contoh: HEMAT20" class="w-full px-3.5 py-2.5 rounded-xl border border-slate-200 text-sm font-mono uppercase focus:outline-none focus:border-orange-500" />
                    </div>
                    <div>
                        <label class="block text-xs font-bold text-slate-700 mb-1">Nama Promo *</label>
                        <input type="text" name="name" id="vName" required maxlength="100" placeholder="Diskon Servis Pertama" class="w-full px-3.5 py-2.5 rounded-xl border border-slate-200 text-sm focus:outline-none focus:border-orange-500" />
                    </div>
                </div>

                <div>
                    <label class="block text-xs font-bold text-slate-700 mb-1">Deskripsi</label>
                    <input type="text" name="description" id="vDescription" maxlength="500" placeholder="Potongan khusus pengguna baru KlikKompor" class="w-full px-3.5 py-2.5 rounded-xl border border-slate-200 text-sm focus:outline-none focus:border-orange-500" />
                </div>

                <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
                    <div>
                        <label class="block text-xs font-bold text-slate-700 mb-1">Tipe Diskon *</label>
                        <select name="type" id="vType" onchange="updateDiscountHint()" class="w-full px-3.5 py-2.5 rounded-xl border border-slate-200 text-sm focus:outline-none focus:border-orange-500">
                            <option value="percentage">Persentase (%)</option>
                            <option value="fixed">Nominal (Rp)</option>
                        </select>
                    </div>
                    <div>
                        <label id="vDiscountLabel" class="block text-xs font-bold text-slate-700 mb-1">Nilai Diskon (%) *</label>
                        <input type="number" name="discount_amount" id="vDiscountAmount" required min="1" placeholder="20" class="w-full px-3.5 py-2.5 rounded-xl border border-slate-200 text-sm focus:outline-none focus:border-orange-500" />
                    </div>
                    <div>
                        <label class="block text-xs font-bold text-slate-700 mb-1">Maks. Potongan (Rp)</label>
                        <input type="number" name="max_discount" id="vMaxDiscount" min="0" placeholder="25000" class="w-full px-3.5 py-2.5 rounded-xl border border-slate-200 text-sm focus:outline-none focus:border-orange-500" />
                    </div>
                </div>

                <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
                    <div>
                        <label class="block text-xs font-bold text-slate-700 mb-1">Min. Order (Rp)</label>
                        <input type="number" name="min_order_amount" id="vMinOrder" min="0" value="0" class="w-full px-3.5 py-2.5 rounded-xl border border-slate-200 text-sm focus:outline-none focus:border-orange-500" />
                    </div>
                    <div>
                        <label class="block text-xs font-bold text-slate-700 mb-1">Total Kuota *</label>
                        <input type="number" name="total_quota" id="vTotalQuota" required min="1" value="100" class="w-full px-3.5 py-2.5 rounded-xl border border-slate-200 text-sm focus:outline-none focus:border-orange-500" />
                    </div>
                    <div>
                        <label class="block text-xs font-bold text-slate-700 mb-1">Kuota / User *</label>
                        <input type="number" name="quota_per_user" id="vQuotaPerUser" required min="1" value="1" class="w-full px-3.5 py-2.5 rounded-xl border border-slate-200 text-sm focus:outline-none focus:border-orange-500" />
                    </div>
                </div>

                <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
                    <div>
                        <label class="block text-xs font-bold text-slate-700 mb-1">Tanggal Mulai *</label>
                        <input type="date" name="start_date" id="vStartDate" required value="{{ now()->format('Y-m-d') }}" class="w-full px-3.5 py-2.5 rounded-xl border border-slate-200 text-sm focus:outline-none focus:border-orange-500" />
                    </div>
                    <div>
                        <label class="block text-xs font-bold text-slate-700 mb-1">Tanggal Berakhir *</label>
                        <input type="date" name="end_date" id="vEndDate" required value="{{ now()->addDays(30)->format('Y-m-d') }}" class="w-full px-3.5 py-2.5 rounded-xl border border-slate-200 text-sm focus:outline-none focus:border-orange-500" />
                    </div>
                </div>

                <div class="flex flex-wrap items-center justify-between gap-4 pt-2 border-t border-slate-100">
                    <div>
                        <span class="block text-xs font-bold text-slate-700 mb-1.5">Metode Pembayaran Berlaku (kosongkan = semua)</span>
                        <div class="flex items-center gap-4 text-xs font-semibold text-slate-700">
                            <label class="inline-flex items-center gap-2 cursor-pointer">
                                <input type="checkbox" name="applicable_payment_methods[]" id="vMethodQris" value="qris" class="rounded text-orange-500 focus:ring-orange-500" />
                                QRIS
                            </label>
                            <label class="inline-flex items-center gap-2 cursor-pointer">
                                <input type="checkbox" name="applicable_payment_methods[]" id="vMethodCash" value="cash" class="rounded text-orange-500 focus:ring-orange-500" />
                                Cash
                            </label>
                        </div>
                    </div>

                    <label class="inline-flex items-center gap-2 text-xs font-bold text-slate-700 cursor-pointer">
                        <input type="checkbox" name="is_active" id="vIsActive" value="1" checked class="rounded text-orange-500 focus:ring-orange-500" />
                        Aktifkan Voucher Sekarang
                    </label>
                </div>

                <div class="flex justify-end gap-3 pt-4 border-t border-slate-100">
                    <button type="button" onclick="closeVoucherModal()" class="px-5 py-2.5 rounded-xl bg-slate-100 hover:bg-slate-200 text-slate-700 font-bold text-xs transition">
                        Batal
                    </button>
                    <button type="submit" class="px-6 py-2.5 rounded-xl bg-orange-500 hover:bg-orange-600 text-white font-bold text-xs shadow-md shadow-orange-500/25 transition">
                        Simpan Voucher
                    </button>
                </div>
            </form>
        </div>
    </div>

    <script>
        lucide.createIcons();

        function updateDiscountHint() {
            const type = document.getElementById('vType').value;
            document.getElementById('vDiscountLabel').innerText =
                type === 'percentage' ? 'Nilai Diskon (%) *' : 'Nilai Diskon (Rp) *';
        }

        function openAddVoucherModal() {
            document.getElementById('voucherModalTitle').innerText = 'Buat Kode Voucher';
            document.getElementById('voucherForm').action = "{{ route('admin.vouchers.store') }}";
            document.getElementById('vCode').value = '';
            document.getElementById('vName').value = '';
            document.getElementById('vDescription').value = '';
            document.getElementById('vType').value = 'percentage';
            document.getElementById('vDiscountAmount').value = '';
            document.getElementById('vMaxDiscount').value = '';
            document.getElementById('vMinOrder').value = '0';
            document.getElementById('vTotalQuota').value = '100';
            document.getElementById('vQuotaPerUser').value = '1';
            document.getElementById('vStartDate').value = "{{ now()->format('Y-m-d') }}";
            document.getElementById('vEndDate').value = "{{ now()->addDays(30)->format('Y-m-d') }}";
            document.getElementById('vMethodQris').checked = false;
            document.getElementById('vMethodCash').checked = false;
            document.getElementById('vIsActive').checked = true;
            updateDiscountHint();
            const modal = document.getElementById('voucherModal');
            modal.classList.remove('hidden');
            modal.classList.add('flex');
        }

        function openEditVoucherModal(voucher) {
            document.getElementById('voucherModalTitle').innerText = 'Edit Kode Voucher';
            document.getElementById('voucherForm').action = `/admin/vouchers/${voucher.id}`;
            document.getElementById('vCode').value = voucher.code || '';
            document.getElementById('vName').value = voucher.name || '';
            document.getElementById('vDescription').value = voucher.description || '';
            document.getElementById('vType').value = voucher.type || 'percentage';
            document.getElementById('vDiscountAmount').value = voucher.discount_amount || '';
            document.getElementById('vMaxDiscount').value = voucher.max_discount ?? '';
            document.getElementById('vMinOrder').value = voucher.min_order_amount ?? 0;
            document.getElementById('vTotalQuota').value = voucher.total_quota || 1;
            document.getElementById('vQuotaPerUser').value = voucher.quota_per_user || 1;
            document.getElementById('vStartDate').value = (voucher.start_date || '').substring(0, 10);
            document.getElementById('vEndDate').value = (voucher.end_date || '').substring(0, 10);
            const methods = Array.isArray(voucher.applicable_payment_methods) ? voucher.applicable_payment_methods : [];
            document.getElementById('vMethodQris').checked = methods.includes('qris');
            document.getElementById('vMethodCash').checked = methods.includes('cash');
            document.getElementById('vIsActive').checked = !!voucher.is_active;
            updateDiscountHint();
            const modal = document.getElementById('voucherModal');
            modal.classList.remove('hidden');
            modal.classList.add('flex');
        }

        function closeVoucherModal() {
            const modal = document.getElementById('voucherModal');
            modal.classList.add('hidden');
            modal.classList.remove('flex');
        }
    </script>
</body>
</html>
