<?php

use App\Http\Controllers\Admin\AdminPaymentController;
use App\Http\Controllers\Admin\AdminReportController;
use App\Http\Controllers\Admin\AdminVoucherController;
use App\Models\ActivityLog;
use App\Models\Notification;
use App\Models\Order;
use App\Models\PlatformSetting;
use App\Models\Review;
use App\Models\ServiceCategory;
use App\Models\ServiceItem;
use App\Models\TechnicianProfile;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Carbon;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Route;
use Illuminate\Support\Str;

Route::get('/', function () {
    if (Auth::check() && Auth::user()->role === 'admin') {
        return redirect()->route('admin.dashboard');
    }

    return view('admin.login');
});

// Admin Web Login Routes
Route::get('/admin/login', function () {
    if (Auth::check() && Auth::user()->role === 'admin') {
        return redirect()->route('admin.dashboard');
    }

    return view('admin.login');
})->name('admin.login');

Route::post('/admin/login', function (Request $request) {
    $credentials = $request->validate([
        'email' => ['required', 'email'],
        'password' => ['required'],
    ]);

    $user = User::where('email', $credentials['email'])->first();

    if ($user && Hash::check($credentials['password'], $user->password)) {
        if ($user->role !== 'admin') {
            return back()->withErrors(['email' => 'Akses ditolak! Akun ini bukan akun Admin. Admin hanya dapat login melalui Web Admin.']);
        }
        if (! $user->is_active) {
            return back()->withErrors(['email' => 'Akun admin dinonaktifkan.']);
        }

        Auth::login($user);
        $request->session()->regenerate();

        ActivityLog::logEvent(
            eventName: 'auth.login.success',
            description: 'Admin login web berhasil',
            entity: $user,
            request: $request,
            actor: $user
        );

        return redirect()->route('admin.dashboard');
    }

    ActivityLog::logEvent(
        eventName: 'auth.login.failed',
        description: 'Percobaan login admin web gagal untuk identifier hash: '.
            hash('sha256', strtolower($credentials['email'])),
        status: 'failed',
        request: $request
    );

    return back()->withErrors(['email' => 'Email atau kata sandi salah.']);
})->name('admin.login.submit');

// ── Admin Forgot & Reset Password Routes ────────────────────────────────────
Route::get('/admin/forgot-password', function () {
    return view('admin.forgot_password');
})->name('admin.forgot_password');

Route::post('/admin/forgot-password', function (Request $request) {
    $request->validate(['email' => 'required|email|exists:users,email']);
    $user = User::where('email', $request->email)->first();

    if ($user->role !== 'admin') {
        return back()->withErrors(['email' => 'Email ini bukan akun administrator.']);
    }

    ActivityLog::logEvent(
        eventName: 'auth.password.forgot',
        description: 'Permintaan reset password admin web',
        entity: $user,
        request: $request
    );

    $token = Str::random(60);
    DB::table('password_reset_tokens')->updateOrInsert(
        ['email' => $user->email],
        [
            'token' => Hash::make($token),
            'created_at' => now(),
        ]
    );
    $resetLink = route('admin.reset_password', ['token' => $token, 'email' => $user->email]);

    $redirect = back()
        ->with('success', 'Tautan pemulihan kata sandi telah dikirim ke email Anda!');

    if (app()->environment('local', 'testing')) {
        $redirect->with('resetLink', $resetLink);
    }

    return $redirect;
})->name('admin.forgot_password.submit');

Route::get('/admin/reset-password/{token}', function ($token, Request $request) {
    return view('admin.reset_password', ['token' => $token, 'email' => $request->email]);
})->name('admin.reset_password');

