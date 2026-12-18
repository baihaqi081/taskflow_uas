# TaskFlow — Aplikasi Pengelola Tugas Harian (UAS)

TaskFlow adalah aplikasi pengelola tugas harian berbasis **Flutter** dan **Dart**
yang dikembangkan untuk mata kuliah Pemrograman Multiplatform. Versi UTS berisi
pengelolaan tugas dasar; versi UAS ini menambahkan **fitur device capabilities**:
lampiran foto (kamera/galeri) dan lokasi GPS pada setiap tugas.

## Fitur Utama (UTS)

- Tambah, edit, dan hapus tugas
- Tandai tugas selesai dan filter (Semua / Aktif / Selesai)
- Dashboard progres tugas
- Pengaturan nama pengguna dan mode gelap (Shared Preferences)
- Penyimpanan data tugas dengan SQLite
- Ekspor data tugas ke berkas JSON
- Asynchronous programming (`Future`, `async`, `await`)

## Fitur Tambahan UAS

- **Foto lampiran** — ambil foto dengan kamera atau pilih dari galeri; foto tampil
  pada daftar tugas dan dapat diperbesar.
- **Lokasi GPS** — simpan koordinat (latitude/longitude) perangkat pada tugas dan
  buka lokasinya di aplikasi peta lewat tautan "Lihat peta".
- **Penanganan izin** — izin lokasi ditolak/ditolak permanen, GPS mati, waktu habis,
  serta izin kamera/galeri ditolak ditangani dengan pesan dan aksi yang sesuai.
- **Integrasi penyimpanan** — path foto, latitude, dan longitude disimpan di tabel
  SQLite `tasks` (skema versi 2 dengan migrasi dari data UTS).
- **Dashboard** — kartu statistik "Lampiran" menghitung tugas yang memiliki foto/lokasi.

## Teknologi dan Package

| Package | Fungsi |
|---|---|
| `sqflite`, `sqflite_common_ffi`, `sqflite_common_ffi_web` | Database SQLite (mobile & web) |
| `shared_preferences` | Preferensi nama pengguna dan tema |
| `path`, `path_provider` | Pengelolaan path dan folder aplikasi |
| `image_picker` *(UAS)* | Mengambil foto dari kamera/galeri |
| `geolocator` *(UAS)* | Mengambil lokasi GPS dan mengelola izin lokasi |
| `url_launcher` *(UAS)* | Membuka lokasi pada aplikasi peta |

## Struktur Folder

```
lib/
├── main.dart               # model Task, database, UI, preferensi
├── location_service.dart   # akses GPS + penanganan izin (UAS)
├── photo_helper.dart       # export bersyarat helper foto (UAS)
├── photo_helper_io.dart    # foto disalin ke folder dokumen (mobile/desktop)
├── photo_helper_web.dart   # foto disimpan sebagai base64 (web)
├── export_helper*.dart     # ekspor JSON per platform
test/widget_test.dart       # unit test model Task
```

## Cara Menjalankan

Prasyarat: Flutter SDK terpasang (`flutter doctor`).

```bash
git clone https://github.com/USERNAME/NAMA-REPO-BARU.git
cd NAMA-REPO-BARU
flutter pub get
```

**Android / emulator / perangkat fisik** (disarankan untuk menguji kamera dan GPS):

```bash
flutter run
```

**Web (Chrome):**

```bash
dart run sqflite_common_ffi_web:setup
flutter run -d chrome
```

Menjalankan unit test:

```bash
flutter test
```

## Catatan Izin

- Android: `ACCESS_FINE_LOCATION` dan `ACCESS_COARSE_LOCATION` pada `AndroidManifest.xml`.
- iOS: `NSCameraUsageDescription`, `NSPhotoLibraryUsageDescription`, dan
  `NSLocationWhenInUseUsageDescription` pada `Info.plist`.
- Web: lokasi memerlukan konteks aman (`localhost` atau HTTPS) dan persetujuan browser.

## Penyimpanan Data

- **SQLite** — data tugas, termasuk path foto dan koordinat.
- **Shared Preferences** — nama pengguna dan mode gelap.
- Seluruh data tersimpan lokal sehingga tetap tersedia setelah aplikasi ditutup
  dan tanpa koneksi internet (kecuali membuka peta).
