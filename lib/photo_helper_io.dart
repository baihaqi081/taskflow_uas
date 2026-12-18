import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Menyalin foto hasil kamera/galeri ke folder dokumen aplikasi agar
/// tetap tersedia (file bawaan kamera/cache bisa dihapus sistem).
/// Mengembalikan path berkas yang akan disimpan di kolom `photoPath` SQLite.
Future<String> persistPhoto(XFile file) async {
  final directory = await getApplicationDocumentsDirectory();
  final photoDir = Directory(p.join(directory.path, 'task_photos'));
  if (!await photoDir.exists()) {
    await photoDir.create(recursive: true);
  }

  final extension =
      p.extension(file.path).isEmpty ? '.jpg' : p.extension(file.path);
  final target = p.join(
    photoDir.path,
    'task_${DateTime.now().millisecondsSinceEpoch}$extension',
  );

  await file.saveTo(target);
  return target;
}

/// Menampilkan foto dari path berkas. Jika berkas hilang, tampil placeholder.
Widget buildPhoto(String reference, {BoxFit fit = BoxFit.cover}) {
  return Image.file(
    File(reference),
    fit: fit,
    errorBuilder: (context, error, stackTrace) => const _BrokenPhoto(),
  );
}

/// Menghapus berkas foto yang tidak lagi dipakai (gagal hapus diabaikan).
Future<void> deletePhoto(String reference) async {
  try {
    final file = File(reference);
    if (await file.exists()) {
      await file.delete();
    }
  } catch (_) {
    // Berkas yang gagal dihapus tidak mengganggu fungsi utama aplikasi.
  }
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
