import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

// Cache agar foto base64 tidak didekode ulang setiap widget dibangun.
final Map<String, Uint8List> _decodedPhotos = {};

/// Di browser tidak ada akses folder dokumen, sehingga foto disimpan sebagai
/// data URI base64 pada kolom `photoPath` SQLite (database web berbasis
/// IndexedDB) dan tetap ada setelah halaman di-refresh.
Future<String> persistPhoto(XFile file) async {
  final bytes = await file.readAsBytes();
  return 'data:image/jpeg;base64,${base64Encode(bytes)}';
}

/// Menampilkan foto dari data URI base64.
Widget buildPhoto(String reference, {BoxFit fit = BoxFit.cover}) {
  try {
    final bytes = _decodedPhotos.putIfAbsent(
      reference,
      () => base64Decode(reference.substring(reference.indexOf(',') + 1)),
    );
    return Image.memory(
      bytes,
      fit: fit,
      gaplessPlayback: true,
      errorBuilder: (context, error, stackTrace) => const _BrokenPhoto(),
    );
  } catch (_) {
    return const _BrokenPhoto();
  }
}

/// Foto web tersimpan di database, jadi cukup dihapus dari cache memori.
Future<void> deletePhoto(String reference) async {
  _decodedPhotos.remove(reference);
}

class _BrokenPhoto extends StatelessWidget {
  const _BrokenPhoto();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      alignment: Alignment.center,
      child: const Icon(Icons.broken_image_outlined),
    );
  }
}
