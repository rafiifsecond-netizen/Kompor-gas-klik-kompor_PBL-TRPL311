import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:latlong2/latlong.dart';
import '../../core/routes/route_args.dart';
import '../../core/constants/app_colors.dart';
import '../../core/utils/app_feedback.dart';
import '../../models/order_model.dart';
import '../../repositories/order_repository.dart';
import '../../repositories/payment_repository.dart';
import 'technician_chat_screen.dart';

class TechnicianOrderDetailScreen extends StatefulWidget {
  const TechnicianOrderDetailScreen({super.key});

  @override
  State<TechnicianOrderDetailScreen> createState() =>
      _TechnicianOrderDetailScreenState();
}

class _TechnicianOrderDetailScreenState
    extends State<TechnicianOrderDetailScreen> {
  final _repository = OrderRepository();
  final _paymentRepository = PaymentRepository();
  static const _stages = [
    'Pesanan Diterima',
    'Dalam Perjalanan',
    'Tiba di Lokasi',
    'Sedang Mengerjakan Servis',
    'Pesanan Selesai',
  ];

  Map<String, dynamic> _order = {};
  List<Map<String, dynamic>> _items = [];
  List<Map<String, dynamic>> _costs = [];
  List<Map<String, dynamic>> _services = [];
  int? _orderId;
  int _stage = 0;
  double _sliderPreview = 0;
  bool _initialized = false;
  bool _loading = false;
  bool _updatingStatus = false;
  bool _updatingService = false;
  String? _loadError;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) return;
    _initialized = true;
    final raw = RouteArgs.of<OrderModel>(context) ?? RouteArgs.map(context);
    final Map<String, dynamic> args = raw is OrderModel
        ? raw.toJson()
        : (raw is Map<String, dynamic> ? raw : const {});
    _order = Map<String, dynamic>.from(args);
    _orderId = _asInt(args['orderId'] ?? args['id']);
    _stage = _stageFor(args['status'] as String?);
    _sliderPreview = _stage.toDouble();
    final initialItems = args['items'];
    if (initialItems is List) {
      _items = initialItems.whereType<Map>().map(_map).toList();
    }
    if (_orderId != null) _loadOrderData();
  }

  int _stageFor(String? status) => switch (status) {
        'on_the_way' => 1,
        'arrived' => 2,
        'in_progress' => 3,
        'completed' => 4,
        _ => 0,
      };

  // Warna status pesanan: hijau (diterima/selesai), kuning pucat (menunggu),
  // merah (dibatalkan/ditolak). Lihat AppColors.statusColor.
  String? get _statusValue => _order['status'] as String?;
  Color get _statusColor => AppColors.statusColor(_statusValue);
  Color get _onStatusColor =>
      _statusValue == 'pending' ? AppColors.statusOnPending : Colors.white;
  Color get _statusTextColor =>
      _statusValue == 'pending' ? AppColors.statusOnPending : _statusColor;
  Color get _statusLightColor => switch (_statusValue) {
        'pending' => AppColors.warningLight,
        'cancelled' || 'canceled' || 'rejected' => AppColors.dangerLight,
        _ => AppColors.successLight,
      };

  Future<void> _loadOrderData() async {
    final id = _orderId;
    if (id == null) return;
    setState(() {
      _loading = true;
      _loadError = null;
    });
    try {
      final detailResponse = await _repository.getOrder(id);
      dynamic costsResponse;
      dynamic servicesResponse;
      try {
        costsResponse = await _repository.getAdditionalCosts(id);
      } catch (_) {}
      try {
        servicesResponse = await _repository.getServices();
      } catch (_) {}
      if (!mounted) return;
      final detail = detailResponse is Map && detailResponse['data'] is Map
          ? _map(detailResponse['data'] as Map)
          : <String, dynamic>{};
      setState(() {
        if (detail.isNotEmpty) {
          _order = {..._order, ...detail};
          final rows = detail['items'];
          if (rows is List) _items = rows.whereType<Map>().map(_map).toList();
          _stage = _stageFor(detail['status'] as String?);
          _sliderPreview = _stage.toDouble();
        }
        final costRows = costsResponse is Map
            ? costsResponse['data']
            : (costsResponse is List ? costsResponse : null);
        if (costRows is List) {
          _costs = costRows.whereType<Map>().map(_map).toList();
        }
        final serviceRows = servicesResponse is Map
            ? servicesResponse['data']
            : (servicesResponse is List ? servicesResponse : null);
        if (serviceRows is List) {
          _services = serviceRows.whereType<Map>().map(_map).toList();
        }
        _loading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _loadError = error.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final customer = _relationName(_order['customer']) ??
        _order['customer_name'] as String? ??
        _order['customerName'] as String? ??
        'Pelanggan';
    final address = _order['address'] as String? ??
        _order['addressText'] as String? ??
        'Alamat pelanggan belum tersedia';
    final orderNumber = _order['order_number'] as String? ??
        _order['orderNumber'] as String? ??
        '-';
    final customerPoint = _point(_order['latitude'], _order['longitude']);
    final technicianPoint = _point(
      _order['technician_latitude'] ?? _order['technicianLatitude'],
      _order['technician_longitude'] ?? _order['technicianLongitude'],
    );
    final serviceAmount = _serviceAmount;
    final approvedCosts = _costs
        .where((cost) => cost['status'] == 'approved')
        .fold<double>(0, (sum, cost) => sum + _number(cost['subtotal']));
    final transportFee = _number(_order['transport_fee']);
    final commissionRecord = _order['commission_record'] is Map
        ? _map(_order['commission_record'] as Map)
        : const <String, dynamic>{};
    final commissionRate = _number(
      commissionRecord['commission_percentage'] ??
          commissionRecord['commissionPercentage'] ??
          5,
    );
    final billableServiceAmount = serviceAmount + approvedCosts;
    final platformDeduction = billableServiceAmount * commissionRate / 100;
    final customerTotal = billableServiceAmount + transportFee;
    final netEarnings =
        billableServiceAmount + transportFee - platformDeduction;
    final serviceLabel = _serviceLabel;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0.5,
        leading: IconButton(
          tooltip: 'Kembali',
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_rounded, color: Colors.black),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Tracking & Detail Pesanan',
              style: GoogleFonts.inter(
                color: Colors.black,
                fontWeight: FontWeight.w800,
                fontSize: 16,
              ),
            ),
            Text(
              orderNumber,
              style: GoogleFonts.inter(
                color: AppColors.textSecondary,
                fontSize: 11.5,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        actions: [
          if (_orderId != null)
            IconButton(
              tooltip: 'Muat ulang',
              onPressed: _loading ? null : _loadOrderData,
              icon: const Icon(Icons.refresh_rounded, color: Colors.black87),
            ),
        ],
      ),
      body: Column(
        children: [
          if (_loading) const LinearProgressIndicator(minHeight: 2),
          Expanded(
            child: RefreshIndicator(
              onRefresh: _loadOrderData,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── Peta Lokasi ─────────────────────────────────────────
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: SizedBox(
                        height: 200,
                        child: Stack(
                          children: [
                            Positioned.fill(
                              child: FlutterMap(
                                options: MapOptions(
                                  initialCenter: _mapCenter(
                                      technicianPoint, customerPoint),
                                  initialZoom: 13,
                                  interactionOptions: const InteractionOptions(
                                    flags: InteractiveFlag.all &
                                        ~InteractiveFlag.rotate,
                                  ),
                                ),
                                children: [
                                  TileLayer(
                                    urlTemplate:
                                        'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                                    userAgentPackageName:
                                        'com.klikkompor.mobile',
                                  ),
                                  if (technicianPoint != null &&
                                      customerPoint != null)
                                    PolylineLayer(
                                      polylines: [
                                        Polyline(
                                          points: [
                                            technicianPoint,
                                            customerPoint
                                          ],
                                          strokeWidth: 4,
                                          color: AppColors.primary,
                                        ),
                                      ],
                                    ),
                                  MarkerLayer(
                                    markers: [
                                      if (customerPoint != null)
                                        Marker(
                                          point: customerPoint,
                                          width: 44,
                                          height: 48,
                                          child: const Icon(Icons.location_pin,
                                              color: Color(0xFFE53935),
                                              size: 42),
                                        ),
                                      if (technicianPoint != null)
                                        Marker(
                                          point: technicianPoint,
                                          width: 44,
                                          height: 48,
                                          child: const Icon(
                                              Icons.handyman_rounded,
                                              color: AppColors.primary,
                                              size: 38),
                                        ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            Positioned(
                              top: 10,
                              left: 10,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 5),
                                decoration: BoxDecoration(
                                  color: Colors.black.withValues(alpha: 0.72),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  _stages[_stage],
                                  style: GoogleFonts.inter(
                                    color: Colors.white,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),

                    // ── Progres Tahapan ─────────────────────────────────────
                    _buildProgressStepperCard(),
                    const SizedBox(height: 14),

                    // ── Info Pelanggan & Alamat ─────────────────────────────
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
                          Row(
                            children: [
                              const CircleAvatar(
                                radius: 22,
                                backgroundColor: Color(0xFFEADDFF),
                                child: Icon(Icons.person_rounded,
                                    color: Color(0xFF4F378A), size: 24),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      customer,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: GoogleFonts.inter(
                                          fontWeight: FontWeight.w800,
                                          fontSize: 15),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      'Pelanggan • $orderNumber',
                                      style: GoogleFonts.inter(
                                          color: AppColors.textSecondary,
                                          fontSize: 11.5),
                                    ),
                                  ],
                                ),
                              ),
                              IconButton.filled(
                                tooltip: 'Chat pelanggan',
                                onPressed: _openChat,
                                style: IconButton.styleFrom(
                                  backgroundColor: AppColors.primary,
                                  foregroundColor: Colors.white,
                                ),
                                icon:
                                    const Icon(Icons.chat_bubble_rounded, size: 18),
                              ),
                            ],
                          ),
                          const Divider(height: 22),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(Icons.location_on_outlined,
                                  size: 18, color: AppColors.primary),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  address,
                                  style: GoogleFonts.inter(
                                    fontSize: 13,
                                    height: 1.4,
                                    color: Colors.black87,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),

                    // ── Rincian Layanan & Keuangan ──────────────────────────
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
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  'Rincian Layanan & Biaya',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.inter(
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                              if (_canAddCost) ...[
                                const SizedBox(width: 8),
                                TextButton.icon(
                                  onPressed: _updatingService
                                      ? null
                                      : _chooseService,
                                  icon:
                                      const Icon(Icons.edit_outlined, size: 14),
                                  label: const Text('Ubah'),
                                  style: TextButton.styleFrom(
                                    minimumSize: Size.zero,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 6),
                                    tapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                    backgroundColor: AppColors.primaryLight,
                                    foregroundColor: AppColors.primary,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    textStyle: GoogleFonts.inter(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Layanan',
                            style: GoogleFonts.inter(
                              fontSize: 11.5,
                              color: AppColors.textSecondary,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            serviceLabel,
                            style: GoogleFonts.inter(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w700,
                              color: Colors.black87,
                            ),
                          ),
                          const Divider(height: 20),
                          _summaryRow('Biaya Servis', _rupiah(serviceAmount)),
                          if (transportFee > 0)
                            _summaryRow(
                                'Biaya Transport', _rupiah(transportFee)),
                          _summaryRow(
                              'Biaya Tambahan', _rupiah(approvedCosts)),
                          _summaryRow(
                            'Komisi Platform (${commissionRate.toStringAsFixed(commissionRate.truncateToDouble() == commissionRate ? 0 : 2)}%)',
                            '-${_rupiah(platformDeduction)}',
                          ),
                          _summaryRow('Metode Pembayaran',
                              _paymentLabel(_order['payment_method'])),
                          const Divider(height: 20),
                          _summaryRow(
                            'Total Tagihan Customer',
                            _rupiah(customerTotal),
                            bold: true,
                          ),
                          const SizedBox(height: 6),
                          _summaryRow(
                            'Terima Bersih Teknisi',
                            _rupiah(netEarnings),
                            bold: true,
                            valueColor: const Color(0xFF16A34A),
                          ),
                          if (_canAddCost) ...[
                            const SizedBox(height: 14),
                            SizedBox(
                              width: double.infinity,
                              child: OutlinedButton.icon(
                                onPressed: _showAddCostDialog,
                                icon: const Icon(Icons.add_rounded, size: 18),
                                label: const Text('Tambah Biaya Tambahan'),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: AppColors.primary,
                                  backgroundColor: AppColors.primaryLight,
                                  side: BorderSide(
                                    color: AppColors.primary
                                        .withValues(alpha: 0.35),
                                  ),
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 11),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  textStyle: GoogleFonts.inter(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),

                    if (_costs.isNotEmpty) ...[
                      const SizedBox(height: 14),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppColors.cardBorder),
                        ),
                        child: _buildAdditionalCostBreakdown(),
                      ),
                    ],

                    if (_order['payment_method'] == 'cash') ...[
                      const SizedBox(height: 14),
                      _buildCashConfirmationCard(customerTotal),
                    ],

                    if (_loadError != null) ...[
                      const SizedBox(height: 10),
                      Text('Sebagian data gagal dimuat: $_loadError',
                          style: GoogleFonts.inter(
                              fontSize: 11, color: AppColors.danger)),
                      TextButton.icon(
                        onPressed: _loadOrderData,
                        icon: const Icon(Icons.refresh_rounded, size: 16),
                        label: const Text('Coba lagi'),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
          _statusSlider(),
        ],
      ),
    );
  }

  bool get _canAddCost => _order['status'] == 'in_progress';

  Widget _buildAdditionalCostBreakdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Rincian biaya tambahan',
          style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 8),
        ..._costs.map((cost) {
          final name =
              cost['item_name']?.toString() ?? 'Barang atau perbaikan lain';
          final description = cost['description']?.toString() ?? '';
          final quantity = _asInt(cost['quantity']) ?? 1;
          final unitPrice = _number(cost['unit_price']);
          final subtotal = _number(cost['subtotal']);
          final status = switch (cost['status']) {
            'approved' => 'Disetujui',
            'rejected' => 'Ditolak',
            _ => 'Menunggu persetujuan',
          };
          return Container(
            width: double.infinity,
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.cardBorder),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        name,
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Text(
                      _rupiah(subtotal),
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
                if (description.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
                const SizedBox(height: 4),
                Text(
                  '$quantity × ${_rupiah(unitPrice)} · $status',
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    color: AppColors.textMuted,
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _buildProgressStepperCard() {
    const shortLabels = ['Diterima', 'Berangkat', 'Tiba', 'Servis', 'Selesai'];
    return Container(
      padding: const EdgeInsets.all(14),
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
              Text(
                _stages[_stage],
                style: GoogleFonts.inter(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w800,
                  color: _statusTextColor,
                ),
              ),
              Text(
                'Tahap ${_stage + 1}/${_stages.length}',
                style: GoogleFonts.inter(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: List.generate(shortLabels.length, (i) {
              final done = i <= _stage;
              return Expanded(
                child: Column(
                  children: [
                    Row(
                      children: [
                        if (i > 0)
                          Expanded(
                            child: Container(
                              height: 3,
                              color: i <= _stage
                                  ? _statusColor
                                  : AppColors.chipInactive,
                            ),
                          ),
                        Container(
                          width: 22,
                          height: 22,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: done
                                ? _statusColor
                                : AppColors.chipInactive,
                          ),
                          child: Icon(
                            done ? Icons.check_rounded : Icons.circle,
                            size: done ? 14 : 6,
                            color: done ? _onStatusColor : AppColors.textMuted,
                          ),
                        ),
                        if (i < shortLabels.length - 1)
                          Expanded(
                            child: Container(
                              height: 3,
                              color: i < _stage
                                  ? _statusColor
                                  : AppColors.chipInactive,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Text(
                      shortLabels[i],
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.inter(
                        fontSize: 10,
                        fontWeight: done ? FontWeight.w700 : FontWeight.w500,
                        color: done ? Colors.black87 : AppColors.textMuted,
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _summaryRow(String label, String value,
      {bool bold = false, Color? valueColor}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              label,
              style: GoogleFonts.inter(
                fontSize: bold ? 13 : 12.5,
                fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
                color: bold ? Colors.black : AppColors.textSecondary,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Text(
            value,
            textAlign: TextAlign.right,
            style: GoogleFonts.inter(
              fontSize: bold ? 13.5 : 13,
              fontWeight: bold ? FontWeight.w800 : FontWeight.w600,
              color: valueColor ?? Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  Widget _statusSlider() {
    final isCompleted = _stage >= _stages.length - 1;
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 10),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 12,
              offset: const Offset(0, -3),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Icon(
                  isCompleted
                      ? Icons.check_circle_rounded
                      : Icons.local_shipping_rounded,
                  color: _statusColor,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    _stages[_stage],
                    style: GoogleFonts.inter(
                      fontWeight: FontWeight.w800,
                      fontSize: 13.5,
                      color: isCompleted ? AppColors.statusAllowed : Colors.black87,
                    ),
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: _statusLightColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    '${_stage + 1}/${_stages.length}',
                    style: GoogleFonts.inter(
                      color: _statusTextColor,
                      fontWeight: FontWeight.w700,
                      fontSize: 11.5,
                    ),
                  ),
                ),
              ],
            ),
            SliderTheme(
              data: SliderTheme.of(context).copyWith(
                trackHeight: 6,
                thumbShape:
                    const RoundSliderThumbShape(enabledThumbRadius: 10),
              ),
              child: Slider(
                value: _sliderPreview.clamp(0, (_stages.length - 1).toDouble()),
                min: 0,
                max: (_stages.length - 1).toDouble(),
                divisions: _stages.length - 1,
                label: _stages[_sliderPreview.round().clamp(0, _stages.length - 1)],
                activeColor: _statusColor,
                onChanged: _updatingStatus || _orderId == null || isCompleted
                    ? null
                    : (value) => setState(() => _sliderPreview = value),
                onChangeEnd: _updatingStatus || _orderId == null || isCompleted
                    ? null
                    : (value) {
                        if (value.round() <= _stage) {
                          setState(() => _sliderPreview = _stage.toDouble());
                          return;
                        }
                        final nextStage = _stage + 1;
                        setState(() => _sliderPreview = nextStage.toDouble());
                        _updateStatus(nextStage);
                      },
              ),
            ),
            Text(
              _updatingStatus
                  ? 'Memperbarui status pesanan...'
                  : _orderId == null
                      ? 'Detail demo · status tidak disimpan'
                      : isCompleted
                          ? 'Pesanan selesai dikerjakan'
                          : 'Geser ke kanan untuk melanjutkan ke tahap berikutnya',
              style: GoogleFonts.inter(
                color: AppColors.textMuted,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _updateStatus(int nextStage) async {
    final id = _orderId;
    if (id == null) return;
    final status = switch (nextStage) {
      1 => 'on_the_way',
      2 => 'arrived',
      3 => 'in_progress',
      _ => 'completed',
    };
    setState(() => _updatingStatus = true);
    try {
      await _repository.updateStatus(id, {'status': status});
      if (!mounted) return;
      setState(() {
        _stage = nextStage;
        _sliderPreview = nextStage.toDouble();
        _updatingStatus = false;
        _order['status'] = status;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Status: ${_stages[_stage]}')),
      );
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _sliderPreview = _stage.toDouble();
        _updatingStatus = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Status gagal diperbarui: $error')),
      );
    }
  }

  Widget _buildCashConfirmationCard(double customerTotal) {
    final payment = _order['payment'] is Map
        ? _map(_order['payment'] as Map)
        : null;
    final paymentId = _asInt(payment?['id']);
    final isPaid = _order['payment_status'] == 'paid' ||
        payment?['payment_status'] == 'paid';
    final expectedAmount =
        _asInt(payment?['amount']) ?? customerTotal.round();

    if (isPaid) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.green.shade50,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.green.shade300),
        ),
        child: Row(
          children: [
            Icon(Icons.verified_rounded, color: Colors.green.shade700, size: 20),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                'Pembayaran tunai telah dikonfirmasi lunas.',
                style: GoogleFonts.inter(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: Colors.green.shade800,
                ),
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF7ED),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFFED7AA)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Pembayaran Tunai (Belum Lunas)',
            style: GoogleFonts.inter(
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF9A3412),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            paymentId != null
                ? 'Pastikan Anda telah menerima uang tunai sebesar ${_rupiah(expectedAmount.toDouble())} dari pelanggan sebelum konfirmasi.'
                : 'Menunggu pelanggan menyelesaikan checkout metode tunai.',
            style: GoogleFonts.inter(
              fontSize: 11.5,
              color: const Color(0xFF9A3412),
            ),
          ),
          if (paymentId != null) ...[
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _updatingStatus
                    ? null
                    : () => _confirmCashPayment(paymentId, expectedAmount),
                icon: const Icon(Icons.payments_rounded, size: 18),
                label: const Text('Konfirmasi Terima Uang Tunai'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF16A34A),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _confirmCashPayment(int paymentId, int expectedAmount) async {
    final amountCtrl = TextEditingController(text: expectedAmount.toString());
    final confirmed = await showDialog<int>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Konfirmasi Uang Tunai'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Masukkan nominal uang tunai yang diterima dari pelanggan (Tagihan: ${_rupiah(expectedAmount.toDouble())}):',
              style: GoogleFonts.inter(fontSize: 12.5),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: amountCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Nominal Diterima (Rp)',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              final parsed = int.tryParse(amountCtrl.text.trim());
              if (parsed == null || parsed <= 0) return;
              Navigator.pop(ctx, parsed);
            },
            child: const Text('Konfirmasi Lunas'),
          ),
        ],
      ),
    );
    amountCtrl.dispose();
    if (confirmed == null || !mounted) return;

    setState(() => _updatingStatus = true);
    try {
      await _paymentRepository.confirmCashPayment(
        paymentId: paymentId,
        amountReceived: confirmed,
      );
      if (!mounted) return;
      AppFeedback.success(context, 'Pembayaran tunai berhasil dikonfirmasi!');
      await _loadOrderData();
    } catch (error) {
      if (!mounted) return;
      AppFeedback.error(
        context,
        'Gagal konfirmasi tunai: ${error.toString().replaceFirst('Exception: ', '')}',
      );
    } finally {
      if (mounted) setState(() => _updatingStatus = false);
    }
  }

  Future<void> _chooseService() async {
    if (_services.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Katalog layanan belum tersedia.')),
      );
      return;
    }
    final currentIds = _items
        .map((item) => _asInt(item['service_item_id'] ?? item['service_id']))
        .whereType<int>()
        .toSet();
    final selectedIds = await showModalBottomSheet<Set<int>>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        final selected = Set<int>.from(currentIds);
        String query = '';
        return StatefulBuilder(
          builder: (context, setSheetState) {
            final filtered = _services.where((s) {
              final name = (s['name'] as String? ?? '').toLowerCase();
              return name.contains(query.toLowerCase());
            }).toList();

            return SafeArea(
              child: SizedBox(
                height: MediaQuery.sizeOf(context).height * 0.78,
                child: Column(
                  children: [
                    const SizedBox(height: 10),
                    Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 12, 12, 8),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: AppColors.primaryLight,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Icon(Icons.build_rounded,
                                color: AppColors.primary, size: 20),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Ubah Layanan Pesanan',
                                  style: GoogleFonts.inter(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w800),
                                ),
                                Text(
                                  'Pilih satu atau lebih layanan yang dikerjakan',
                                  style: GoogleFonts.inter(
                                      fontSize: 11.5,
                                      color: AppColors.textSecondary),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            onPressed: () => Navigator.pop(context),
                            icon: const Icon(Icons.close_rounded),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
                      child: TextField(
                        onChanged: (v) => setSheetState(() => query = v),
                        decoration: InputDecoration(
                          hintText: 'Cari layanan...',
                          prefixIcon: const Icon(Icons.search_rounded, size: 20),
                          isDense: true,
                          filled: true,
                          fillColor: const Color(0xFFF8FAFC),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide:
                                const BorderSide(color: AppColors.cardBorder),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide:
                                const BorderSide(color: AppColors.cardBorder),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: filtered.isEmpty
                          ? Center(
                              child: Text(
                                'Layanan tidak ditemukan.',
                                style: GoogleFonts.inter(
                                  color: AppColors.textSecondary,
                                  fontSize: 13,
                                ),
                              ),
                            )
                          : ListView.separated(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 4),
                              itemCount: filtered.length,
                              separatorBuilder: (_, __) =>
                                  const SizedBox(height: 8),
                              itemBuilder: (context, index) {
                                final service = filtered[index];
                                final id = _asInt(service['id']);
                                final isSelected =
                                    id != null && selected.contains(id);
                                final price = _number(
                                    service['base_price'] ?? service['price']);
                                final minutes = service['estimated_minutes'] ??
                                    service['estimated_duration_minutes'] ??
                                    60;
                                return InkWell(
                                  borderRadius: BorderRadius.circular(14),
                                  onTap: id == null
                                      ? null
                                      : () => setSheetState(() {
                                            if (isSelected) {
                                              selected.remove(id);
                                            } else {
                                              selected.add(id);
                                            }
                                          }),
                                  child: Container(
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color: isSelected
                                          ? AppColors.primaryLight
                                          : Colors.white,
                                      borderRadius: BorderRadius.circular(14),
                                      border: Border.all(
                                        color: isSelected
                                            ? AppColors.primary
                                            : AppColors.cardBorder,
                                        width: isSelected ? 1.5 : 1,
                                      ),
                                    ),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                service['name'] as String? ??
                                                    'Layanan',
                                                style: GoogleFonts.inter(
                                                  fontSize: 13.5,
                                                  fontWeight: FontWeight.w700,
                                                ),
                                              ),
                                              const SizedBox(height: 3),
                                              Text(
                                                '${_rupiah(price)} · $minutes menit',
                                                style: GoogleFonts.inter(
                                                  fontSize: 12,
                                                  color: isSelected
                                                      ? AppColors.primary
                                                      : AppColors.textSecondary,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Icon(
                                          isSelected
                                              ? Icons.check_circle_rounded
                                              : Icons.radio_button_unchecked,
                                          color: isSelected
                                              ? AppColors.primary
                                              : AppColors.textMuted,
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                    ),
                    Container(
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border(
                          top: BorderSide(color: Colors.grey.shade200),
                        ),
                      ),
                      child: Row(
                        children: [
                          Text(
                            '${selected.length} dipilih',
                            style: GoogleFonts.inter(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textSecondary,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: SizedBox(
                              height: 46,
                              child: ElevatedButton(
                                onPressed: selected.isEmpty
                                    ? null
                                    : () => Navigator.pop(context, selected),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.primary,
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: const Text(
                                  'Terapkan Layanan',
                                  style: TextStyle(fontWeight: FontWeight.w700),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
    if (selectedIds == null ||
        (selectedIds.length == currentIds.length &&
            selectedIds.containsAll(currentIds))) {
      return;
    }
    await _replaceServices(selectedIds.toList());
  }

  Future<void> _replaceServices(List<int> serviceIds) async {
    final id = _orderId;
    if (id == null) return;
    setState(() => _updatingService = true);
    try {
      final response = await _repository.updateServices(id, serviceIds);
      if (!mounted) return;
      final data = response is Map && response['data'] is Map
          ? _map(response['data'] as Map)
          : <String, dynamic>{};
      setState(() {
        _order = {..._order, ...data};
        final rows = data['items'];
        if (rows is List) _items = rows.whereType<Map>().map(_map).toList();
        _updatingService = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Layanan order berhasil diperbarui.')),
      );
    } catch (error) {
      if (!mounted) return;
      setState(() => _updatingService = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal mengubah layanan: $error')),
      );
    }
  }

  Future<void> _showAddCostDialog() async {
    if (_orderId == null || !_canAddCost) return;
    final submitted = await showDialog<Map<String, dynamic>>(
      context: context,
      builder: (_) => const _AddCostDialog(),
    );
    if (submitted == null) return;
    try {
      await _repository.addAdditionalCost(_orderId!, {
        ...submitted,
      });
      await _loadOrderData();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Biaya tambahan dicatat ke pesanan.')),
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Biaya gagal ditambahkan: $error')),
      );
    }
  }

  void _openChat() {
    final orderId = _order['orderId'] ?? _order['id'];
    final parsedId =
        orderId is int ? orderId : int.tryParse(orderId?.toString() ?? '') ?? 0;
    if (parsedId == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pesanan belum memiliki ruang chat.')),
      );
      return;
    }
    final customerName = _relationName(_order['customer']) ??
        _order['customer_name'] as String? ??
        _order['customerName'] as String? ??
        'Pelanggan';
    final customerMap = _order['customer'] is Map
        ? Map<String, dynamic>.from(_order['customer'] as Map)
        : null;
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => TechnicianChatDetailScreen(
          orderId: parsedId,
          customerName: customerName,
          customerAvatarUrl: customerMap?['avatar_url']?.toString(),
          orderDate: (_order['created_at'] ?? _order['orderDate'] ?? '').toString(),
        ),
      ),
    );
  }

  double get _serviceAmount {
    final itemTotal = _items.fold<double>(
      0,
      (sum, item) => sum + _number(item['total_price'] ?? item['subtotal']),
    );
    if (_items.isNotEmpty) return itemTotal;
    return _number(_order['subtotal']);
  }

  String get _serviceLabel {
    final names = _items
        .map((item) => item['service_name'] ?? item['name'])
        .whereType<String>()
        .where((name) => name.isNotEmpty)
        .toList();
    if (names.isNotEmpty) return names.join(', ');
    return _order['serviceName'] as String? ?? 'Layanan belum tersedia';
  }

  Map<String, dynamic> _map(Map<dynamic, dynamic> value) =>
      Map<String, dynamic>.from(value);

  String? _relationName(dynamic relation) {
    if (relation is Map) return relation['name'] as String?;
    return null;
  }

  LatLng? _point(dynamic latValue, dynamic lonValue) {
    final lat = _asDoubleNullable(latValue);
    final lon = _asDoubleNullable(lonValue);
    if (lat == null || lon == null) return null;
    if (lat < -90 || lat > 90 || lon < -180 || lon > 180) return null;
    return LatLng(lat, lon);
  }

  LatLng _mapCenter(LatLng? technician, LatLng? customer) {
    if (technician != null && customer != null) {
      return LatLng(
        (technician.latitude + customer.latitude) / 2,
        (technician.longitude + customer.longitude) / 2,
      );
    }
    return customer ?? technician ?? const LatLng(1.12, 104.04);
  }

  double _number(dynamic value) {
    if (value is num) return value.toDouble();
    return double.tryParse(value?.toString() ?? '') ?? 0;
  }

  double? _asDoubleNullable(dynamic value) {
    if (value is num) return value.toDouble();
    return double.tryParse(value?.toString() ?? '');
  }

  int? _asInt(dynamic value) {
    if (value is int) return value;
    return int.tryParse(value?.toString() ?? '');
  }

  String _paymentLabel(dynamic value) => switch (value) {
        'qris' => 'QRIS',
        'transfer' => 'Transfer',
        'cash' => 'Tunai',
        _ => 'Tunai',
      };

  String _rupiah(double value) {
    final amount = value.round().toString();
    final formatted = amount.replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (_) => '.',
    );
    return 'Rp $formatted';
  }
}

class _AddCostDialog extends StatefulWidget {
  const _AddCostDialog();

  @override
  State<_AddCostDialog> createState() => _AddCostDialogState();
}

class _AddCostDialogState extends State<_AddCostDialog> {
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _quantityController = TextEditingController(text: '1');
  final _priceController = TextEditingController();
  String? _validationMessage;

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _quantityController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  void _submit() {
    final name = _nameController.text.trim();
    final description = _descriptionController.text.trim();
    final quantity = int.tryParse(_quantityController.text.trim());
    final price = int.tryParse(_priceController.text.trim());
    if (name.isEmpty) {
      setState(() => _validationMessage = 'Nama biaya wajib diisi.');
      return;
    }
    if (description.isEmpty) {
      setState(() => _validationMessage = 'Uraian kerusakan wajib diisi.');
      return;
    }
    if (quantity == null || quantity < 1 || quantity > 1000) {
      setState(() => _validationMessage = 'Jumlah harus antara 1 dan 1000.');
      return;
    }
    if (price == null || price < 1) {
      setState(() => _validationMessage = 'Masukkan harga lebih dari nol.');
      return;
    }
    Navigator.of(context).pop<Map<String, dynamic>>({
      'item_name': name,
      'description': description,
      'quantity': quantity,
      'unit_price': price,
    });
  }

  @override
  Widget build(BuildContext context) {
    final qty = int.tryParse(_quantityController.text.trim()) ?? 0;
    final price = int.tryParse(_priceController.text.trim()) ?? 0;
    final subtotal = qty * price;
    final formattedSubtotal = subtotal.toString().replaceAllMapped(
          RegExp(r'\B(?=(\d{3})+(?!\d))'),
          (_) => '.',
        );

    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.primaryLight,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.receipt_long_rounded,
                      color: AppColors.primary, size: 20),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Tambah Biaya Lain',
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close_rounded, size: 20),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ],
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _nameController,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                labelText: 'Nama biaya / sparepart',
                hintText: 'Contoh: Ganti Selang Regulator',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _descriptionController,
              textCapitalization: TextCapitalization.sentences,
              maxLines: 2,
              maxLength: 500,
              decoration: InputDecoration(
                labelText: 'Uraian barang / kerusakan',
                hintText: 'Jelaskan kebutuhan barang atau kerusakan',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: TextField(
                    controller: _quantityController,
                    keyboardType: TextInputType.number,
                    onChanged: (_) => setState(() {}),
                    decoration: InputDecoration(
                      labelText: 'Jumlah',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  flex: 3,
                  child: TextField(
                    controller: _priceController,
                    keyboardType: TextInputType.number,
                    onChanged: (_) => setState(() {}),
                    decoration: InputDecoration(
                      labelText: 'Harga satuan (Rp)',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onSubmitted: (_) => _submit(),
                  ),
                ),
              ],
            ),
            if (subtotal > 0) ...[
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: BoxDecoration(
                  color: AppColors.primaryLight,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Subtotal Tambahan',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                      ),
                    ),
                    Text(
                      'Rp $formattedSubtotal',
                      style: GoogleFonts.inter(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w800,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.cardBorder),
              ),
              child: Row(
                children: [
                  const Icon(Icons.info_outline_rounded,
                      size: 16, color: AppColors.textSecondary),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Pelanggan perlu menyetujui biaya sebelum masuk tagihan.',
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            if (_validationMessage != null) ...[
              const SizedBox(height: 10),
              Text(
                _validationMessage!,
                style: GoogleFonts.inter(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.danger,
                ),
              ),
            ],
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('Batal'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _submit,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Simpan Biaya',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}