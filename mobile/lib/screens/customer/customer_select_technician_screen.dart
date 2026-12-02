import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/constants/api_endpoints.dart';
import '../../core/constants/app_colors.dart';
import '../../core/routes/app_routes.dart';
import '../../core/routes/route_args.dart';
import '../../widgets/technician_card_widget.dart';
import '../../repositories/technician_repository.dart';
import '../../widgets/empty_state_widget.dart';

class CustomerSelectTechnicianScreen extends StatefulWidget {
  const CustomerSelectTechnicianScreen({super.key});
  @override
  State<CustomerSelectTechnicianScreen> createState() =>
      _CustomerSelectTechnicianScreenState();
}

class _CustomerSelectTechnicianScreenState
    extends State<CustomerSelectTechnicianScreen> {
  final _repository = TechnicianRepository();
  int? _selectedTechnicianId;
  bool _isLoading = true;
  bool _isLocationMissing = false;
  bool _hasNoMatchingTechnicians = false;
  bool _initialized = false;
  List<Map<String, dynamic>> _technicians = [];
  String? _errorMessage;
  String _query = '';
  List<String> _sorts = ['nearest'];
  Map<String, dynamic> _bookingArgs = {};

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) return;
    _initialized = true;
    _bookingArgs = RouteArgs.map(context) ?? <String, dynamic>{};
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _fetchRealTechnicians();
    });
  }

  Future<void> _fetchRealTechnicians() async {
    final latitude =
        double.tryParse(_bookingArgs['latitude']?.toString() ?? '');
    final longitude =
        double.tryParse(_bookingArgs['longitude']?.toString() ?? '');

    setState(() {
      _isLoading = true;
      _errorMessage = null;
      _isLocationMissing = false;
      _hasNoMatchingTechnicians = false;
    });

    if (latitude == null ||
        longitude == null ||
        !latitude.isFinite ||
        !longitude.isFinite ||
        latitude < -90 ||
        latitude > 90 ||
        longitude < -180 ||
        longitude > 180) {
      setState(() {
        _isLoading = false;
        _isLocationMissing = true;
        _technicians = [];
      });
      return;
    }

    try {
      final serviceId =
          int.tryParse(_bookingArgs['service_id']?.toString() ?? '');
      final list = await _repository.getTechnicians(
        latitude: latitude,
        longitude: longitude,
        serviceId: serviceId,
      );
      final hasMatchingTechnicians = serviceId == null ||
          list.any((technician) {
            final profile = technician['technician_profile'] is Map
                ? Map<String, dynamic>.from(
                    technician['technician_profile'] as Map)
                : technician;
            final services = profile['services'];
            return services is List &&
                services.any((service) {
                  if (service is! Map) return false;
                  final serviceIdValue = int.tryParse(
                    (service['service_item_id'] ??
                                service['service_item']?['id'])
                            ?.toString() ??
                        '',
                  );
                  final isOffered = service['is_offered'] == true ||
                      service['is_offered'] == 1 ||
                      service['is_offered'] == '1';
                  return serviceIdValue == serviceId && isOffered;
                });
          });
      if (mounted) {
        setState(() {
          _hasNoMatchingTechnicians =
              serviceId != null && !hasMatchingTechnicians && list.isNotEmpty;
          _technicians = list.map((item) {
            final map = Map<String, dynamic>.from(item);
            // Backend /technicians returns users with a nested
            // technician_profile object, not a flat profile row.
            final profile = map['technician_profile'] is Map
                ? Map<String, dynamic>.from(map['technician_profile'] as Map)
                : map;
            final userId = map['id'] is int
                ? map['id'] as int
                : int.tryParse(map['id']?.toString() ?? '') ??
                    int.tryParse(profile['user_id']?.toString() ?? '') ??
                    0;
            final profileServices = profile['services'];
            final offersSelectedService = serviceId == null ||
                (profileServices is List &&
                    profileServices.any((service) {
                      if (service is! Map) return false;
                      final serviceIdValue = int.tryParse(
                        (service['service_item_id'] ??
                                    service['service_item']?['id'])
                                ?.toString() ??
                            '',
                      );
                      final isOffered = service['is_offered'] == true ||
                          service['is_offered'] == 1 ||
                          service['is_offered'] == '1';
                      return serviceIdValue == serviceId && isOffered;
                    }));
            return {
              'id': userId,
              'user_id': userId,
              'avatar_url': map['avatar_url'] != null &&
                      map['avatar_url'].toString().startsWith('/storage/')
                  ? '${ApiEndpoints.baseUrl}/media/${map['avatar_url'].toString().substring('/storage/'.length)}'
                  : map['avatar_url']?.toString(),
              'name': map['name'] ?? profile['name'] ?? 'Teknisi Resmi',
              'phone': map['phone'] ?? profile['phone'] ?? '',
              'rating': double.tryParse(
                      (profile['rating_avg'] ?? profile['rating_average'])
                              ?.toString() ??
                          '') ??
                  0.0,
              'reviewCount': int.tryParse(
                      (profile['reviews_count'] ?? profile['total_reviews'])
                              ?.toString() ??
                          '') ??
                  0,
              'distance': map['distance_km'] == null
                  ? 'Lokasi belum tersedia'
                  : '${map['distance_km']} km',
              'distance_km': double.tryParse(
                map['distance_km']?.toString() ?? '',
              ),
              'specialization':
                  profile['specialization'] ?? profile['bio'] ?? '',
              'experience':
                  '${profile['jobs_completed_count'] ?? profile['total_completed_orders'] ?? 0} Servis Selesai',
              'current_latitude': profile['current_latitude'],
              'current_longitude': profile['current_longitude'],
              'is_available': profile['is_available'] == true ||
                  profile['is_available'] == 1,
              'offers_selected_service': offersSelectedService,
            };
          }).toList();
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _errorMessage = e.toString().replaceFirst('Exception: ', '');
        });
      }
    }
  }

  Future<void> _changeLocation() async {
    final selected = await Navigator.pushNamed(
      context,
      AppRoutes.customerSelectAddress,
      arguments: 'select',
    );
    if (selected is! Map || !mounted) return;
    _bookingArgs = {
      ..._bookingArgs,
      'address': selected['address']?.toString() ?? '',
      'latitude': selected['latitude'],
      'longitude': selected['longitude'],
    };
    _selectedTechnicianId = null;
    await _fetchRealTechnicians();
  }

  @override
  Widget build(BuildContext context) {
    final visibleTechnicians = _filteredTechnicians();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Pilih Teknisi Resmi'),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            onPressed: _fetchRealTechnicians,
            tooltip: 'Muat Ulang Teknisi',
          ),
        ],
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(color: AppColors.primary))
          : _errorMessage != null
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.error_outline_rounded,
                            size: 48, color: AppColors.danger),
                        const SizedBox(height: 12),
                        Text(_errorMessage!,
                            textAlign: TextAlign.center,
                            style: GoogleFonts.inter(
                                fontSize: 13, color: AppColors.textSecondary)),
                        const SizedBox(height: 16),
                        ElevatedButton(
                            onPressed: _fetchRealTechnicians,
                            child: const Text('Coba Lagi')),
                      ],
                    ),
                  ),
                )
              : _isLocationMissing
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.location_off_outlined,
                                size: 48, color: AppColors.primary),
                            const SizedBox(height: 12),
                            Text(
                              'Tentukan lokasi layanan terlebih dahulu',
                              textAlign: TextAlign.center,
                              style: GoogleFonts.inter(
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Pilih alamat dengan koordinat GPS atau gunakan lokasi terkini agar jarak teknisi dihitung dengan benar.',
                              textAlign: TextAlign.center,
                              style: GoogleFonts.inter(
                                fontSize: 13,
                                color: AppColors.textSecondary,
                              ),
                            ),
                            const SizedBox(height: 16),
                            ElevatedButton.icon(
                              onPressed: _changeLocation,
                              icon: const Icon(Icons.my_location_rounded),
                              label: const Text('Pilih Lokasi'),
                            ),
                          ],
                        ),
                      ),
                    )
                  : _technicians.isEmpty
                      ? Center(
                          child: Padding(
                            padding: const EdgeInsets.all(24),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 72,
                                  height: 72,
                                  decoration: const BoxDecoration(
                                      color: Color(0xFFFFF0E6),
                                      shape: BoxShape.circle),
                                  child: const Icon(Icons.build_circle_outlined,
                                      size: 42, color: AppColors.primary),
                                ),
                                const SizedBox(height: 16),
                                Text(
                                    _hasNoMatchingTechnicians
                                        ? 'Belum Ada Teknisi untuk Layanan Ini'
                                        : 'Belum Ada Teknisi Online',
                                    style: GoogleFonts.inter(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black)),
                                const SizedBox(height: 8),
                                Text(
                                    _hasNoMatchingTechnicians
                                        ? 'Teknisi online tersedia, tetapi belum ada yang menawarkan layanan yang Anda pilih. Pilih layanan lain atau lanjutkan tanpa memilih teknisi.'
                                        : 'Belum ada teknisi online tersedia di sekitar lokasi. Anda tetap dapat membuat pesanan tanpa memilih teknisi.',
                                    textAlign: TextAlign.center,
                                    style: GoogleFonts.inter(
                                        fontSize: 13,
                                        color: AppColors.textSecondary,
                                        height: 1.4)),
                                const SizedBox(height: 24),
                                ElevatedButton(
                                  onPressed: () {
                                    final newArgs =
                                        Map<String, dynamic>.from(_bookingArgs);
                                    newArgs['technician'] =
                                        null; // Auto-assign later
                                    Navigator.pushNamed(context,
                                        AppRoutes.customerBookingSummary,
                                        arguments: newArgs);
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.primary,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 24, vertical: 12),
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(12)),
                                  ),
                                  child: Text('Lanjutkan Tanpa Pilih Teknisi',
                                      style: GoogleFonts.inter(
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white)),
                                ),
                              ],
                            ),
                          ),
                        )
                      : Column(
                          children: [
                            if (_hasNoMatchingTechnicians)
                              Container(
                                width: double.infinity,
                                margin:
                                    const EdgeInsets.fromLTRB(16, 16, 16, 0),
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFFF4E5),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: const Color(0xFFFFD79A),
                                  ),
                                ),
                                child: Text(
                                  'Teknisi online tersedia, tetapi belum ada yang menawarkan layanan ini. Teknisi yang tidak cocok ditampilkan agar statusnya jelas, namun tidak bisa dipilih.',
                                  style: GoogleFonts.inter(
                                    fontSize: 12,
                                    color: const Color(0xFF7A4B00),
                                  ),
                                ),
                              ),
                            Padding(
                              padding: EdgeInsets.fromLTRB(
                                16,
                                _hasNoMatchingTechnicians ? 12 : 16,
                                16,
                                0,
                              ),
                              child: TextField(
                                decoration: const InputDecoration(
                                  hintText: 'Cari nama atau spesialisasi...',
                                  prefixIcon: Icon(Icons.search),
                                  border: OutlineInputBorder(),
                                ),
                                onChanged: (value) =>
                                    setState(() => _query = value),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Wrap(
                                      spacing: 8,
                                      runSpacing: 4,
                                      children: const [
                                        _SortChip(
                                            value: 'nearest',
                                            label: 'Terdekat'),
                                        _SortChip(
                                            value: 'rating',
                                            label: 'Rating tertinggi'),
                                      ]
                                          .map((chip) => FilterChip(
                                                label: chip.labelWidget,
                                                selected:
                                                    _sorts.contains(chip.value),
                                                onSelected: (_) =>
                                                    _toggleSort(chip.value),
                                              ))
                                          .toList(),
                                    ),
                                  ),
                                  TextButton(
                                    onPressed: _resetFilters,
                                    child: const Text('Reset'),
                                  ),
                                ],
                              ),
                            ),
                            if (visibleTechnicians.isEmpty)
                              Expanded(
                                child: EmptyStateWidget(
                                  icon: Icons.search_off,
                                  title: 'Teknisi tidak ditemukan',
                                  message:
                                      'Coba ubah pencarian atau reset filter.',
                                  buttonText: 'Reset filter',
                                  onButtonPressed: _resetFilters,
                                ),
                              )
                            else
                              Expanded(
                                child: ListView(
                                  padding: const EdgeInsets.all(16),
                                  children: visibleTechnicians
                                      .map((t) => TechnicianCardWidget(
                                            name: t['name'] as String,
                                            imageUrl: t['avatar_url'] as String?,
                                            rating:
                                                (t['rating'] as num).toDouble(),
                                            reviewCount:
                                                t['reviewCount'] as int,
                                            distance: t['distance'] as String,
                                            experience:
                                                t['experience'] as String,
                                            isSelectable:
                                                t['offers_selected_service']
                                                    as bool,
                                            statusMessage: t[
                                                        'offers_selected_service']
                                                    as bool
                                                ? null
                                                : 'Tidak melayani layanan ini',
                                            isSelected: _selectedTechnicianId ==
                                                t['id'],
                                            onTap: () =>
                                                _showTechnicianDetailSheet(t),
                                            onBookTap:
                                                t['offers_selected_service']
                                                        as bool
                                                    ? () => setState(() =>
                                                        _selectedTechnicianId =
                                                            t['id'] as int)
                                                    : null,
                                          ))
                                      .toList(),
                                ),
                              ),
                            SafeArea(
                              child: Padding(
                                padding: const EdgeInsets.all(16),
                                child: SizedBox(
                                  width: double.infinity,
                                  height: 48,
                                  child: ElevatedButton(
                                    onPressed: _selectedTechnicianId == null
                                        ? null
                                        : () {
                                            final sel = _technicians.firstWhere(
                                                (t) =>
                                                    t['id'] ==
                                                    _selectedTechnicianId);
                                            final newArgs =
                                                Map<String, dynamic>.from(
                                                    _bookingArgs);
                                            newArgs['technician'] = sel;
                                            newArgs['technician_id'] =
                                                sel['user_id'] ?? sel['id'];
                                            final bookingDate =
                                                newArgs['bookingDate']
                                                    ?.toString();
                                            final bookingTime =
                                                newArgs['bookingTime']
                                                    ?.toString();
                                            final parsedDate =
                                                DateTime.tryParse(
                                                    bookingDate ?? '');
                                            final timeParts =
                                                (bookingTime ?? '').split(':');
                                            final hour = timeParts.isEmpty
                                                ? 0
                                                : int.tryParse(timeParts[0]) ??
                                                    0;
                                            final minute = timeParts.length < 2
                                                ? 0
                                                : int.tryParse(timeParts[1]) ??
                                                    0;
                                            final scheduledAt =
                                                parsedDate == null
                                                    ? newArgs['scheduled_at']
                                                    : DateTime(
                                                        parsedDate.year,
                                                        parsedDate.month,
                                                        parsedDate.day,
                                                        hour,
                                                        minute,
                                                      ).toIso8601String();
                                            Navigator.pushReplacementNamed(
                                                context,
                                                AppRoutes.customerPayment,
                                                arguments: {
                                                  'service_id':
                                                      newArgs['service_id'],
                                                  'service_name': newArgs[
                                                          'name'] ??
                                                      newArgs['service_name'],
                                                  'technician_id':
                                                      newArgs['technician_id'],
                                                  'address':
                                                      newArgs['address'] ?? '',
                                                  'latitude':
                                                      newArgs['latitude'],
                                                  'longitude':
                                                      newArgs['longitude'],
                                                  'date': bookingDate ?? '',
                                                  'time': bookingTime ?? '',
                                                  'scheduled_at': scheduledAt,
                                                  'damageType':
                                                      newArgs['damageType'] ??
                                                          newArgs['name'] ??
                                                          '',
                                                  'notes':
                                                      newArgs['notes'] ?? '',
                                                  'priceRange': newArgs[
                                                          'price'] ??
                                                      newArgs['priceRange'] ??
                                                      newArgs['hargaMulai'] ??
                                                      '',
                                                  'transport_fee': newArgs[
                                                          'transport_fee'] ??
                                                      0,
                                                  'travel_distance_km': newArgs[
                                                      'travel_distance_km'],
                                                  'travel_duration_minutes':
                                                      newArgs[
                                                          'travel_duration_minutes'],
                                                });
                                          },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColors.primary,
                                      shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(12)),
                                    ),
                                    child: Text('Pilih Teknisi Ini',
                                        style: GoogleFonts.inter(
                                            fontSize: 15,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.white)),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
    );
  }

  List<Map<String, dynamic>> _filteredTechnicians() {
    final query = _query.trim().toLowerCase();
    final result = _technicians.where((technician) {
      final name = technician['name'].toString().toLowerCase();
      final specialization =
          technician['specialization'].toString().toLowerCase();
      return query.isEmpty ||
          name.contains(query) ||
          specialization.contains(query);
    }).toList();
    return sortTechnicians(result, _sorts);
  }

  void _toggleSort(String value) {
    setState(() => _sorts = [value]);
  }

  void _resetFilters() {
    setState(() {
      _query = '';
      _sorts = ['nearest'];
    });
  }

  Future<void> _showTechnicianDetailSheet(Map<String, dynamic> summary) async {
    final techId = summary['id'] as int? ?? 0;
    if (techId <= 0) return;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => SafeArea(
        child: SizedBox(
          height: MediaQuery.sizeOf(context).height * 0.82,
          child: FutureBuilder<Map<String, dynamic>?>(
            future: _repository.getTechnicianDetail(techId),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }
              final detail = snapshot.data;
              final profile = detail?['technician_profile'] is Map
                  ? Map<String, dynamic>.from(
                      detail!['technician_profile'] as Map)
                  : <String, dynamic>{};
              final name = detail?['name']?.toString() ??
                  summary['name']?.toString() ??
                  'Teknisi';
              final rawAvatar = detail?['avatar_url']?.toString() ??
                  summary['avatar_url']?.toString();
              final avatarUrl =
                  (rawAvatar != null && rawAvatar.startsWith('/storage/'))
                      ? '${ApiEndpoints.baseUrl}/media/${rawAvatar.substring('/storage/'.length)}'
                      : rawAvatar;
              final bio = profile['bio']?.toString() ??
                  'Teknisi profesional perbaikan dan perawatan kompor gas.';
              final exp = profile['years_of_experience']?.toString() ??
                  summary['experience']?.toString() ??
                  '-';
              final rating =
                  double.tryParse(profile['rating_avg']?.toString() ?? '') ??
                      (summary['rating'] as num?)?.toDouble() ??
                      0.0;
              final reviewsCount =
                  int.tryParse(profile['reviews_count']?.toString() ?? '') ??
                      (summary['reviewCount'] as int?) ??
                      0;
              final jobsCount = int.tryParse(
                      profile['jobs_completed_count']?.toString() ?? '') ??
                  0;
              final chatResponseRate =
                  profile['chat_response_rate']?.toString() ?? '-';
              final isVerified = profile['is_verified'] == true ||
                  profile['is_verified'] == 1;
              final rawServices = profile['services'] is List
                  ? (profile['services'] as List)
                      .whereType<Map>()
                      .map((e) => Map<String, dynamic>.from(e))
                      .where(
                          (s) => s['is_offered'] == true || s['is_offered'] == 1)
                      .toList()
                  : <Map<String, dynamic>>[];
              final reviews = detail?['reviews_received'] is List
                  ? (detail!['reviews_received'] as List)
                      .whereType<Map>()
                      .map((e) => Map<String, dynamic>.from(e))
                      .toList()
                  : <Map<String, dynamic>>[];
              final canSelect = summary['offers_selected_service'] == true;

              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 14, 12, 8),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Profil Lengkap Teknisi',
                            style: GoogleFonts.inter(
                              fontSize: 17,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close_rounded),
                          onPressed: () => Navigator.pop(ctx),
                        ),
                      ],
                    ),
                  ),
                  const Divider(height: 1),
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.all(20),
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 72,
                              height: 72,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: const Color(0xFFFFEFE2),
                                border: Border.all(
                                    color: AppColors.primary, width: 1.5),
                              ),
                              child: (avatarUrl != null && avatarUrl.isNotEmpty)
                                  ? ClipOval(
                                      child: Image.network(
                                        avatarUrl,
                                        width: 72,
                                        height: 72,
                                        fit: BoxFit.cover,
                                        errorBuilder: (_, __, ___) =>
                                            const Icon(Icons.person_rounded,
                                                size: 38,
                                                color: AppColors.primary),
                                      ),
                                    )
                                  : const Icon(Icons.person_rounded,
                                      size: 38, color: AppColors.primary),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Flexible(
                                        child: Text(
                                          name,
                                          style: GoogleFonts.inter(
                                            fontSize: 17,
                                            fontWeight: FontWeight.w800,
                                          ),
                                        ),
                                      ),
                                      if (isVerified) ...[
                                        const SizedBox(width: 6),
                                        const Icon(Icons.verified_rounded,
                                            size: 18, color: Colors.blue),
                                      ],
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Pengalaman $exp Tahun · ${summary['distance'] ?? '-'}',
                                    style: GoogleFonts.inter(
                                      fontSize: 12.5,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            _detailStatBox('Rating',
                                '${rating.toStringAsFixed(1)} ⭐ ($reviewsCount)'),
                            const SizedBox(width: 8),
                            _detailStatBox('Selesai', '$jobsCount order'),
                            const SizedBox(width: 8),
                            _detailStatBox('Respon Chat', chatResponseRate),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Tentang Teknisi',
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          bio,
                          style: GoogleFonts.inter(
                            fontSize: 13,
                            color: AppColors.textSecondary,
                            height: 1.45,
                          ),
                        ),
                        const SizedBox(height: 18),
                        Text(
                          'Layanan yang Ditangani',
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 8),
                        if (rawServices.isEmpty)
                          Text(
                            'Belum ada layanan spesifik yang tercantum.',
                            style: GoogleFonts.inter(
                                fontSize: 12.5, color: AppColors.textMuted),
                          )
                        else
                          ...rawServices.map((srv) {
                            final item = srv['service_item'] is Map
                                ? Map<String, dynamic>.from(
                                    srv['service_item'] as Map)
                                : <String, dynamic>{};
                            final srvName =
                                item['name']?.toString() ?? 'Layanan';
                            final price = double.tryParse(
                                    (srv['custom_price'] ?? item['base_price'])
                                            ?.toString() ??
                                        '') ??
                                0;
                            return Container(
                              margin: const EdgeInsets.only(bottom: 8),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 10),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF8FAFC),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: AppColors.cardBorder),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      srvName,
                                      style: GoogleFonts.inter(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    'Rp ${price.round()}',
                                    style: GoogleFonts.inter(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.primary,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }),
                        const SizedBox(height: 16),
                        Text(
                          'Ulasan Pelanggan Terbaru',
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 8),
                        if (reviews.isEmpty)
                          Text(
                            'Belum ada ulasan dari pelanggan.',
                            style: GoogleFonts.inter(
                                fontSize: 12.5, color: AppColors.textMuted),
                          )
                        else
                          ...reviews.take(5).map((rev) {
                            final custName = rev['customer'] is Map
                                ? (rev['customer']['name']?.toString() ??
                                    'Pelanggan')
                                : 'Pelanggan';
                            final revRating =
                                rev['rating']?.toString() ?? '5';
                            final comment = rev['comment']?.toString() ?? '';
                            return Container(
                              margin: const EdgeInsets.only(bottom: 8),
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: AppColors.cardBorder),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        custName,
                                        style: GoogleFonts.inter(
                                          fontSize: 12.5,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      Text(
                                        '$revRating ⭐',
                                        style: GoogleFonts.inter(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ],
                                  ),
                                  if (comment.isNotEmpty) ...[
                                    const SizedBox(height: 4),
                                    Text(
                                      comment,
                                      style: GoogleFonts.inter(
                                        fontSize: 12,
                                        color: AppColors.textSecondary,
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            );
                          }),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
                    child: SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: canSelect
                            ? () {
                                setState(() => _selectedTechnicianId = techId);
                                Navigator.pop(ctx);
                              }
                            : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          canSelect
                              ? 'Pilih Teknisi Ini'
                              : 'Tidak Melayani Layanan Dipilih',
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _detailStatBox(String label, String value) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        decoration: BoxDecoration(
          color: const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.cardBorder),
        ),
        child: Column(
          children: [
            Text(
              value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.inter(
                fontSize: 12.5,
                fontWeight: FontWeight.w800,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 10.5,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SortChip {
  final String value;
  final String label;
  const _SortChip({required this.value, required this.label});
  Widget get labelWidget => Text(label);
}

List<Map<String, dynamic>> sortTechnicians(
    List<Map<String, dynamic>> technicians, List<String> criteria) {
  num distanceOf(Map<String, dynamic> row) =>
      (row['distance_km'] as num?) ?? double.infinity;
  num ratingOf(Map<String, dynamic> row) => (row['rating'] as num?) ?? 0;
  num priceOf(Map<String, dynamic> row) => (row['price'] as num?) ?? 0;

  final result = List<Map<String, dynamic>>.from(technicians);
  result.sort((a, b) {
    for (final criterion in criteria) {
      final comparison = switch (criterion) {
        'rating' => ratingOf(b).compareTo(ratingOf(a)),
        'price_low' => priceOf(a).compareTo(priceOf(b)),
        'price_high' => priceOf(b).compareTo(priceOf(a)),
        _ => distanceOf(a).compareTo(distanceOf(b)),
      };
      if (comparison != 0) return comparison;
    }
    return 0;
  });
  return result;
}