Route::post('/admin/reset-password', function (Request $request) {
    $request->validate([
        'email' => 'required|email|exists:users,email',
        'password' => 'required|min:8|confirmed',
        'token' => 'required',
    ]);

    $user = User::where('email', $request->email)->first();
    if (! $user || $user->role !== 'admin') {
        return back()->withErrors(['email' => 'Akun admin tidak ditemukan.']);
    }

    $resetRecord = DB::table('password_reset_tokens')
        ->where('email', $user->email)
        ->first();

    if (
        ! $resetRecord
        || now()->greaterThan(Carbon::parse($resetRecord->created_at)->addHour())
        || ! Hash::check($request->token, $resetRecord->token)
    ) {
        return back()->withErrors(['token' => 'Token reset tidak valid atau sudah kadaluarsa.']);
    }

    $user->update([
        'password' => Hash::make($request->password),
    ]);
    DB::table('password_reset_tokens')->where('email', $user->email)->delete();

    ActivityLog::logEvent(
        eventName: 'auth.password.reset',
        description: 'Reset password admin web berhasil',
        entity: $user,
        request: $request,
        actor: $user
    );

    return redirect()->route('admin.login')->with('success', 'Kata sandi berhasil diatur ulang! Silakan login.');
})->name('admin.reset_password.submit');

