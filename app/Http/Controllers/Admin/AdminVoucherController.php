<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\ActivityLog;
use App\Models\Promo;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Validation\Rule;
use Illuminate\View\View;

class AdminVoucherController extends Controller
{
    /**
     * Halaman manajemen voucher & kode promo admin.
     */
    public function index(): View
    {
        $vouchers = Promo::withCount(['usages as active_usages_count' => function ($query) {
            $query->whereIn('status', ['reserved', 'used']);
        }])->latest()->get();

        $now = now();
        $stats = [
            'total_vouchers' => $vouchers->count(),
            'active_vouchers' => $vouchers->filter(function (Promo $voucher) use ($now) {
                return $voucher->is_active && $now->between($voucher->start_date, $voucher->end_date);
            })->count(),
            'total_usages' => $vouchers->sum('active_usages_count'),
            'inactive_vouchers' => $vouchers->filter(function (Promo $voucher) use ($now) {
                return ! $voucher->is_active || $now->gt($voucher->end_date);
            })->count(),
        ];

        return view('admin.vouchers', compact('vouchers', 'stats'));
    }

    /**
     * Simpan kode voucher baru dari panel admin.
     */
    public function store(Request $request): RedirectResponse
    {
        $validated = $this->validateVoucher($request);
        $validated['code'] = strtoupper(trim($validated['code']));
        $validated['is_active'] = $request->boolean('is_active', true);
        $validated['min_order_amount'] = $validated['min_order_amount'] ?? 0;

        $promo = Promo::create($validated);

        ActivityLog::logEvent(
            eventName: 'promo.created',
            description: "Admin membuat voucher baru: {$promo->code}",
            entity: $promo,
            actor: Auth::user(),
            request: $request
        );

        return redirect()
            ->route('admin.vouchers')
            ->with('success', "Voucher {$promo->code} berhasil dibuat.");
    }

    /**
     * Perbarui data voucher.
     */
    public function update(Request $request, int $id): RedirectResponse
    {
        $promo = Promo::findOrFail($id);
        $validated = $this->validateVoucher($request, $promo->id);
        $validated['code'] = strtoupper(trim($validated['code']));
        $validated['is_active'] = $request->boolean('is_active');
        $validated['min_order_amount'] = $validated['min_order_amount'] ?? 0;

        $old = $promo->toArray();
        $promo->update($validated);

        ActivityLog::logEvent(
            eventName: 'promo.updated',
            description: "Admin memperbarui voucher: {$promo->code}",
            entity: $promo,
            oldValues: $old,
            newValues: $promo->toArray(),
            actor: Auth::user(),
            request: $request
        );

        return redirect()
            ->route('admin.vouchers')
            ->with('success', "Voucher {$promo->code} berhasil diperbarui.");
    }

    /**
     * Aktifkan atau nonaktifkan voucher dengan cepat.
     */
    public function toggle(Request $request, int $id): RedirectResponse
    {
        $promo = Promo::findOrFail($id);
        $promo->update(['is_active' => ! $promo->is_active]);

        $statusLabel = $promo->is_active ? 'diaktifkan' : 'dinonaktifkan';

        ActivityLog::logEvent(
            eventName: 'promo.toggled',
            description: "Admin {$statusLabel} voucher: {$promo->code}",
            entity: $promo,
            actor: Auth::user(),
            request: $request
        );

        return redirect()
            ->route('admin.vouchers')
            ->with('success', "Voucher {$promo->code} berhasil {$statusLabel}.");
    }

    /**
     * Hapus voucher jika belum pernah digunakan.
     */
    public function destroy(Request $request, int $id): RedirectResponse
    {
        $promo = Promo::findOrFail($id);

        if ($promo->usages()->exists()) {
            return redirect()
                ->route('admin.vouchers')
                ->with('error', "Voucher {$promo->code} tidak dapat dihapus karena sudah pernah digunakan. Nonaktifkan saja.");
        }

        $code = $promo->code;
        $promo->delete();

        ActivityLog::logEvent(
            eventName: 'promo.deleted',
            description: "Admin menghapus voucher: {$code}",
            actor: Auth::user(),
            request: $request
        );

        return redirect()
            ->route('admin.vouchers')
            ->with('success', "Voucher {$code} berhasil dihapus.");
    }

    /**
     * Validasi input form voucher admin.
     */
    protected function validateVoucher(Request $request, ?int $ignoreId = null): array
    {
        return $request->validate([
            'code' => [
                'required',
                'string',
                'max:30',
                Rule::unique('promos', 'code')->ignore($ignoreId),
            ],
            'name' => ['required', 'string', 'max:100'],
            'description' => ['nullable', 'string', 'max:500'],
            'type' => ['required', 'string', 'in:percentage,fixed'],
            'discount_amount' => [
                'required',
                'integer',
                'min:1',
                function (string $attribute, mixed $value, \Closure $fail) use ($request): void {
                    if ($request->input('type') === 'percentage' && (int) $value > 100) {
                        $fail('Diskon persentase maksimal 100%.');
                    }
                },
            ],
            'max_discount' => ['nullable', 'integer', 'min:0'],
            'min_order_amount' => ['nullable', 'integer', 'min:0'],
            'start_date' => ['required', 'date'],
            'end_date' => ['required', 'date', 'after_or_equal:start_date'],
            'total_quota' => ['required', 'integer', 'min:1'],
            'quota_per_user' => ['required', 'integer', 'min:1'],
            'applicable_payment_methods' => ['nullable', 'array'],
            'applicable_payment_methods.*' => ['string', 'in:qris,cash'],
        ]);
    }
}
