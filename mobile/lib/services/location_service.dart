import 'dart:async';

import 'package:geolocator/geolocator.dart';

import '../repositories/order_repository.dart';

class LocationService {
  final OrderRepository _repository;
  StreamSubscription<Position>? _subscription;

  LocationService({OrderRepository? repository})
      : _repository = repository ?? OrderRepository();

  Future<bool> ensurePermission() async {
    if (!await Geolocator.isLocationServiceEnabled()) return false;
    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    return permission == LocationPermission.always ||
        permission == LocationPermission.whileInUse;
  }

  /// Fetch a single position without starting the continuous stream.
  Future<Position?> currentPosition() async {
    if (!await ensurePermission()) return null;
    try {
      return await _readPosition();
    } catch (_) {
      return null;
    }
  }

  Future<Position> currentPositionOrThrow() async {
    if (!await Geolocator.isLocationServiceEnabled()) {
      throw StateError('Aktifkan layanan lokasi di perangkat atau browser.');
    }

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.deniedForever) {
      throw StateError(
        'Izin lokasi ditolak permanen. Izinkan akses lokasi melalui pengaturan browser.',
      );
    }
    if (permission != LocationPermission.always &&
        permission != LocationPermission.whileInUse) {
      throw StateError(
          'Izin lokasi diperlukan untuk mengambil lokasi terkini.');
    }

    try {
      return await _readPosition();
    } on TimeoutException {
      throw StateError(
        'Lokasi belum berhasil didapat. Pastikan GPS aktif lalu coba lagi.',
      );
    }
  }

  Future<Position> _readPosition() {
    return Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
      ),
    ).timeout(const Duration(seconds: 20));
  }

  Future<void> start({void Function(Position position)? onPosition}) async {
    if (!await ensurePermission()) return;
    await stop();
    _subscription = Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 25,
      ),
    ).listen((position) {
      onPosition?.call(position);
      _repository.updateTechnicianLocation(
        position.latitude,
        position.longitude,
      );
    });
  }

  Future<void> stop() async {
    await _subscription?.cancel();
    _subscription = null;
  }
}
