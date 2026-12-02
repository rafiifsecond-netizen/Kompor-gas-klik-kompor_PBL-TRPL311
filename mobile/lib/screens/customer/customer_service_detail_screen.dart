import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/constants/app_colors.dart';
import '../../core/routes/app_routes.dart';
import '../../core/routes/route_args.dart';
import '../../core/constants/app_constants.dart';
import '../../models/service_model.dart';
import '../../repositories/service_repository.dart';

// ─────────────────────────────────────────────────────────────────────────────
// MODEL DATA LAYANAN
// ─────────────────────────────────────────────────────────────────────────────
class ServiceDetailArgs {
  final int? serviceId;
  final String name;
  final String description;
  final double rating;
  final int reviewCount;
  final String estimasi;
  final String hargaMulai;
  final String? bannerAsset;

  const ServiceDetailArgs({
    this.serviceId,
    required this.name,
    required this.description,
    required this.rating,
    required this.reviewCount,
    required this.estimasi,
    required this.hargaMulai,
    this.bannerAsset,
  });
}

const _grey = Color(0xFF5D5555);

// ─────────────────────────────────────────────────────────────────────────────
// SCREEN
// ─────────────────────────────────────────────────────────────────────────────
class CustomerServiceDetailScreen extends StatelessWidget {
  const CustomerServiceDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final raw =
        RouteArgs.of<ServiceDetailArgs>(context) ?? RouteArgs.map(context);
    final id = raw is ServiceDetailArgs
        ? raw.serviceId
        : raw is Map
            ? (raw['id'] as num?)?.toInt()
            : 1;
    if (id == null) {
      return const MissingArgsScreen(
          message: 'Detail layanan tidak ditemukan.');
    }
    return FutureBuilder<Map<String, dynamic>?>(
      future: ServiceRepository().getService(id),
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Scaffold(
              body: Center(child: CircularProgressIndicator()));
        }
        if (snapshot.hasError || snapshot.data == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('Detail Layanan')),
            body: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.cloud_off, size: 48),
                    const SizedBox(height: 12),
                    const Text(
                      'Detail layanan gagal dimuat.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () => Navigator.pushReplacementNamed(
                        context,
                        AppRoutes.customerServiceDetail,
                        arguments: {'id': id},
                      ),
                      child: const Text('Coba Lagi'),
                    ),
                  ],
                ),
              ),
            ),
          );
        }
        final data = snapshot.data!;
        final service = ServiceModel.fromJson(data);
        final reviewsList = (data['reviews'] is List)
            ? (data['reviews'] as List)
                .whereType<Map>()
                .map((e) => Map<String, dynamic>.from(e))
                .toList()
            : <Map<String, dynamic>>[];
        final args = ServiceDetailArgs(
          serviceId: service.id,
          name: service.name,
          description: service.description ?? '',
          rating: double.tryParse(data['rating']?.toString() ?? '') ?? 0,
          reviewCount:
              int.tryParse(data['review_count']?.toString() ?? '') ?? 0,
          estimasi: '${service.estimatedDurationMinutes} menit',
          hargaMulai: AppConstants.formatCurrency(service.price),
          bannerAsset: service.imageUrl ?? service.fallbackBannerAsset,
        );

        return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const _TopBar(),
                  _Banner(
                    assetPath: args.bannerAsset,
                    fallbackAssetPath: service.fallbackBannerAsset,
                  ),

                  // ── Konten ─────────────────────────────────────────
                  Padding(
                    padding: const EdgeInsets.fromLTRB(22, 28, 22, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          args.name,
                          style: GoogleFonts.inter(
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(height: 14),

                        // Rating
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.star_rounded,
                              color: Color(0xFFFFA500),
                              size: 28,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              args.rating.toStringAsFixed(1),
                              style: GoogleFonts.inter(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                                color: _grey,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Text(
                              '(${_formatNumber(args.reviewCount)} ulasan)',
                              style: GoogleFonts.inter(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: _grey,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 18),

                        // Deskripsi
                        Text(
                          args.description,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.inter(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            color: _grey,
                            height: 1.5,
                          ),
                        ),

                        const SizedBox(height: 24),
                        const Divider(color: Color(0xFFEEEEEE), height: 1),
                        const SizedBox(height: 20),

                        // Estimasi Pengerjaan
                        _InfoRow(
                          icon: Icons.access_time_rounded,
                          label: 'Estimasi Pengerjaan',
                          value: args.estimasi,
                        ),

                        const SizedBox(height: 16),

                        // Harga Mulai
                        _InfoRow(
                          icon: Icons.shopping_cart_outlined,
                          label: 'Harga Mulai',
                          value: args.hargaMulai,
                        ),

                        const SizedBox(height: 24),
                        const Divider(color: Color(0xFFEEEEEE), height: 1),
                        const SizedBox(height: 20),

                        // Ulasan Layanan
                        Text(
                          'Ulasan Layanan',
                          style: GoogleFonts.inter(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(height: 12),
                        if (reviewsList.isEmpty)
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF8FAFC),
                              borderRadius: BorderRadius.circular(12),
                              border:
                                  Border.all(color: const Color(0xFFE5E7EB)),
                            ),
                            child: Text(
                              'Belum ada ulasan untuk layanan ini.',
                              style: GoogleFonts.inter(
                                fontSize: 13,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          )
                        else
                          ...reviewsList.map((rev) {
                            final rRating = int.tryParse(
                                    rev['rating']?.toString() ?? '') ??
                                5;
                            final rName =
                                rev['customer_name']?.toString() ?? 'Pelanggan';
                            final rComment =
                                rev['comment']?.toString().trim() ?? '';
                            return Container(
                              width: double.infinity,
                              margin: const EdgeInsets.only(bottom: 10),
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF8FAFC),
                                borderRadius: BorderRadius.circular(12),
                                border:
                                    Border.all(color: const Color(0xFFE5E7EB)),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          rName,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: GoogleFonts.inter(
                                            fontSize: 13.5,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ),
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          const Icon(Icons.star_rounded,
                                              size: 16,
                                              color: Color(0xFFFFA500)),
                                          const SizedBox(width: 3),
                                          Text(
                                            '$rRating.0',
                                            style: GoogleFonts.inter(
                                              fontSize: 12.5,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  if (rComment.isNotEmpty) ...[
                                    const SizedBox(height: 6),
                                    Text(
                                      rComment,
                                      style: GoogleFonts.inter(
                                        fontSize: 12.5,
                                        color: _grey,
                                        height: 1.4,
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            );
                          }),

                        const SizedBox(height: 32),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── Tombol Pesan Teknisi ─────────────────────────────
          _PesanButton(
            onTap: () => Navigator.pushNamed(
              context,
              AppRoutes.customerBookingSummary,
              arguments: {
                'service_id': args.serviceId,
                'name': args.name,
                'description': args.description,
                'price': args.hargaMulai,
                'duration_minutes': args.estimasi,
                'hargaMulai': args.hargaMulai,
                'estimasi': args.estimasi,
              },
            ),
          ),
        ],
      ),
        );
      },
    );
  }

  String _formatNumber(int n) {
    return n.toString().replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (m) => '${m[1]}.',
        );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// TOP BAR
// ─────────────────────────────────────────────────────────────────────────────
class _TopBar extends StatelessWidget {
  const _TopBar();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(8, 8, 16, 0),
        child: Row(
          children: [
            IconButton(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(
                Icons.arrow_back_rounded,
                size: 28,
                color: Colors.black,
              ),
            ),
            Text(
              'Detail Layanan',
              style: GoogleFonts.inter(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// BANNER
// ─────────────────────────────────────────────────────────────────────────────
class _Banner extends StatelessWidget {
  final String? assetPath;
  final String fallbackAssetPath;
  const _Banner({
    required this.assetPath,
    this.fallbackAssetPath = 'assets/images/banner_promo_servis.jpg',
  });

  @override
  Widget build(BuildContext context) {
    final path = assetPath;
    final isNetwork = path != null &&
        (path.startsWith('http://') || path.startsWith('https://'));

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: SizedBox(
          width: double.infinity,
          height: 200,
          child: isNetwork
              ? Image.network(
                  path,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) =>
                      Image.asset(fallbackAssetPath, fit: BoxFit.cover),
                )
              : Image.asset(
                  (path != null && path.isNotEmpty) ? path : fallbackAssetPath,
                  fit: BoxFit.cover,
                ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// INFO ROW
// ─────────────────────────────────────────────────────────────────────────────
class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 26, color: _grey),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: _grey,
            ),
          ),
        ),
        Text(
          value,
          style: GoogleFonts.inter(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: _grey,
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// TOMBOL PESAN TEKNISI
// ─────────────────────────────────────────────────────────────────────────────
class _PesanButton extends StatelessWidget {
  final VoidCallback onTap;
  const _PesanButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        color: Colors.white,
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
        child: SizedBox(
          width: double.infinity,
          height: 54,
          child: ElevatedButton(
            onPressed: onTap,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(27),
              ),
            ),
            child: Text(
              'Pesan Teknisi',
              style: GoogleFonts.inter(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
