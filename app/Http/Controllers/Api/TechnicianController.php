<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Chat;
use App\Models\ServiceItem;
use App\Models\TechnicianProfile;
use App\Models\TechnicianService;
use App\Models\User;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class TechnicianController extends Controller
{
    /**
     * Search and list technicians (Fitur 1: Pencarian Teknisi).
     */
    public function index(Request $request): JsonResponse
    {
        $filters = $request->validate([
            'available_only' => ['sometimes', 'boolean'],
            'latitude' => ['sometimes', 'required_with:longitude', 'numeric', 'between:-90,90'],
            'longitude' => ['sometimes', 'required_with:latitude', 'numeric', 'between:-180,180'],
            'service_id' => ['sometimes', 'integer', 'exists:service_items,id'],
        ]);

        $query = User::query()
            ->where('role', 'technician')
            ->where('is_active', true)
            ->whereHas('technicianProfile', function ($q) {
                $q->where('is_verified', true);
            })
            ->with(['technicianProfile.services.serviceItem', 'reviewsReceived.customer']);

        // Filter by availability
        if ($request->boolean('available_only')) {
            $query->whereHas('technicianProfile', function ($q) {
                $q->where('is_available', true);
            });
        }

        // Filter by search keyword (name or skills)
        if ($request->has('search')) {
            $search = $request->query('search');
            $query->where(function ($q) use ($search) {
                $q->where('name', 'like', "%{$search}%")
                    ->orWhereHas('technicianProfile', function ($tp) use ($search) {
                        $tp->where('bio', 'like', "%{$search}%")
                            ->orWhere('skills', 'like', "%{$search}%");
                    });
            });
        }

        // Filter by specific service item
        if (isset($filters['service_id'])) {
            $serviceId = $filters['service_id'];
            $query->whereHas('technicianProfile.services', function ($q) use ($serviceId) {
                $q->where('service_item_id', $serviceId)->where('is_offered', true);
            });
        }

        $technicians = $query->get();

        // Calculate proximity distance if customer coordinates provided
        if (isset($filters['latitude'], $filters['longitude'])) {
            $custLat = (float) $filters['latitude'];
            $custLng = (float) $filters['longitude'];

            $technicians = $technicians->map(function ($tech) use ($custLat, $custLng) {
                $profile = $tech->technicianProfile;
                if ($profile &&
                    $profile->current_latitude !== null &&
                    $profile->current_longitude !== null) {
                    $tech->distance_km = round($this->calculateHaversineDistance(
                        $custLat,
                        $custLng,
                        $profile->current_latitude,
                        $profile->current_longitude
                    ), 1);
                } else {
                    $tech->distance_km = null;
                }

                return $tech;
            })->sortBy(function ($tech) {
                return $tech->distance_km ?? 999999;
            })->values();
        }

        $technicians->each(function (User $technician): void {
            $technician->makeHidden(['email', 'phone', 'address']);
            $technician->technicianProfile?->makeHidden([
                'current_latitude',
                'current_longitude',
                'last_location_updated_at',
            ]);
            if ($technician->technicianProfile) {
                $metrics = self::calculateChatResponseMetrics($technician->id);
                $technician->technicianProfile->setAttribute('chat_response_rate', $metrics['chat_response_rate']);
                $technician->technicianProfile->setAttribute('avg_chat_response_minutes', $metrics['avg_response_minutes']);
            }
        });

        return response()->json([
            'success' => true,
            'data' => $technicians,
        ]);
    }

    /**
     * Get detailed technician profile & reputation (Fitur 3: Profil dan Reputasi Teknisi).
     */
    public function show(int $id): JsonResponse
    {
        $technician = User::where('role', 'technician')
            ->where('is_active', true)
            ->where('id', $id)
            ->whereHas('technicianProfile', function ($q) {
                $q->where('is_verified', true)
                    ->where('status', '!=', 'rejected');
            })
            ->with([
                'technicianProfile.services.serviceItem.category',
                'reviewsReceived' => function ($q) {
                    $q->with('customer:id,name,avatar_url')->latest()->take(20);
                },
            ])
            ->firstOrFail();

        $technician->makeHidden(['email', 'phone', 'address']);
        $technician->technicianProfile?->makeHidden([
            'current_latitude',
            'current_longitude',
            'last_location_updated_at',
        ]);
        if ($technician->technicianProfile) {
            $metrics = self::calculateChatResponseMetrics($technician->id);
            $technician->technicianProfile->setAttribute('chat_response_rate', $metrics['chat_response_rate']);
            $technician->technicianProfile->setAttribute('avg_chat_response_minutes', $metrics['avg_response_minutes']);
        }

        return response()->json([
            'success' => true,
            'data' => $technician,
        ]);
    }

    /**
     * Technician updates availability status (Online / Offline).
     */
    public function updateAvailability(Request $request): JsonResponse
    {
        $user = $request->user();

        if (! $user->isTechnician()) {
            return response()->json(['success' => false, 'message' => 'Hanya teknisi yang dapat mengubah ketersediaan.'], 403);
        }

        $validated = $request->validate([
            'is_available' => ['required', 'boolean'],
        ]);

        $user->technicianProfile()->update([
            'is_available' => $validated['is_available'],
        ]);

        return response()->json([
            'success' => true,
            'message' => 'Status ketersediaan berhasil diubah.',
            'data' => [
                'is_available' => $validated['is_available'],
            ],
        ]);
    }

    /**
     * Technician updates GPS coordinates (Fitur 8: Lokasi dan Navigasi).
     */
    public function updateLocation(Request $request): JsonResponse
    {
        $user = $request->user();

        if (! $user->isTechnician()) {
            return response()->json(['success' => false, 'message' => 'Hanya teknisi yang dapat memperbarui lokasi.'], 403);
        }

        $validated = $request->validate([
            'latitude' => ['required', 'numeric', 'between:-90,90'],
            'longitude' => ['required', 'numeric', 'between:-180,180'],
        ]);

        $user->technicianProfile()->update([
            'current_latitude' => $validated['latitude'],
            'current_longitude' => $validated['longitude'],
            'last_location_updated_at' => now(),
        ]);

        return response()->json([
            'success' => true,
            'message' => 'Lokasi teknisi berhasil diperbarui.',
            'data' => [
                'latitude' => $validated['latitude'],
                'longitude' => $validated['longitude'],
                'updated_at' => now(),
            ],
        ]);
    }

    /**
     * Get registration status for the currently authenticated technician (Bagian B).
     */
    public function registrationStatus(Request $request): JsonResponse
    {
        $user = $request->user();

        if (! $user->isTechnician()) {
            return response()->json([
                'success' => false,
                'message' => 'Hanya akun teknisi yang dapat memeriksa status pendaftaran.',
            ], 403);
        }

        $profile = $user->technicianProfile;
        $status = $profile?->status ?? 'pending';

        return response()->json([
            'success' => true,
            'data' => [
                'user_id' => $user->id,
                'name' => $user->name,
                'email' => $user->email,
                'phone' => $user->phone,
                'status' => $status,
                'is_verified' => (bool) ($profile?->is_verified ?? false),
                'rejection_reason' => $profile?->rejection_reason,
                'created_at' => $profile?->created_at ?? $user->created_at,
                'verified_at' => $profile?->verified_at,
            ],
        ]);
    }

    /**
     * Technician updates offered services in their profile.
     */
    public function updateServices(Request $request): JsonResponse
    {
        $user = $request->user();

        if (! $user->isTechnician()) {
            return response()->json([
                'success' => false,
                'message' => 'Hanya teknisi yang dapat mengatur layanan.',
            ], 403);
        }

        $validated = $request->validate([
            'service_item_ids' => ['required', 'array'],
            'service_item_ids.*' => ['integer', 'exists:service_items,id'],
        ]);

        $selectedIds = array_values(array_unique(array_map('intval', $validated['service_item_ids'])));

        $profile = DB::transaction(function () use ($user, $selectedIds) {
            $profile = $user->technicianProfile ?? TechnicianProfile::create([
                'user_id' => $user->id,
                'is_verified' => false,
                'is_available' => true,
            ]);

            if (empty($selectedIds)) {
                TechnicianService::where('technician_profile_id', $profile->id)
                    ->update(['is_offered' => false]);
            } else {
                TechnicianService::where('technician_profile_id', $profile->id)
                    ->whereNotIn('service_item_id', $selectedIds)
                    ->update(['is_offered' => false]);

                foreach ($selectedIds as $serviceItemId) {
                    TechnicianService::updateOrCreate(
                        [
                            'technician_profile_id' => $profile->id,
                            'service_item_id' => $serviceItemId,
                        ],
                        ['is_offered' => true]
                    );
                }
            }

            $serviceNames = ServiceItem::whereIn('id', $selectedIds)->pluck('name')->all();
            if (! empty($serviceNames)) {
                $profile->update(['skills' => $serviceNames]);
            }

            return $profile->fresh('services.serviceItem.category');
        });

        $metrics = self::calculateChatResponseMetrics($user->id);
        $profile->setAttribute('chat_response_rate', $metrics['chat_response_rate']);
        $profile->setAttribute('avg_chat_response_minutes', $metrics['avg_response_minutes']);

        return response()->json([
            'success' => true,
            'message' => 'Daftar layanan yang ditangani berhasil diperbarui.',
            'data' => $profile,
        ]);
    }

    /**
     * Compute real chat response rate and average response minutes for a technician.
     */
    public static function calculateChatResponseMetrics(int $technicianId): array
    {
        $chats = Chat::where('technician_id', $technicianId)
            ->with(['messages' => function ($query) {
                $query->where('message_type', '!=', 'system')->orderBy('created_at', 'asc');
            }])
            ->get();

        $customerChats = 0;
        $repliedChats = 0;
        $responseMinutes = [];

        foreach ($chats as $chat) {
            $firstCustomerMsg = $chat->messages->first(fn ($msg) => (int) $msg->sender_id !== $technicianId);
            if (! $firstCustomerMsg) {
                continue;
            }

            $customerChats++;
            $firstTechReply = $chat->messages->first(function ($msg) use ($technicianId, $firstCustomerMsg) {
                return (int) $msg->sender_id === $technicianId
                    && $msg->created_at >= $firstCustomerMsg->created_at;
            });

            if ($firstTechReply) {
                $repliedChats++;
                $responseMinutes[] = max(1, (int) $firstCustomerMsg->created_at->diffInMinutes($firstTechReply->created_at));
            }
        }

        if ($customerChats === 0) {
            return [
                'chat_response_rate' => '-',
                'avg_response_minutes' => null,
                'total_customer_chats' => 0,
                'replied_chats' => 0,
            ];
        }

        $rate = (int) round(($repliedChats / $customerChats) * 100);
        $avgMin = ! empty($responseMinutes) ? (int) round(array_sum($responseMinutes) / count($responseMinutes)) : null;

        return [
            'chat_response_rate' => $avgMin !== null ? "{$rate}% (~{$avgMin} mnt)" : "{$rate}%",
            'avg_response_minutes' => $avgMin,
            'total_customer_chats' => $customerChats,
            'replied_chats' => $repliedChats,
        ];
    }

    /**
     * Calculate distance between two lat/lng points using Haversine formula (km).
     */
    private function calculateHaversineDistance(float $lat1, float $lon1, float $lat2, float $lon2): float
    {
        $earthRadius = 6371; // km
        $dLat = deg2rad($lat2 - $lat1);
        $dLon = deg2rad($lon2 - $lon1);

        $a = sin($dLat / 2) * sin($dLat / 2) +
            cos(deg2rad($lat1)) * cos(deg2rad($lat2)) *
            sin($dLon / 2) * sin($dLon / 2);

        $c = 2 * atan2(sqrt($a), sqrt(1 - $a));

        return $earthRadius * $c;
    }
}
