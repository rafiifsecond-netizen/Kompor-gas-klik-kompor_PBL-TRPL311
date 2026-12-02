import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/constants/app_colors.dart';
import '../../repositories/review_repository.dart';

class TechnicianRatingHistoryScreen extends StatefulWidget {
  const TechnicianRatingHistoryScreen({super.key});

  @override
  State<TechnicianRatingHistoryScreen> createState() =>
      _TechnicianRatingHistoryScreenState();
}

class _TechnicianRatingHistoryScreenState
    extends State<TechnicianRatingHistoryScreen> {
  final _repository = ReviewRepository();
  final _reviews = <Map<String, dynamic>>[];
  int _currentPage = 0;
  int _lastPage = 1;
  bool _isLoading = true;
  bool _isLoadingMore = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadReviews();
  }

  Future<void> _loadReviews({bool loadMore = false}) async {
    if (loadMore) {
      if (_isLoadingMore || _currentPage >= _lastPage) return;
      setState(() => _isLoadingMore = true);
    } else {
      setState(() {
        _isLoading = true;
        _error = null;
      });
    }

    try {
      final result = await _repository.getTechnicianReviews(
        page: loadMore ? _currentPage + 1 : 1,
      );
      final rows = result['data'];
      if (!mounted) return;
      setState(() {
        if (!loadMore) _reviews.clear();
        if (rows is List) {
          _reviews.addAll(rows.whereType<Map>().map(Map<String, dynamic>.from));
        }
        _currentPage =
            int.tryParse(result['current_page']?.toString() ?? '') ?? 1;
        _lastPage = int.tryParse(result['last_page']?.toString() ?? '') ?? 1;
        _isLoading = false;
        _isLoadingMore = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _isLoadingMore = false;
        _error = error.toString().replaceFirst('Exception: ', '');
      });
    }
  }

  String _dateLabel(dynamic value) {
    final date = DateTime.tryParse(value?.toString() ?? '')?.toLocal();
    if (date == null) return 'Tanggal tidak tersedia';
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'Mei',
      'Jun',
      'Jul',
      'Agu',
      'Sep',
      'Okt',
      'Nov',
      'Des',
    ];
    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'Riwayat Rating',
          style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w700),
        ),
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(color: AppColors.primary),
      );
    }

    if (_error != null && _reviews.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.wifi_off_rounded,
                  size: 42, color: AppColors.textMuted),
              const SizedBox(height: 12),
              Text(_error!, textAlign: TextAlign.center),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: _loadReviews,
                icon: const Icon(Icons.refresh_rounded),
                label: const Text('Coba Lagi'),
              ),
            ],
          ),
        ),
      );
    }

    if (_reviews.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.star_border_rounded,
                  size: 56, color: Colors.amber.shade700),
              const SizedBox(height: 12),
              Text(
                'Belum ada rating',
                style: GoogleFonts.inter(
                    fontSize: 17, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 6),
              Text(
                'Ulasan dari customer akan tampil di sini.',
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(color: AppColors.textSecondary),
              ),
            ],
          ),
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _loadReviews,
      child: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: _reviews.length + 1,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          if (index == _reviews.length) {
            if (_currentPage >= _lastPage) return const SizedBox(height: 16);
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Center(
                child: _isLoadingMore
                    ? const CircularProgressIndicator(color: AppColors.primary)
                    : TextButton.icon(
                        onPressed: () => _loadReviews(loadMore: true),
                        icon: const Icon(Icons.expand_more_rounded),
                        label: const Text('Muat ulasan lainnya'),
                      ),
              ),
            );
          }
          return _reviewTile(_reviews[index]);
        },
      ),
    );
  }

  Widget _reviewTile(Map<String, dynamic> review) {
    final customer = review['customer'] is Map
        ? Map<String, dynamic>.from(review['customer'] as Map)
        : <String, dynamic>{};
    final order = review['order'] is Map
        ? Map<String, dynamic>.from(review['order'] as Map)
        : <String, dynamic>{};
    final customerName = customer['name']?.toString() ?? 'Customer';
    final rating = int.tryParse(review['rating']?.toString() ?? '') ?? 0;
    final comment = review['comment']?.toString().trim() ?? '';
    final orderNumber = order['order_number']?.toString();

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 21,
                backgroundColor: AppColors.primary.withValues(alpha: 0.1),
                child: Text(
                  customerName.trim().isEmpty
                      ? 'C'
                      : customerName.trim()[0].toUpperCase(),
                  style: GoogleFonts.inter(
                      color: AppColors.primary, fontWeight: FontWeight.w700),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      customerName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.inter(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      _dateLabel(review['created_at']),
                      style: GoogleFonts.inter(
                          fontSize: 12, color: AppColors.textSecondary),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.star_rounded, size: 18, color: Colors.amber),
              Text('$rating',
                  style: GoogleFonts.inter(fontWeight: FontWeight.w700)),
            ],
          ),
          if (orderNumber != null && orderNumber.isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(
              'Pesanan $orderNumber',
              style: GoogleFonts.inter(
                  fontSize: 12, color: AppColors.textSecondary),
            ),
          ],
          const SizedBox(height: 10),
          Text(
            comment.isEmpty ? 'Customer tidak menambahkan komentar.' : comment,
            style: GoogleFonts.inter(
              fontSize: 14,
              height: 1.45,
              color: comment.isEmpty ? AppColors.textMuted : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
