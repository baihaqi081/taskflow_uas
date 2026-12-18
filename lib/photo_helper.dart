// Helper penyimpanan & penampilan foto lampiran tugas.
// Implementasi default (web) menyimpan foto sebagai data base64,
// sedangkan platform dengan sistem berkas (Android/iOS/desktop)
// menyalin foto ke folder dokumen aplikasi.
export 'photo_helper_web.dart'
    if (dart.library.io) 'photo_helper_io.dart';
