# KosFinder Mini

Aplikasi Flutter pertama untuk mata kuliah Pemrograman Mobile: daftar kos sederhana
dengan pencarian nama dan penanda favorit. Seluruh data berupa dummy data lokal,
tanpa backend dan tanpa package tambahan.

## Fitur

- 6 data kos contoh (nama, lokasi, harga per bulan)
- Pencarian nama kos secara case-insensitive
- Tombol favorit (ikon hati) pada setiap kartu
- Empty state "Kos tidak ditemukan"

## Menjalankan

```bash
flutter pub get
flutter run -d chrome
```

## Pemeriksaan

```bash
flutter analyze
flutter test
```

## Struktur

- `lib/main.dart` — seluruh UI (MaterialApp, daftar kos, pencarian, favorit)
- `test/widget_test.dart` — pengujian widget: jumlah data, pencarian, favorit
