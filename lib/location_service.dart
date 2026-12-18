import 'dart:async';

import 'package:geolocator/geolocator.dart';

/// Jenis kegagalan saat mengambil lokasi, dipakai UI untuk memilih pesan
/// dan aksi lanjutan (misalnya membuka pengaturan).
enum LocationFailure {
  serviceDisabled,
  denied,
  deniedForever,
  timeout,
  unknown,
}

class LocationException implements Exception {
  final LocationFailure type;
  final String message;

  const LocationException(this.type, this.message);

  @override
  String toString() => message;
}

class GeoPoint {
  final double latitude;
  final double longitude;

  const GeoPoint(this.latitude, this.longitude);
}

class LocationService {
  /// Mengambil lokasi perangkat saat ini secara asinkron.
  /// Urutan: cek layanan GPS -> cek/minta izin -> ambil koordinat.
  /// Setiap kegagalan dilempar sebagai [LocationException].
  static Future<GeoPoint> getCurrentLocation() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw const LocationException(
        LocationFailure.serviceDisabled,
        'Layanan lokasi (GPS) perangkat belum aktif. Aktifkan lalu coba lagi.',
      );
    }

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied) {
      throw const LocationException(
        LocationFailure.denied,
        'Izin lokasi ditolak. Tugas tetap bisa disimpan tanpa lokasi.',
      );
    }
    if (permission == LocationPermission.deniedForever) {
      throw const LocationException(
        LocationFailure.deniedForever,
        'Izin lokasi ditolak permanen. Aktifkan melalui pengaturan aplikasi.',
      );
    }

    try {
      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 15),
        ),
      );
      return GeoPoint(position.latitude, position.longitude);
    } on TimeoutException {
      throw const LocationException(
        LocationFailure.timeout,
        'Waktu pengambilan lokasi habis. Pastikan sinyal GPS baik lalu ulangi.',
      );
    } catch (e) {
      throw LocationException(
        LocationFailure.unknown,
        'Gagal mengambil lokasi: $e',
      );
    }
  }

  static Future<void> openAppSettings() => Geolocator.openAppSettings();

  static Future<void> openLocationSettings() =>
      Geolocator.openLocationSettings();
}
