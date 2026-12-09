// ignore_for_file: prefer_const_constructors

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:latlong2/latlong.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_radius.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/routes/app_routes.dart';
import '../../core/routes/route_args.dart';
import '../../models/additional_cost_model.dart';
import '../../models/order_model.dart';
import '../../repositories/order_repository.dart';
import '../../repositories/payment_repository.dart';
import '../../core/utils/app_feedback.dart';
import '../../core/constants/app_spacing.dart';

class CustomerOrderTrackingScreen extends StatefulWidget {
  const CustomerOrderTrackingScreen({super.key});

  @override
  State<CustomerOrderTrackingScreen> createState() =>
      _CustomerOrderTrackingScreenState();
}

class _CustomerOrderTrackingScreenState
    extends State<CustomerOrderTrackingScreen> {
  final MapController _mapController = MapController();
  Timer? _pollingTimer;

  bool _isLoading = true;
  OrderModel? _realOrder;
  List<AdditionalCostModel> _additionalCosts = [];
  bool _processingCost = false;
  bool _isProcessingPayment = false;
  String? _errorMessage;
  bool _initialized = false;
  final _repository = OrderRepository();
  final _paymentRepository = PaymentRepository();

  LatLng? get _customerPoint {
    final order = _realOrder;
    final lat = order?.latitude;
    final lng = order?.longitude;
    return lat != null && lng != null ? LatLng(lat, lng) : null;
  }

  LatLng? get _technicianPoint {
    final profile = _realOrder?.technician?.technicianProfile;
    final lat = profile?.currentLatitude;
    final lng = profile?.currentLongitude;
    return lat != null && lng != null ? LatLng(lat, lng) : null;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _initRealTracking();
  }

  void _initRealTracking() async {
    if (_initialized) return;
    _initialized = true;
    final rawArgs = RouteArgs.of<OrderModel>(context) ?? RouteArgs.map(context);
    if (rawArgs is OrderModel) {
      _realOrder = rawArgs;
      _isLoading = false;
      _fetchRealOrderDetails(rawArgs.id);
    } else if (rawArgs is Map<String, dynamic> && rawArgs['id'] != null) {
      final id = int.tryParse(rawArgs['id'].toString()) ?? 1;
      _fetchRealOrderDetails(id);
    } else {
      try {
        final rows = await _repository.getOrders();
        final orders = rows
            .map((r) => OrderModel.fromJson(Map<String, dynamic>.from(r)))
            .toList();
        if (orders.isNotEmpty && mounted) {
          setState(() {
            _realOrder = orders.first;
            _isLoading = false;
          });
          _fetchRealOrderDetails(orders.first.id);
        }
      } catch (_) {}
      if (mounted) setState(() => _isLoading = false);
    }

    _pollingTimer?.cancel();
    _pollingTimer = Timer.periodic(const Duration(seconds: 8), (_) {
      final current = _realOrder;
      if (current != null && mounted) {
        _fetchRealOrderDetails(current.id, isBackground: true);
      }
    });
  }

  Future<void> _fetchRealOrderDetails(int orderId,
      {bool isBackground = false}) async {
    if (!isBackground) {
      setState(() {
        _isLoading = true;
        _errorMessage = null;
      });
    }

    try {
      final res = await _repository.getOrder(orderId);
      List<AdditionalCostModel> latestCosts = _additionalCosts;
      try {
        final costRes = await _repository.getAdditionalCosts(orderId);
        final costRows = costRes is Map
            ? costRes['data']
            : (costRes is List ? costRes : null);
        if (costRows is List) {
          latestCosts = costRows
              .whereType<Map>()
              .map((c) =>
                  AdditionalCostModel.fromJson(Map<String, dynamic>.from(c)))
              .toList();
        }
      } catch (_) {}

      if (res is Map && res['success'] == true && res['data'] != null) {
        if (!mounted) return;
        final parsed =
            OrderModel.fromJson(Map<String, dynamic>.from(res['data'] as Map));
        if (parsed.isCompleted || parsed.isCancelled) {
          _pollingTimer?.cancel();
        }
        setState(() {
          _realOrder = parsed;
          _additionalCosts =
              latestCosts.isNotEmpty ? latestCosts : parsed.additionalCosts;
          _isLoading = false;
        });
      } else {
        if (!isBackground && mounted) {
          setState(() => _isLoading = false);
        }
      }
    } catch (e) {
      if (!isBackground && mounted) {
        setState(() {
          _isLoading = false;
          _errorMessage = e.toString().replaceFirst('Exception: ', '');
        });
      }
    }
  }

  @override
  void dispose() {
    _pollingTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final order = _realOrder;
    final String statusStr = order?.status ?? 'pending';
    final technician = order?.technician;
    final bool hasTechnician =
        technician != null && (technician.name.isNotEmpty);

    // Sequence:
    // 0: Mencari Teknisi
    // 1: Pesanan Diterima
    // 2: Teknisi Berangkat (on_the_way)
    // 3: Tiba di Lokasi (arrived)
    // 4: Sedang Mengerjakan Servis (in_progress)
    // 5: Servis Selesai (completed)
    final int activeStep = switch (statusStr) {
      'pending' => hasTechnician ? 1 : 0,
      'accepted' => 1,
      'on_the_way' => 2,
      'arrived' => 3,
      'in_progress' => 4,
      'completed' => 5,
      _ => 0,
    };

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(order != null
            ? 'Lacak Pesanan ${order.orderNumber}'
            : 'Lacak Pesanan'),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          if (order != null)
            IconButton(
              icon: const Icon(Icons.refresh_rounded),
              onPressed: () => _fetchRealOrderDetails(order.id),
              tooltip: 'Perbarui Status',
            ),
        ],
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(color: AppColors.primary))
          : order == null
              ? Center(
                  child: Padding(
                    padding: AppSpacing.allXxl,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                            _errorMessage != null
                                ? Icons.error_outline_rounded
                                : Icons.inbox_outlined,
                            size: 48,
                            color: _errorMessage != null
                                ? AppColors.danger
                                : AppColors.textSecondary),
                        const SizedBox(height: 12),
                        Text(
                          _errorMessage ??
                              'Tidak ada data pesanan aktif untuk dilacak.',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.inter(
                              fontSize: 13, color: AppColors.textSecondary),
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                            onPressed: () {
                              _initialized = false;
                              _initRealTracking();
                            },
                            child: const Text('Coba Lagi')),
                      ],
                    ),
                  ),
                )
              : RefreshIndicator(
                  onRefresh: () async {
                    await _fetchRealOrderDetails(order.id);
                  },
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: AppSpacing.allLg,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // ── Zoomable OpenStreetMap Live Map ────────────────────────
                        _buildOpenStreetMapCard(hasTechnician: hasTechnician),
                        const SizedBox(height: 16),

                        // ── Status Banner ──────────────────────────────────────────
                        _buildStatusBanner(
                          activeStep: activeStep,
                          hasTechnician: hasTechnician,
                          statusStr: statusStr,
                          isPaid: order.isPaid,
                        ),
                        const SizedBox(height: 16),

                        // ── Active Servicing Indicator Card (In Progress) ──────────
                        if (statusStr == 'in_progress') ...[
                          Container(
                            padding: AppSpacing.allLg,
                            decoration: BoxDecoration(
                              color: AppColors.paleOrange,
                              borderRadius: AppRadius.large,
                              border: Border.all(
                                  color: AppColors.primary, width: 1.5),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 44,
                                  height: 44,
                                  decoration: const BoxDecoration(
                                      color: AppColors.primary,
                                      shape: BoxShape.circle),
                                  child: const Icon(Icons.handyman_rounded,
                                      color: Colors.white, size: 24),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text('Teknisi Sedang Mengerjakan Servis',
                                          style: GoogleFonts.inter(
                                              fontSize: 14,
                                              fontWeight: FontWeight.bold,
                                              color: AppColors.primary)),
                                      const SizedBox(height: 2),
                                      Text(
                                          'Kompor gas Anda sedang dalam proses perbaikan di lokasi.',
                                          style: GoogleFonts.inter(
                                              fontSize: 12,
                                              color: AppColors.textSecondary)),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),
                        ],

                        // ── Timeline ───────────────────────────────────────────────
                        if (statusStr != 'cancelled') ...[
                          _buildTimeline(
                              activeStep: activeStep,
                              hasTechnician: hasTechnician,
                              status: statusStr),
                          const SizedBox(height: 16),
                        ],

                        // ── Technician Card ────────────────────────────────────────
                        _buildTechnicianCard(
                            technicianName: technician?.name,
                            technicianPhone: technician?.phone,
                            hasTechnician: hasTechnician,
                            context: context),
                        const SizedBox(height: 16),

                        // ── Biaya Tambahan & Total Pembayaran ──────────────────────
                        _buildAdditionalCostsAndSummaryCard(order),

                        if (!order.isPaid && statusStr != 'cancelled') ...[
                          const SizedBox(height: 12),
                          SizedBox(
                            width: double.infinity,
                            height: 48,
                            child: ElevatedButton.icon(
                              onPressed: _isProcessingPayment
                                  ? null
                                  : () => _openPayDialog(order),
                              icon: _isProcessingPayment
                                  ? const SizedBox(
                                      width: 18,
                                      height: 18,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: Colors.white,
                                      ),
                                    )
                                  : Icon(
                                      order.paymentMethod == 'qris'
                                          ? Icons.qr_code_2_rounded
                                          : Icons.payments_rounded,
                                      color: Colors.white,
                                    ),
                              label: Text(
                                _isProcessingPayment
                                    ? 'Memproses Pembayaran...'
                                    : order.paymentMethod == 'qris'
                                        ? 'Bayar Sekarang (QRIS)'
                                        : 'Bayar Tunai (Cash)',
                                style: GoogleFonts.inter(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF16A34A),
                                shape: RoundedRectangleBorder(
                                  borderRadius: AppRadius.extraSmall,
                                ),
                              ),
                            ),
                          ),
                        ],
                        if (!['completed', 'cancelled']
                            .contains(statusStr)) ...[
                          const SizedBox(height: 12),
                          SizedBox(
                            width: double.infinity,
                            child: OutlinedButton(
                              onPressed: () => _cancelOrder(order.id),
                              child: const Text('Batalkan pesanan'),
                            ),
                          ),
                        ],

                        // ── Button Beri Ulasan (hanya saat pesanan selesai) ──────
                        if (statusStr == 'completed') ...[
                          const SizedBox(height: 20),
                          if (order.review != null)
                            Container(
                              width: double.infinity,
                              padding: AppSpacing.allLg,
                              decoration: BoxDecoration(
                                color: Colors.green.shade50,
                                borderRadius: AppRadius.large,
                                border:
                                    Border.all(color: Colors.green.shade200),
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.verified_rounded,
                                      color: Colors.green.shade700),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      'Terima kasih! Ulasan Anda (${order.review!.rating} ★) sudah terkirim.',
                                      style: GoogleFonts.inter(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.green.shade800,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            )
                          else
                            SizedBox(
                              width: double.infinity,
                              height: 52,
                              child: ElevatedButton.icon(
                                onPressed: () async {
                                  final reviewed = await Navigator.pushNamed(
                                    context,
                                    AppRoutes.customerReview,
                                    arguments: {'orderId': order.id},
                                  );
                                  if (reviewed == true && mounted) {
                                    _fetchRealOrderDetails(order.id);
                                  }
                                },
                                icon: const Icon(Icons.star_rounded,
                                    color: Colors.amber),
                                label: Text(
                                  'Beri Ulasan Teknisi',
                                  style: GoogleFonts.inter(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white),
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.primary,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: AppRadius.extraSmall),
                                ),
                              ),
                            ),
                        ],
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ),
    );
  }

  Future<void> _handleAdditionalCostDecision(
    OrderModel order,
    AdditionalCostModel cost, {
    required bool approve,
  }) async {
    if (_processingCost) return;
    setState(() => _processingCost = true);
    try {
      if (approve) {
        await _repository.approveAdditionalCost(order.id, cost.id);
      } else {
        await _repository.rejectAdditionalCost(order.id, cost.id);
      }
      await _fetchRealOrderDetails(order.id);
      if (!mounted) return;
      AppFeedback.success(
        context,
        approve
            ? 'Biaya tambahan disetujui dan masuk ke total pembayaran.'
            : 'Biaya tambahan ditolak.',
      );
    } catch (error) {
      if (!mounted) return;
      AppFeedback.error(
        context,
        'Gagal memproses biaya tambahan: ${error.toString().replaceFirst('Exception: ', '')}',
      );
    } finally {
      if (mounted) setState(() => _processingCost = false);
    }
  }

  Widget _buildAdditionalCostsAndSummaryCard(OrderModel order) {
    final costs =
        _additionalCosts.isNotEmpty ? _additionalCosts : order.additionalCosts;
    final hasPendingCost = costs.any((c) => c.isPending);

    return Container(
      width: double.infinity,
      padding: AppSpacing.allLg,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: AppRadius.large,
        border: Border.all(
          color: hasPendingCost ? AppColors.primary : AppColors.cardBorder,
          width: hasPendingCost ? 1.5 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Rincian Pembayaran',
                  style: GoogleFonts.inter(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: order.isPaid
                      ? Colors.green.shade50
                      : const Color(0xFFFFF7ED),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  order.isPaid ? 'Lunas' : 'Belum Lunas',
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: order.isPaid
                        ? Colors.green.shade700
                        : AppColors.primary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          _priceSummaryRow(
            'Subtotal Layanan & Tambahan',
            AppConstants.formatCurrency(order.subtotal),
          ),
          if (order.transportFee > 0)
            _priceSummaryRow(
              'Biaya Transport',
              AppConstants.formatCurrency(order.transportFee),
            ),
          const Divider(height: 18),
          _priceSummaryRow(
            'Total Pembayaran',
            AppConstants.formatCurrency(order.totalAmount),
            bold: true,
          ),
          if (costs.isNotEmpty) ...[
            const Divider(height: 22),
            Text(
              hasPendingCost
                  ? 'Konfirmasi Biaya Tambahan dari Teknisi'
                  : 'Riwayat Biaya Tambahan',
              style: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: hasPendingCost ? AppColors.primary : Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            ...costs.map((cost) {
              final Color badgeBg;
              final Color badgeFg;
              final String badgeText;
              if (cost.isApproved) {
                badgeBg = Colors.green.shade50;
                badgeFg = Colors.green.shade700;
                badgeText = 'Disetujui';
              } else if (cost.isRejected) {
                badgeBg = Colors.red.shade50;
                badgeFg = Colors.red.shade700;
                badgeText = 'Ditolak';
              } else {
                badgeBg = const Color(0xFFFFF7ED);
                badgeFg = AppColors.primary;
                badgeText = 'Menunggu Konfirmasi';
              }

              return Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: cost.isPending
                        ? AppColors.primary.withValues(alpha: 0.4)
                        : AppColors.cardBorder,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            cost.title,
                            style: GoogleFonts.inter(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          AppConstants.formatCurrency(cost.amount),
                          style: GoogleFonts.inter(
                            fontSize: 13,
                            fontWeight: FontWeight.w800,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                    if (cost.description != null &&
                        cost.description!.trim().isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        cost.description!,
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${cost.quantity} × ${AppConstants.formatCurrency(cost.unitPrice)}',
                          style: GoogleFonts.inter(
                            fontSize: 11,
                            color: AppColors.textMuted,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: badgeBg,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            badgeText,
                            style: GoogleFonts.inter(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w700,
                              color: badgeFg,
                            ),
                          ),
                        ),
                      ],
                    ),
                    if (cost.isPending) ...[
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: _processingCost
                                  ? null
                                  : () => _handleAdditionalCostDecision(
                                        order,
                                        cost,
                                        approve: false,
                                      ),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: AppColors.danger,
                                side: const BorderSide(color: AppColors.danger),
                                padding:
                                    const EdgeInsets.symmetric(vertical: 8),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              child: const Text('Tolak'),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: _processingCost
                                  ? null
                                  : () => _handleAdditionalCostDecision(
                                        order,
                                        cost,
                                        approve: true,
                                      ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF16A34A),
                                foregroundColor: Colors.white,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 8),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              child: const Text('Setujui'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              );
            }),
          ],
        ],
      ),
    );
  }

  Widget _priceSummaryRow(String label, String value, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: GoogleFonts.inter(
                fontSize: bold ? 13.5 : 12.5,
                fontWeight: bold ? FontWeight.w800 : FontWeight.w500,
                color: bold ? Colors.black : AppColors.textSecondary,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Text(
            value,
            textAlign: TextAlign.right,
            style: GoogleFonts.inter(
              fontSize: bold ? 14 : 13,
              fontWeight: bold ? FontWeight.w800 : FontWeight.w600,
              color: bold ? AppColors.primary : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _cancelOrder(int orderId) async {
    final confirmed = await AppFeedback.confirm(
      context,
      title: 'Batalkan pesanan?',
      message: 'Apakah Anda yakin ingin membatalkan pesanan ini?',
      confirmLabel: 'Ya, Batalkan',
    );
    if (!confirmed || !mounted) return;
    try {
      await _repository.cancelOrder(orderId, {
        'reason': 'Dibatalkan oleh pelanggan melalui aplikasi.',
      });
      await _fetchRealOrderDetails(orderId);
      if (mounted) AppFeedback.success(context, 'Pesanan berhasil dibatalkan.');
    } catch (error) {
      if (mounted) {
        AppFeedback.error(context, 'Gagal membatalkan pesanan: $error');
      }
    }
  }

  Future<void> _openPayDialog(OrderModel order) async {
    final String method = order.paymentMethod == 'qris' ? 'qris' : 'cash';

    if (method == 'cash') {
      final confirmed = await showModalBottomSheet<bool>(
        context: context,
        backgroundColor: Colors.white,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        builder: (ctx) => SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: const Color(0xFFDCFCE7),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.payments_rounded,
                          color: Color(0xFF16A34A), size: 24),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Pembayaran Tunai (Cash)',
                            style: GoogleFonts.inter(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Text(
                            'Pesanan #${order.orderNumber}',
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColors.cardBorder),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total Tagihan',
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          color: AppColors.textSecondary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        AppConstants.formatCurrency(order.totalAmount),
                        style: GoogleFonts.inter(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Silakan bayarkan uang tunai langsung kepada teknisi setelah pengerjaan selesai. Teknisi akan mengonfirmasi penerimaan pembayaran.',
                  style: GoogleFonts.inter(
                    fontSize: 12.5,
                    height: 1.4,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(ctx, false),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 13),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text('Tutup'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      flex: 2,
                      child: ElevatedButton(
                        onPressed: () => Navigator.pop(ctx, true),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF16A34A),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 13),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'Konfirmasi Bayar Tunai',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
      if (confirmed != true || !mounted) return;

      setState(() => _isProcessingPayment = true);
      try {
        await _paymentRepository.checkout(
          orderId: order.id,
          paymentMethod: 'cash',
        );
        if (!mounted) return;
        AppFeedback.success(
          context,
          'Instruksi pembayaran tunai dibuat. Silakan bayar ke teknisi.',
        );
        await _fetchRealOrderDetails(order.id);
      } catch (error) {
        if (!mounted) return;
        AppFeedback.error(
          context,
          'Gagal membuat pembayaran tunai: ${error.toString().replaceFirst('Exception: ', '')}',
        );
      } finally {
        if (mounted) setState(() => _isProcessingPayment = false);
      }
      return;
    }

    // Method == 'qris'
    setState(() => _isProcessingPayment = true);
    try {
      final res = await _paymentRepository.checkout(
        orderId: order.id,
        paymentMethod: 'qris',
      );
      if (!mounted) return;
      setState(() => _isProcessingPayment = false);

      if (res is Map && res['data'] is Map) {
        final data = Map<String, dynamic>.from(res['data'] as Map);
        final payment = data['payment'] is Map
            ? Map<String, dynamic>.from(data['payment'] as Map)
            : <String, dynamic>{};
        final qris = data['qris'] is Map
            ? Map<String, dynamic>.from(data['qris'] as Map)
            : null;
        final qrString = qris?['qr_string']?.toString() ??
            payment['qris_qr_string']?.toString() ??
            '';
        final qrUrl = qris?['qr_url']?.toString() ??
            payment['qris_qr_url']?.toString() ??
            '';
        final payId = int.tryParse(payment['id']?.toString() ?? '') ?? 0;

        if ((qrString.isEmpty && qrUrl.isEmpty) || payId == 0) {
          AppFeedback.error(
            context,
            'QRIS belum tersedia dari gateway pembayaran.',
          );
          return;
        }

        await showModalBottomSheet<void>(
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.white,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          builder: (ctx) {
            bool checking = false;
            return StatefulBuilder(
              builder: (ctx, setSheetState) => SafeArea(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: AppColors.primaryLight,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Icon(Icons.qr_code_2_rounded,
                                color: AppColors.primary, size: 22),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Scan QRIS untuk Membayar',
                                  style: GoogleFonts.inter(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                Text(
                                  'Pesanan #${order.orderNumber}',
                                  style: GoogleFonts.inter(
                                    fontSize: 11.5,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            onPressed: () => Navigator.pop(ctx),
                            icon: const Icon(Icons.close_rounded),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppColors.cardBorder),
                        ),
                        child: qrString.isNotEmpty
                            ? QrImageView(
                                data: qrString,
                                version: QrVersions.auto,
                                size: 200,
                              )
                            : Image.network(
                                qrUrl,
                                width: 200,
                                height: 200,
                                fit: BoxFit.contain,
                              ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        AppConstants.formatCurrency(order.totalAmount),
                        style: GoogleFonts.inter(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Scan menggunakan GoPay, OVO, DANA, ShopeePay, atau Mobile Banking',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.inter(
                          fontSize: 11.5,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () => Navigator.pop(ctx),
                              style: OutlinedButton.styleFrom(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 13),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: const Text('Tutup'),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            flex: 2,
                            child: ElevatedButton(
                              onPressed: checking
                                  ? null
                                  : () async {
                                      setSheetState(() => checking = true);
                                      try {
                                        final statusRes =
                                            await _paymentRepository
                                                .getPaymentStatus(payId);
                                        if (!ctx.mounted) return;
                                        final status = statusRes is Map &&
                                                statusRes['data'] is Map
                                            ? statusRes['data']
                                                    ['payment_status']
                                                ?.toString()
                                            : null;
                                        if (status == 'paid') {
                                          Navigator.pop(ctx);
                                          if (mounted) {
                                            AppFeedback.success(context,
                                                'Pembayaran QRIS berhasil!');
                                            await _fetchRealOrderDetails(
                                                order.id);
                                          }
                                        } else {
                                          ScaffoldMessenger.of(ctx)
                                              .showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                'Status saat ini: ${status ?? 'pending'}. Selesaikan scan QRIS lalu cek ulang.',
                                              ),
                                            ),
                                          );
                                        }
                                      } finally {
                                        if (ctx.mounted) {
                                          setSheetState(() => checking = false);
                                        }
                                      }
                                    },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primary,
                                foregroundColor: Colors.white,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 13),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: checking
                                  ? const SizedBox(
                                      width: 18,
                                      height: 18,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: Colors.white,
                                      ),
                                    )
                                  : const Text(
                                      'Cek Status Pembayaran',
                                      style: TextStyle(
                                          fontWeight: FontWeight.w700),
                                    ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      }
    } catch (error) {
      if (mounted) {
        setState(() => _isProcessingPayment = false);
        AppFeedback.error(
          context,
          'Gagal membuat pembayaran QRIS: ${error.toString().replaceFirst('Exception: ', '')}',
        );
      }
    }
  }

  Widget _buildOpenStreetMapCard({required bool hasTechnician}) {
    final customerPoint = _customerPoint;
    final technicianPoint = _technicianPoint;
    final center = customerPoint ?? technicianPoint;
    if (center == null) {
      return Container(
        height: 240,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.trackingSoft,
          borderRadius: AppRadius.large,
        ),
        child: const Text('Lokasi pesanan belum tersedia'),
      );
    }
    return Container(
      width: double.infinity,
      height: 240,
      decoration: BoxDecoration(
        borderRadius: AppRadius.large,
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: ClipRRect(
        borderRadius: AppRadius.large,
        child: Stack(
          children: [
            FlutterMap(
              mapController: _mapController,
              options: MapOptions(
                initialCenter: center,
                initialZoom: 14,
                interactionOptions: const InteractionOptions(
                  flags: InteractiveFlag.all,
                ),
              ),
              children: [
                TileLayer(
                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.klikkompor.mobile',
                ),
                if (technicianPoint != null && customerPoint != null)
                  PolylineLayer(
                    polylines: [
                      Polyline(
                        points: [technicianPoint, customerPoint],
                        strokeWidth: 4,
                        color: AppColors.primary,
                      ),
                    ],
                  ),
                MarkerLayer(
                  markers: [
                    if (technicianPoint != null)
                      Marker(
                        point: technicianPoint,
                        width: 48,
                        height: 48,
                        child: const DecoratedBox(
                          decoration: BoxDecoration(
                              color: AppColors.primary, shape: BoxShape.circle),
                          child: Icon(Icons.handyman_rounded,
                              color: Colors.white, size: 24),
                        ),
                      ),
                    if (customerPoint != null)
                      Marker(
                        point: customerPoint,
                        width: 48,
                        height: 48,
                        child: const DecoratedBox(
                          decoration: BoxDecoration(
                              color: Colors.blue, shape: BoxShape.circle),
                          child: Icon(Icons.person_rounded,
                              color: Colors.white, size: 24),
                        ),
                      ),
                  ],
                ),
              ],
            ),
            Positioned(
              top: 12,
              left: 12,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.75),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Icon(
                      technicianPoint != null
                          ? Icons.radar_rounded
                          : Icons.search_rounded,
                      color: technicianPoint != null
                          ? Colors.greenAccent
                          : Colors.orangeAccent,
                      size: 14,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      technicianPoint != null
                          ? 'GPS Live Tracking (Zoom Enabled)'
                          : hasTechnician
                              ? 'Lokasi Teknisi Menunggu Update GPS'
                              : 'Mencari Teknisi Terdekat...',
                      style: GoogleFonts.inter(
                          fontSize: 11,
                          color: Colors.white,
                          fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              bottom: 12,
              right: 12,
              child: Column(
                children: [
                  FloatingActionButton.small(
                    heroTag: 'zoomIn',
                    backgroundColor: Colors.white,
                    child: const Icon(Icons.add, color: Colors.black),
                    onPressed: () {
                      try {
                        final zoom = _mapController.camera.zoom;
                        _mapController.move(
                            _mapController.camera.center, zoom + 1);
                      } catch (_) {}
                    },
                  ),
                  const SizedBox(height: 4),
                  FloatingActionButton.small(
                    heroTag: 'zoomOut',
                    backgroundColor: Colors.white,
                    child: const Icon(Icons.remove, color: Colors.black),
                    onPressed: () {
                      try {
                        final zoom = _mapController.camera.zoom;
                        _mapController.move(
                            _mapController.camera.center, zoom - 1);
                      } catch (_) {}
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

  Widget _buildStatusBanner({
    required int activeStep,
    required bool hasTechnician,
    required String statusStr,
    required bool isPaid,
  }) {
    if (statusStr == 'cancelled') {
      return Container(
        width: double.infinity,
        padding: AppSpacing.all18,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFFDC2626), Color(0xFFEF4444)],
          ),
          borderRadius: AppRadius.large,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Pesanan Dibatalkan',
              style: GoogleFonts.inter(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: Colors.white),
            ),
            const SizedBox(height: 6),
            Text(
              'Pesanan ini telah dibatalkan.',
              style: GoogleFonts.inter(fontSize: 12.5, color: Colors.white70),
            ),
          ],
        ),
      );
    }

    final titles = [
      'Mencari Teknisi Terdekat...',
      'Pesanan Diterima Teknisi',
      'Teknisi Sedang Berangkat',
      'Teknisi Tiba di Lokasi',
      'Teknisi Sedang Mengerjakan Servis',
      isPaid ? 'Pesanan Selesai (Lunas)' : 'Servis Selesai',
    ];
    final subtitles = [
      'Sistem sedang menghubungkan pesanan Anda ke teknisi terdekat.',
      'Teknisi telah menerima dan mengonfirmasi pesanan Anda.',
      'Teknisi meluncur ke alamat Anda.',
      'Teknisi telah tiba di lokasi dan bersiap melakukan servis.',
      'Teknisi sedang melakukan perbaikan / servis kompor gas di lokasi Anda.',
      isPaid
          ? 'Terima kasih! Servis telah selesai dan pembayaran sudah lunas.'
          : 'Servis telah selesai. Silakan selesaikan pembayaran jika belum lunas.',
    ];

    final List<Color> gradientColors = statusStr == 'completed'
        ? [const Color(0xFF15803D), const Color(0xFF16A34A)]
        : hasTechnician
            ? [AppColors.primary, AppColors.primaryAccent]
            : [AppColors.trackingOrange, AppColors.trackingOrangeLight];

    return Container(
      width: double.infinity,
      padding: AppSpacing.all18,
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: gradientColors),
        borderRadius: AppRadius.large,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            titles[activeStep.clamp(0, titles.length - 1)],
            style: GoogleFonts.inter(
                fontSize: 17, fontWeight: FontWeight.w800, color: Colors.white),
          ),
          const SizedBox(height: 6),
          Text(subtitles[activeStep.clamp(0, subtitles.length - 1)],
              style: GoogleFonts.inter(fontSize: 12.5, color: Colors.white70)),
        ],
      ),
    );
  }

  Widget _buildTimeline(
      {required int activeStep,
      required bool hasTechnician,
      required String status}) {
    // Hijau = diterima/selesai, kuning pucat = menunggu (pending).
    final stepColor = AppColors.statusColor(status);
    final onStepColor =
        status == 'pending' ? AppColors.statusOnPending : Colors.white;
    final steps = [
      'Mencari Teknisi',
      'Pesanan Diterima',
      'Teknisi Berangkat',
      'Teknisi Tiba di Lokasi',
      'Sedang Mengerjakan Servis',
      'Servis Selesai',
    ];

    return Container(
      padding: AppSpacing.allLg,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: AppRadius.large,
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Status Pesanan Riil', style: AppTextStyles.bodyBold),
          const SizedBox(height: 14),
          ...steps.asMap().entries.map((e) {
            final idx = e.key;
            final label = e.value;
            final isDone = idx <= activeStep;
            final isLast = idx == steps.length - 1;

            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  children: [
                    Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isDone ? stepColor : AppColors.chipInactive,
                      ),
                      child: Icon(
                        isDone ? Icons.check_rounded : Icons.circle_outlined,
                        size: 14,
                        color: isDone ? onStepColor : AppColors.textMuted,
                      ),
                    ),
                    if (!isLast)
                      Container(
                        width: 2,
                        height: 28,
                        color: idx < activeStep
                            ? stepColor
                            : AppColors.chipInactive,
                      ),
                  ],
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 3),
                    child: Text(
                      label,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        fontWeight: isDone ? FontWeight.w700 : FontWeight.w400,
                        color: isDone
                            ? AppColors.textPrimary
                            : AppColors.textMuted,
                      ),
                    ),
                  ),
                ),
              ],
            );
          }),
        ],
      ),
    );
  }

  Widget _buildTechnicianCard({
    required String? technicianName,
    required String? technicianPhone,
    required bool hasTechnician,
    required BuildContext context,
  }) {
    if (!hasTechnician) {
      return Container(
        padding: AppSpacing.allLg,
        decoration: BoxDecoration(
          color: AppColors.paleOrange,
          borderRadius: AppRadius.large,
          border: Border.all(color: AppColors.trackingBorder),
        ),
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.trackingSoft,
              ),
              child: const Icon(Icons.search_rounded,
                  size: 28, color: AppColors.primary),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Mencari Teknisi Terdekat...',
                    style: GoogleFonts.inter(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Pesanan Anda sedang dihubungkan ke teknisi KlikKompor.',
                    style: GoogleFonts.inter(
                        fontSize: 12, color: AppColors.textSecondary),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      padding: AppSpacing.allLg,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: AppRadius.large,
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Row(
        children: [
          Container(
            width: 54,
            height: 54,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.trackingPale,
            ),
            child: const Icon(Icons.person_rounded,
                size: 30, color: AppColors.primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  technicianName ?? 'Teknisi Resmi',
                  style: GoogleFonts.inter(
                      fontSize: 15, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 2),
                Text('Teknisi Resmi KlikKompor',
                    style: GoogleFonts.inter(
                        fontSize: 13, color: AppColors.textSecondary)),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.chat_bubble_outline_rounded,
                color: AppColors.primary),
            onPressed: () {
              if (_realOrder != null) {
                Navigator.pushNamed(
                  context,
                  AppRoutes.customerChatDetail,
                  arguments: {
                    'orderId': _realOrder!.id,
                    'technicianName': technicianName ?? 'Teknisi',
                  },
                );
              } else {
                Navigator.pushNamed(context, AppRoutes.customerChat);
              }
            },
            tooltip: 'Chat Teknisi',
          ),
          IconButton(
            icon: const Icon(Icons.phone_outlined, color: Colors.green),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                    content:
                        Text('Menghubungi ${technicianPhone ?? "teknisi"}...')),
              );
            },
            tooltip: 'Telepon Teknisi',
          ),
        ],
      ),
    );
  }
}