Route::middleware(['auth', 'role:admin'])->group(function () {
    Route::get('/admin/dashboard', function () {

        $commissionQuery = \App\Models\CommissionRecord::whereHas('order', function ($q) {
            $q->where('payment_status', 'paid')
                ->where('status', '!=', Order::STATUS_CANCELLED);
        });
        $commissionGross = (int) (clone $commissionQuery)->sum('commission_amount');
        $commissionSubsidy = (int) (clone $commissionQuery)->sum('platform_subsidy');

        $stats = [
            'total_users' => User::where('role', 'customer')->count(),
            'total_technicians' => TechnicianProfile::count(),
            'today_orders' => Order::whereDate('created_at', today())->count(),
            'completed_orders' => Order::where('status', 'completed')->count(),
            'revenue' => Order::where('payment_status', 'paid')->sum('total_amount'),
            'commission_gross' => $commissionGross,
            'commission_subsidy' => $commissionSubsidy,
            'commission_income' => $commissionGross - $commissionSubsidy,
        ];

        $statusCounts = [
            'pending' => Order::where('status', 'pending')->count(),
            'processing' => Order::whereIn('status', ['accepted', 'in_progress'])->count(),
            'on_the_way' => Order::where('status', 'on_the_way')->count(),
            'completed' => Order::where('status', 'completed')->count(),
            'cancelled' => Order::where('status', 'cancelled')->count(),
        ];

        $recentOrders = Order::with(['customer', 'technician'])->latest()->take(5)->get();
        $activeTechnicians = TechnicianProfile::with('user')->take(4)->get();

        $chartDays = [];
        $chartCounts = [];
        for ($i = 6; $i >= 0; $i--) {
            $date = now()->subDays($i);
            $chartDays[] = $date->format('d M');
            $chartCounts[] = Order::whereDate('created_at', $date->toDateString())->count();
        }

        return view('admin.dashboard', compact('stats', 'statusCounts', 'recentOrders', 'activeTechnicians', 'chartDays', 'chartCounts'));
    })->name('admin.dashboard');

    // ── Profile Admin ────────────────────────────────────────────────────────────
    Route::get('/admin/profile', function () {
        return view('admin.profile');
    })->name('admin.profile');

    Route::post('/admin/profile', function (Request $request) {
        $user = Auth::user();
        $validated = $request->validate([
            'name' => 'required|string|max:255',
            'email' => 'required|email|unique:users,email,'.$user->id,
            'phone' => 'required|string',
        ]);

        $user->update($validated);

        return back()->with('success', 'Profil administrator berhasil diperbarui.');
    })->name('admin.profile.update');

    Route::post('/admin/profile/password', function (Request $request) {
        $user = Auth::user();
        $validated = $request->validate([
            'current_password' => 'required',
            'password' => 'required|min:6|confirmed',
        ]);

        if (! Hash::check($validated['current_password'], $user->password)) {
            return back()->withErrors(['current_password' => 'Kata sandi saat ini salah.']);
        }

        $user->update(['password' => Hash::make($validated['password'])]);

        return back()->with('success', 'Kata sandi administrator berhasil diperbarui.');
    })->name('admin.profile.password');

    // ── Notifications Admin ──────────────────────────────────────────────────────
    Route::get('/admin/notifications', function () {
        $user = Auth::user();
        $notifications = Notification::where('user_id', $user->id)
            ->whereNull('read_at')
            ->latest()
            ->get();

        return view('admin.notifications', compact('notifications'));
    })->name('admin.notifications');

    Route::post('/admin/notifications/read-all', function () {
        $user = Auth::user();
        Notification::where('user_id', $user->id)
            ->whereNull('read_at')
            ->update(['read_at' => now()]);

        return back()->with('success', 'Semua pemberitahuan telah dibaca.');
    })->name('admin.notifications.readAll');

    Route::post('/admin/notifications/{id}/read', function ($id) {
        $user = Auth::user();
        $notif = Notification::where('user_id', $user->id)->findOrFail($id);
        $notif->markAsRead();

        return back()->with('success', 'Pemberitahuan telah dibaca.');
    })->name('admin.notifications.readSingle');

    // ── Orders CRUD ─────────────────────────────────────────────────────────────
    Route::get('/admin/orders', function () {
        $user = Auth::user();
        $stats = [
            'total_users' => User::where('role', 'customer')->count(),
            'total_technicians' => TechnicianProfile::count(),
            'today_orders' => Order::whereDate('created_at', today())->count(),
            'completed_orders' => Order::where('status', 'completed')->count(),
        ];

        $orders = Order::with(['customer', 'technician'])->latest()->get();

        return view('admin.orders', compact('stats', 'orders'));
    })->name('admin.orders');

    Route::delete('/admin/orders/{id}', function ($id) {
        Order::findOrFail($id)->delete();

        return back()->with('success', 'Pesanan berhasil dihapus.');
    })->middleware(['auth', 'role:admin'])->name('admin.orders.destroy');

    // ── Customers CRUD ──────────────────────────────────────────────────────────
    Route::get('/admin/customers', function () {
        $user = Auth::user();
        $stats = [
            'total_users' => User::where('role', 'customer')->count(),
            'total_technicians' => TechnicianProfile::count(),
            'today_orders' => Order::whereDate('created_at', today())->count(),
            'completed_orders' => Order::where('status', 'completed')->count(),
        ];

        $customers = User::where('role', 'customer')->withCount('customerOrders')->latest()->get();

        return view('admin.customers', compact('stats', 'customers'));
    })->name('admin.customers');

    Route::post('/admin/customers', function (Request $request) {
        $validated = $request->validate([
            'name' => 'required|string|max:255',
            'email' => 'required|email|unique:users,email',
            'phone' => 'required|string',
            'address' => 'nullable|string',
            'password' => 'required|min:6',
        ]);

        User::create([
            'name' => $validated['name'],
            'email' => $validated['email'],
            'phone' => $validated['phone'],
            'address' => $validated['address'] ?? 'Jl. Bunga',
            'password' => Hash::make($validated['password']),
            'role' => 'customer',
            'is_active' => true,
        ]);

        return back()->with('success', 'Pelanggan baru berhasil ditambahkan.');
    })->middleware(['auth', 'role:admin'])->name('admin.customers.store');

    Route::delete('/admin/customers/{id}', function ($id) {
        User::findOrFail($id)->delete();

        return back()->with('success', 'Pelanggan berhasil dihapus.');
    })->middleware(['auth', 'role:admin'])->name('admin.customers.destroy');

    // ── Technicians CRUD & Registration Approvals ──────────────────────────────
    Route::get('/admin/technicians', function () {
        $user = Auth::user();
        $stats = [
            'total_users' => User::where('role', 'customer')->count(),
            'total_technicians' => TechnicianProfile::where('status', 'approved')->count(),
            'pending_technicians' => TechnicianProfile::where('status', 'pending')->count(),
            'today_orders' => Order::whereDate('created_at', today())->count(),
            'completed_orders' => Order::where('status', 'completed')->count(),
        ];

        // Teknisi aktif / disetujui
        $technicians = User::where('role', 'technician')
            ->whereHas('technicianProfile', function ($q) {
                $q->where('status', 'approved');
            })
            ->withCount('technicianOrders')
            ->with('technicianProfile')
            ->latest()
            ->get();

        // Pengajuan pendaftaran calon teknisi (pending)
        $pendingTechnicians = User::where('role', 'technician')
            ->whereHas('technicianProfile', function ($q) {
                $q->where('status', 'pending');
            })
            ->with('technicianProfile')
            ->latest()
            ->get();

        return view('admin.technicians', compact('stats', 'technicians', 'pendingTechnicians'));
    })->name('admin.technicians');

    Route::post('/admin/technicians/{id}/approve', [App\Http\Controllers\Admin\AdminTechnicianApprovalController::class, 'approve'])->middleware(['auth', 'role:admin'])->name('admin.technicians.approve');
    Route::post('/admin/technicians/{id}/reject', [App\Http\Controllers\Admin\AdminTechnicianApprovalController::class, 'reject'])->middleware(['auth', 'role:admin'])->name('admin.technicians.reject');
    Route::post('/admin/technicians/{id}/toggle-active', [App\Http\Controllers\Admin\AdminTechnicianApprovalController::class, 'toggleActive'])->middleware(['auth', 'role:admin'])->name('admin.technicians.toggle_active');

    Route::post('/admin/technicians', function (Request $request) {
        $validated = $request->validate([
            'name' => 'required|string|max:255',
            'email' => 'required|email|unique:users,email',
            'phone' => 'required|string',
            'address' => 'nullable|string',
            'password' => 'required|min:6',
        ]);

        $user = User::create([
            'name' => $validated['name'],
            'email' => $validated['email'],
            'phone' => $validated['phone'],
            'address' => $validated['address'] ?? 'Jl. Bunga',
            'password' => Hash::make($validated['password']),
            'role' => 'technician',
            'is_active' => true,
        ]);

        TechnicianProfile::create([
            'user_id' => $user->id,
            'status' => 'approved',
            'is_verified' => true,
            'is_available' => true,
            'rating_avg' => 5.0,
        ]);

        return back()->with('success', 'Teknisi baru berhasil ditambahkan.');
    })->middleware(['auth', 'role:admin'])->name('admin.technicians.store');

    Route::delete('/admin/technicians/{id}', function ($id) {
        User::findOrFail($id)->delete();

        return back()->with('success', 'Teknisi berhasil dihapus.');
    })->middleware(['auth', 'role:admin'])->name('admin.technicians.destroy');

    // ── Dashboard Management (Banners) ──────────────────────────────────────────
    Route::get('/admin/dashboard-management', [App\Http\Controllers\Admin\AdminBannerController::class, 'index'])->middleware(['auth', 'role:admin'])->name('admin.dashboard_management');
    Route::post('/admin/banners', [App\Http\Controllers\Admin\AdminBannerController::class, 'store'])->middleware(['auth', 'role:admin'])->name('admin.banners.store');
    Route::post('/admin/banners/{id}/update', [App\Http\Controllers\Admin\AdminBannerController::class, 'update'])->middleware(['auth', 'role:admin'])->name('admin.banners.update');
    Route::post('/admin/banners/{id}/toggle-active', [App\Http\Controllers\Admin\AdminBannerController::class, 'toggleActive'])->middleware(['auth', 'role:admin'])->name('admin.banners.toggle_active');
    Route::delete('/admin/banners/{id}', [App\Http\Controllers\Admin\AdminBannerController::class, 'destroy'])->middleware(['auth', 'role:admin'])->name('admin.banners.destroy');

    // ── Services CRUD ───────────────────────────────────────────────────────────
    Route::get('/admin/services', function () {
        $user = Auth::user();
        $stats = [
            'total_users' => User::where('role', 'customer')->count(),
            'total_technicians' => TechnicianProfile::count(),
            'today_orders' => Order::whereDate('created_at', today())->count(),
            'completed_orders' => Order::where('status', 'completed')->count(),
        ];

        $services = ServiceItem::with('category')->latest()->get();
        $categories = ServiceCategory::all();

        return view('admin.services', compact('stats', 'services', 'categories'));
    })->name('admin.services');

    Route::post('/admin/services', function (Request $request) {
        $validated = $request->validate([
            'name' => 'required|string|max:255',
            'description' => 'required|string',
            'base_price' => 'required|numeric|min:1',
            'service_category_id' => 'nullable|exists:service_categories,id',
            'image' => 'nullable|image|mimes:jpeg,png,jpg,webp|max:2048',
        ]);

        $category = ServiceCategory::firstOrCreate(['name' => 'Service Kompor Gas'], ['slug' => 'service-kompor-gas']);

        $imageUrl = null;
        if ($request->hasFile('image')) {
            $path = $request->file('image')->store('services', 'public');
            $imageUrl = '/storage/'.$path;
        }

        ServiceItem::create([
            'service_category_id' => $validated['service_category_id'] ?? $category->id,
            'name' => $validated['name'],
            'slug' => Str::slug($validated['name']).'-'.Str::random(4),
            'description' => $validated['description'],
            'image_url' => $imageUrl,
            'base_price' => $validated['base_price'],
            'is_active' => true,
        ]);

        return back()->with('success', 'Layanan baru berhasil ditambahkan.');
    })->middleware(['auth', 'role:admin'])->name('admin.services.store');

    Route::post('/admin/services/{id}/update', function (Request $request, $id) {
        $service = ServiceItem::findOrFail($id);

        $validated = $request->validate([
            'name' => 'required|string|max:255',
            'description' => 'required|string',
            'base_price' => 'required|numeric|min:1',
            'service_category_id' => 'required|exists:service_categories,id',
            'image' => 'nullable|image|mimes:jpeg,png,jpg,webp|max:2048',
        ]);

        if ($request->hasFile('image')) {
            $path = $request->file('image')->store('services', 'public');
            $service->image_url = '/storage/'.$path;
        }

        $service->update([
            'name' => $validated['name'],
            'description' => $validated['description'],
            'base_price' => $validated['base_price'],
            'service_category_id' => $validated['service_category_id'],
        ]);

        return back()->with('success', 'Layanan berhasil diperbarui.');
    })->middleware(['auth', 'role:admin'])->name('admin.services.update');

    Route::post('/admin/services/{id}/toggle-active', function ($id) {
        $service = ServiceItem::findOrFail($id);
        $service->is_active = ! $service->is_active;
        $service->save();

        $statusStr = $service->is_active ? 'diaktifkan' : 'dinonaktifkan';
        return back()->with('success', "Layanan berhasil {$statusStr}.");
    })->middleware(['auth', 'role:admin'])->name('admin.services.toggle_active');

    Route::delete('/admin/services/{id}', function ($id) {
        $service = ServiceItem::findOrFail($id);

        $isUsed = \App\Models\OrderItem::where('service_item_id', $id)->exists();
        if ($isUsed) {
            $service->update(['is_active' => false]);
            $service->delete(); // Soft delete
            return back()->with('success', 'Layanan telah diarsipkan (soft delete) karena memiliki riwayat transaksi.');
        }

        $service->forceDelete();
        return back()->with('success', 'Layanan berhasil dihapus.');
    })->middleware(['auth', 'role:admin'])->name('admin.services.destroy');

    // ── Payments Management ─────────────────────────────────────────────────────
    Route::get('/admin/payments', [AdminPaymentController::class, 'index'])
        ->middleware(['auth', 'role:admin'])
        ->name('admin.payments');

    Route::get('/admin/payments/{id}/proof', [AdminPaymentController::class, 'viewProof'])
        ->middleware(['auth', 'role:admin'])
        ->name('admin.payments.proof');

    Route::get('/admin/payments/{id}/view-proof-signed', [AdminPaymentController::class, 'viewProof'])
        ->middleware('signed')
        ->name('admin.payments.view_proof_signed');

    Route::post('/admin/payments/{id}/verify-cash', [AdminPaymentController::class, 'verifyCash'])
        ->middleware(['auth', 'role:admin'])
        ->name('admin.payments.verify_cash');

    Route::post('/admin/payments/{id}/verify-transfer', [AdminPaymentController::class, 'verifyTransfer'])
        ->middleware(['auth', 'role:admin'])
        ->name('admin.payments.verify_transfer');

    // ── Reviews ─────────────────────────────────────────────────────────────────
    Route::get('/admin/reviews', function () {
        $user = Auth::user();
        $stats = [
            'total_users' => User::where('role', 'customer')->count(),
            'total_technicians' => TechnicianProfile::count(),
            'today_orders' => Order::whereDate('created_at', today())->count(),
            'completed_orders' => Order::where('status', 'completed')->count(),
        ];

        $reviews = Review::with(['customer', 'technician'])->latest()->get();

        return view('admin.reviews', compact('stats', 'reviews'));
    })->name('admin.reviews');

    Route::delete('/admin/reviews/{id}', function ($id) {
        Review::findOrFail($id)->delete();

        return back()->with('success', 'Ulasan berhasil dihapus.');
    })->middleware(['auth', 'role:admin'])->name('admin.reviews.destroy');

    // ── Reports (F020) ─────────────────────────────────────────────────────────
    Route::get('/admin/reports', [AdminReportController::class, 'index'])
        ->middleware(['auth', 'role:admin'])
        ->name('admin.reports');

    Route::get('/admin/reports/export', [AdminReportController::class, 'exportCsv'])
        ->middleware(['auth', 'role:admin'])
        ->name('admin.reports.export');

    // ── Vouchers / Promo ────────────────────────────────────────────────────────
    Route::get('/admin/vouchers', [AdminVoucherController::class, 'index'])
        ->name('admin.vouchers');
    Route::post('/admin/vouchers', [AdminVoucherController::class, 'store'])
        ->name('admin.vouchers.store');
    Route::post('/admin/vouchers/{id}', [AdminVoucherController::class, 'update'])
        ->name('admin.vouchers.update');
    Route::post('/admin/vouchers/{id}/toggle', [AdminVoucherController::class, 'toggle'])
        ->name('admin.vouchers.toggle');
    Route::delete('/admin/vouchers/{id}', [AdminVoucherController::class, 'destroy'])
        ->name('admin.vouchers.destroy');

    // ── Settings ────────────────────────────────────────────────────────────────
    Route::get('/admin/settings', function () {
        $user = Auth::user();
        $stats = [
            'total_users' => User::where('role', 'customer')->count(),
            'total_technicians' => TechnicianProfile::count(),
            'today_orders' => Order::whereDate('created_at', today())->count(),
            'completed_orders' => Order::where('status', 'completed')->count(),
        ];

        $settings = [
            'travel_base_fee' => PlatformSetting::get('travel_base_fee', 15000),
            'travel_free_km' => PlatformSetting::get('travel_free_km', 2),
            'travel_rate_per_km' => PlatformSetting::get('travel_rate_per_km', 0),
            'platform_commission_percent' => PlatformSetting::get('platform_commission_percent', '5.00'),
        ];

        return view('admin.settings', compact('stats', 'settings'));
    })->name('admin.settings');

    Route::post('/admin/settings', function (Request $request) {
        $validated = $request->validate([
            'travel_base_fee' => ['required', 'integer', 'min:0'],
            'travel_free_km' => ['required', 'numeric', 'min:0'],
            'travel_rate_per_km' => ['required', 'integer', 'min:0'],
            'platform_commission_percent' => ['required', 'numeric', 'min:0', 'max:100'],
        ]);

        foreach ($validated as $key => $value) {
            PlatformSetting::set($key, $value, Auth::id());
        }

        ActivityLog::logEvent(
            eventName: 'platform.settings.updated',
            description: 'Admin memperbarui pengaturan tarif perjalanan dan komisi platform.',
            newValues: $validated,
            actor: Auth::user(),
            request: $request
        );

        return back()->with('success', 'Pengaturan sistem & tarif berhasil diperbarui.');
    })->middleware(['auth', 'role:admin'])->name('admin.settings.update');

    Route::post('/admin/logout', function (Request $request) {
        $user = Auth::user();
        ActivityLog::logEvent(
            eventName: 'auth.logout',
            description: 'Admin logout dari sesi web',
            entity: $user,
            request: $request,
            actor: $user
        );
        Auth::logout();
        $request->session()->invalidate();
        $request->session()->regenerateToken();

        return redirect()->route('admin.login');
    })->middleware(['auth', 'role:admin'])->name('admin.logout');
});
