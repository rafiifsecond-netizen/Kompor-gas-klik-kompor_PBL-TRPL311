import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../providers/auth_provider.dart';
import '../../repositories/technician_repository.dart';

class TechnicianPerformanceScreen extends StatefulWidget {
  final ValueChanged<int> onNavTap;
  const TechnicianPerformanceScreen({super.key, required this.onNavTap});

  @override
  State<TechnicianPerformanceScreen> createState() =>
      _TechnicianPerformanceScreenState();
}

class _TechnicianPerformanceScreenState
    extends State<TechnicianPerformanceScreen> {
  final _repository = TechnicianRepository();
  Future<List<Map<String, dynamic>>>? _reviewsFuture;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _reviewsFuture ??= _loadReviews();
  }

  Future<List<Map<String, dynamic>>> _loadReviews() async {
    final user = context.read<AuthProvider>().user;
    if (user == null) return const [];
    try {
      final detail = await _repository.getTechnicianDetail(user.id);
      final rows = detail?['reviews_received'];
      if (rows is List) {
        return rows.whereType<Map>().map(Map<String, dynamic>.from).toList();
      }
    } catch (_) {}
    return const [];
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().user;
    final profile = user?.technicianProfile;

    final double rating = profile?.ratingAverage ?? 0;
    final int completedJobs = profile?.totalCompletedOrders ?? 0;
    final int reviewCount = profile?.totalReviews ?? 0;
    final bool isVerified = profile?.isVerified ?? false;

    final canPop = Navigator.canPop(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        leading: canPop
            ? IconButton(
                tooltip: 'Kembali',
                icon: const Icon(Icons.arrow_back_rounded, color: Colors.black),
                onPressed: () => Navigator.of(context).maybePop(),
              )
            : null,
        title: Text('Performa Kerja',
            style: GoogleFonts.inter(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0.5,
        automaticallyImplyLeading: canPop,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Profile Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                    colors: [AppColors.primary, AppColors.primaryAccent]),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: const BoxDecoration(
                        shape: BoxShape.circle, color: Colors.white),
                    child: (user?.avatarUrl != null &&
                            user!.avatarUrl!.isNotEmpty)
                        ? ClipOval(
                            child: Image.network(
                              user.avatarUrl!,
                              width: 64,
                              height: 64,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => Center(
                                child: Text(
                                  user.name.isNotEmpty
                                      ? user.name
                                          .substring(
                                              0, user.name.length >= 2 ? 2 : 1)
                                          .toUpperCase()
                                      : 'TK',
                                  style: GoogleFonts.inter(
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.primary),
                                ),
                              ),
                            ),
                          )
                        : Center(
                            child: Text(
                              user?.name != null && user!.name.isNotEmpty
                                  ? user.name
                                      .substring(
                                          0, user.name.length >= 2 ? 2 : 1)
                                      .toUpperCase()
                                  : 'TK',
                              style: GoogleFonts.inter(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.primary),
                            ),
                          ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(user?.name ?? 'Teknisi Resmi',
                            style: GoogleFonts.inter(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.white)),
                        const SizedBox(height: 4),
                        Text('Mitra Teknisi Profesional KlikKompor',
                            style: GoogleFonts.inter(
                                fontSize: 12, color: Colors.white70)),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 3),
                          decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(8)),
                          child: Text(
                              isVerified
                                  ? 'Status: Terverifikasi'
                                  : 'Status: Menunggu Verifikasi',
                              style: GoogleFonts.inter(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),
            Text('Akumulasi Statistik & Performa',
                style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black)),
            const SizedBox(height: 14),

            // Stats Grid
            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    icon: Icons.star_rounded,
                    iconColor: Colors.amber,
                    title: 'Akumulasi Rating',
                    value: rating > 0 ? rating.toStringAsFixed(1) : '-',
                    subtitle: 'Dari $reviewCount ulasan pelanggan',
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: _buildStatCard(
                    icon: Icons.assignment_turned_in_rounded,
                    iconColor: Colors.green,
                    title: 'Order Selesai',
                    value: '$completedJobs Pesanan',
                    subtitle: 'Penyelesaian tepat waktu',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    icon: Icons.rate_review_rounded,
                    iconColor: AppColors.primary,
                    title: 'Total Ulasan',
                    value: '$reviewCount Ulasan',
                    subtitle: 'Ulasan pelanggan tercatat',
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: _buildStatCard(
                    icon: Icons.verified_rounded,
                    iconColor: Colors.blue,
                    title: 'Status Akun',
                    value: isVerified ? 'Terverifikasi' : 'Belum Verifikasi',
                    subtitle: 'Mitra resmi terpercaya',
                  ),
                ),
              ],
            ),

            const SizedBox(height: 28),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.cardBorder),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Ulasan & Testimoni Pelanggan',
                      style: GoogleFonts.inter(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Colors.black)),
                  const SizedBox(height: 12),
                  FutureBuilder<List<Map<String, dynamic>>>(
                    future: _reviewsFuture,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Padding(
                          padding: EdgeInsets.symmetric(vertical: 16),
                          child: Center(
                            child: CircularProgressIndicator(
                                color: AppColors.primary),
                          ),
                        );
                      }
                      final reviews = snapshot.data ?? const [];
                      if (reviews.isEmpty) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child: Text('Belum ada ulasan dari pelanggan.',
                              style: GoogleFonts.inter(
                                  fontSize: 12,
                                  color: AppColors.textSecondary)),
                        );
                      }
                      return Column(
                        children: [
                          for (var i = 0; i < reviews.length; i++) ...[
                            if (i > 0) const Divider(height: 20),
                            _buildReviewItem(
                              (reviews[i]['customer'] is Map
                                      ? (reviews[i]['customer'] as Map)['name']
                                      : null)
                                      ?.toString() ??
                                  'Pelanggan',
                              (reviews[i]['rating'] ?? '-').toString(),
                              (reviews[i]['comment'] ?? '').toString(),
                            ),
                          ],
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(
      {required IconData icon,
      required Color iconColor,
      required String title,
      required String value,
      required String subtitle}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                    color: iconColor.withValues(alpha: 0.1),
                    shape: BoxShape.circle),
                child: Icon(icon, color: iconColor, size: 22),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(title,
              style: GoogleFonts.inter(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          Text(value,
              style: GoogleFonts.inter(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: Colors.black)),
          const SizedBox(height: 2),
          Text(subtitle,
              style:
                  GoogleFonts.inter(fontSize: 11, color: AppColors.textMuted)),
        ],
      ),
    );
  }

  Widget _buildReviewItem(String name, String rating, String comment) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(name,
                style: GoogleFonts.inter(
                    fontSize: 13, fontWeight: FontWeight.bold)),
            Text('$rating ⭐',
                style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.amber.shade800)),
          ],
        ),
        const SizedBox(height: 4),
        Text(comment,
            style: GoogleFonts.inter(
                fontSize: 12, color: AppColors.textSecondary)),
      ],
    );
  }
}
