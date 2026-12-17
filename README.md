
# PPM Sesi 2 - Dasar Flutter dan Widget

## Identitas Mahasiswa

| Keterangan | Informasi |
|---|---|
| Nama | Dimas Budi Santoso |
| NIM | 20240040002 |
| Program Studi | Teknik Informatika |
| Universitas | Universitas Nusa Putra |
| Mata Kuliah | Pemrograman Perangkat Mobile |
| Pertemuan | Sesi 2 |

## Deskripsi Aplikasi

Product & Profile merupakan aplikasi Flutter sederhana
yang menampilkan profil mahasiswa dan informasi produk
Headphone Wireless dengan tema Dark Orange.

Aplikasi menerapkan StatelessWidget, StatefulWidget,
dan pengelolaan state menggunakan setState().

## Fitur Aplikasi

- Kartu profil mahasiswa.
- Banner promo.
- Kartu produk Headphone Wireless.
- Favorite dan Unfavorite.
- Penambahan dan pengurangan Like.
- Penambahan dan pengurangan jumlah produk.
- Batas minimum jumlah produk adalah satu.
- Perhitungan total harga secara otomatis.
- Notifikasi SnackBar.
- Tema Dark Orange.

## Widget yang Digunakan

| Widget | Fungsi |
|---|---|
| Scaffold | Struktur utama halaman |
| AppBar | Menampilkan judul aplikasi |
| StatelessWidget | Komponen profil statis |
| StatefulWidget | Komponen produk interaktif |
| Row | Susunan horizontal |
| Column | Susunan vertikal |
| Container | Banner dan placeholder |
| Card | Kartu profil dan produk |
| Stack | Menumpuk komponen banner |
| Positioned | Mengatur posisi komponen |
| Icon | Menampilkan ikon |
| IconButton | Tombol interaktif |
| ElevatedButton | Tombol tambah ke keranjang |
| SnackBar | Menampilkan notifikasi |
| SingleChildScrollView | Menggulir halaman |

## Screenshot Aplikasi

### 1. Tampilan Profil dan Banner Promo

<img src="screenshots/01_tampilan_profil.png" width="300">

### 2. Tampilan Kartu Produk

<img src="screenshots/02_tampilan_produk.png" width="300">

### 3. Favorite

Ikon hati berubah menjadi merah dan jumlah Like menjadi 1.

<img src="screenshots/03_favorite.png" width="300">

### 4. Unfavorite

Ikon hati kembali kosong dan jumlah Like menjadi 0.

<img src="screenshots/04_unfavorite.png" width="300">

### 5. Penambahan Jumlah Produk

Jumlah produk menjadi 2 dengan total harga Rp300.000.

<img src="screenshots/05_tambah_jumlah.png" width="300">

### 6. Pengurangan Jumlah Produk

Jumlah kembali menjadi 1 dengan total harga Rp150.000.
Tombol minus dinonaktifkan pada jumlah minimum.

<img src="screenshots/06_kurang_jumlah.png" width="300">

### 7. Notifikasi SnackBar

Notifikasi muncul setelah tombol Tambah ke Keranjang ditekan.

<img src="screenshots/07_snackbar.png" width="300">

## Lingkungan Pengembangan

- Flutter 3.50.3 Stable
- Dart 3.14.3
- DevTools 2.61.0
- Visual Studio Code
- Windows 11
- Android 17 (API 37)

## Cara Menjalankan Aplikasi

1. Clone repository.
2. Masuk ke folder project.
3. Jalankan `flutter pub get`.
4. Jalankan `flutter run`.

## Hasil Pengujian

| Pengujian | Hasil |
|---|---|
| Dart Format | Berhasil |
| Flutter Analyze | No issues found! |
| Flutter Test | All tests passed! |
| Favorite | Berhasil |
| Unfavorite | Berhasil |
| Tombol Plus | Berhasil |
| Tombol Minus | Berhasil |
| Batas Minimum Jumlah | Berhasil |
| Perhitungan Total Harga | Berhasil |
| SnackBar | Berhasil |
| Android Emulator | Berhasil |

## Kesimpulan

Aplikasi Product & Profile berhasil menerapkan widget
dasar Flutter, pengelolaan state menggunakan setState(),
perhitungan harga otomatis, serta interaksi pengguna.

Aplikasi telah berhasil dijalankan dan diuji pada
emulator Android.
