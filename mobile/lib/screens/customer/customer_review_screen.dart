import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/constants/app_colors.dart';
import '../../core/routes/app_routes.dart';
import '../../repositories/review_repository.dart';
import '../../core/utils/app_feedback.dart';

class CustomerReviewScreen extends StatefulWidget {
  final int orderId;

  const CustomerReviewScreen({super.key, required this.orderId});
  @override
  State<CustomerReviewScreen> createState() => _CustomerReviewScreenState();
}

class _CustomerReviewScreenState extends State<CustomerReviewScreen> {
  int _rating = 0;
  int _serviceRating = 0;
  final TextEditingController _commentCtrl = TextEditingController();
  final TextEditingController _serviceCommentCtrl = TextEditingController();
  bool _isSubmitting = false;
  final _repository = ReviewRepository();

  @override
  void dispose() {
    _commentCtrl.dispose();
    _serviceCommentCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final canSubmit = _rating > 0 && _serviceRating > 0 && !_isSubmitting;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
          title: const Text('Beri Ulasan'), backgroundColor: Colors.white),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildRatingCard(
              icon: Icons.engineering_rounded,
              title: 'Bagaimana pelayanan teknisi?',
              subtitle: 'Beri rating dan ulasan untuk teknisi yang bertugas',
              rating: _rating,
              onSelect: (val) => setState(() => _rating = val),
              controller: _commentCtrl,
              hintText: 'Ceritakan pengalaman dengan teknisi (opsional)...',
            ),
            const SizedBox(height: 16),
            _buildRatingCard(
              icon: Icons.home_repair_service_rounded,
              title: 'Bagaimana kualitas layanan?',
              subtitle: 'Beri rating dan ulasan untuk layanan yang Anda pesan',
              rating: _serviceRating,
              onSelect: (val) => setState(() => _serviceRating = val),
              controller: _serviceCommentCtrl,
              hintText: 'Ceritakan hasil servis & layanan (opsional)...',
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 50,
              child: ElevatedButton(
                onPressed: !canSubmit
                    ? null
                    : () async {
                        setState(() => _isSubmitting = true);
                        final navigator = Navigator.of(context);
                        try {
                          await _repository.createReview(
                            orderId: widget.orderId,
                            rating: _rating,
                            comment: _commentCtrl.text.trim(),
                            serviceRating: _serviceRating,
                            serviceComment: _serviceCommentCtrl.text.trim(),
                          );
                          if (!mounted) return;
                          AppFeedback.success(this.context,
                              'Ulasan teknisi & layanan berhasil dikirim!');
                          if (navigator.canPop()) {
                            navigator.pop(true);
                          } else {
                            navigator.pushNamedAndRemoveUntil(
                                AppRoutes.customerHome, (r) => false);
                          }
                        } catch (e) {
                          if (!mounted) return;
                          AppFeedback.error(
                            this.context,
                            e.toString().replaceFirst('Exception: ', ''),
                          );
                        } finally {
                          if (mounted) setState(() => _isSubmitting = false);
                        }
                      },
                child: _isSubmitting
                    ? const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                            strokeWidth: 2.5, color: Colors.white))
                    : const Text('Kirim Ulasan'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRatingCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required int rating,
    required ValueChanged<int> onSelect,
    required TextEditingController controller,
    required String hintText,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: const BoxDecoration(
                shape: BoxShape.circle, color: Color(0xFFFFEFE2)),
            child: Icon(icon, size: 30, color: AppColors.primary),
          ),
          const SizedBox(height: 10),
          Text(
            title,
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(fontSize: 15.5, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style:
                GoogleFonts.inter(fontSize: 12, color: AppColors.textSecondary),
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              5,
              (i) => GestureDetector(
                onTap: () => onSelect(i + 1),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: Icon(
                    i < rating
                        ? Icons.star_rounded
                        : Icons.star_border_rounded,
                    size: 38,
                    color: AppColors.star,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            _ratingLabel(rating),
            style: GoogleFonts.inter(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppColors.star,
            ),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: controller,
            maxLines: 3,
            decoration: InputDecoration(
              hintText: hintText,
              border:
                  OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColors.cardBorder)),
              focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide:
                      const BorderSide(color: AppColors.primary, width: 2)),
              filled: true,
              fillColor: const Color(0xFFF8FAFC),
            ),
          ),
        ],
      ),
    );
  }

  String _ratingLabel(int rating) {
    switch (rating) {
      case 1:
        return 'Sangat Buruk';
      case 2:
        return 'Buruk';
      case 3:
        return 'Cukup';
      case 4:
        return 'Baik';
      case 5:
        return 'Sangat Baik';
      default:
        return 'Pilih rating';
    }
  }
}
