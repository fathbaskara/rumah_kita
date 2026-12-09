# RumahKita

Aplikasi rumah tangga Android **100% offline-first** berbasis **Flutter (Dart + Drift/SQLite)** dalam Bahasa Indonesia (IDR/Rp), dirancang untuk digunakan bersama oleh **Suami & Istri** dengan sinkronisasi kronologis antar-HP melalui Wi-Fi lokal / Hotspot tanpa server cloud.

## Fitur Utama

- **Keuangan Rumah Tangga, CC, PayLater & Cicilan**
  - Pencatatan pemasukan & pengeluaran dengan filter bulanan, dompet/rekening, dan peran (Suami / Istri / Gabungan).
  - Dukungan akun **Kartu Kredit (CC)** dan **PayLater** lengkap dengan limit, sisa limit, tanggal cetak/jatuh tempo, jadwal **Cicilan** (`3x`, `6x`, `12x`, `24x`), dan pembayaran tagihan tanpa pencatatan ganda.
  - Biaya BBM, servis, dan pajak kendaraan otomatis terhubung ke Pengeluaran.
- **Daftar Aset & Stock Opname**
  - Inventaris aset rumah per ruangan dan sesi audit fisik (*Stock Opname*) dengan penghitungan selisih dan kondisi barang.
- **Kendaraan (Ilustrasi 2D Motor/Mobil, Trail GPS Strava-style, `km/L`, & Pajak)**
  - Peta ilustrasi vektor 2D interaktif untuk Motor & Mobil dengan pin komponen (Ban Depan, Ban Belakang, Mesin, Oli, Rem & Aki) + kategori **Lainnya**.
  - Perekam rute GPS offline (*Strava-style*) yang menghitung jarak, durasi di jalan, persentase waktu macet (*idle*), dan **Umur Oli berbasis Jam Jalan** untuk kondisi kemacetan harian.
  - Kalkulasi konsumsi BBM (`km/Liter`), jadwal servis berikutnya, dan pengingat Pajak STNK tahunan & 5 tahunan.
- **Jadwal Sholat Offline & Native Full-Screen Alarm**
  - Perhitungan waktu sholat offline standar **Kemenag RI** (40+ preset kota Indonesia & GPS offline).
  - Alarm pra-Adzan per waktu sholat yang otomatis menyesuaikan setiap hari dan berbunyi layar penuh di atas *lockscreen* (`AlarmManager.setAlarmClock` + `PrayerAlarmActivity` + audio `USAGE_ALARM`).
- **Sinkronisasi Offline Suami & Istri**
  - Sinkronisasi dua arah via **Wi-Fi rumah / Hotspot HP** (Auto-Discovery UDP, Scan QR, IP manual) serta cadangan ekspor/impor file `.rkjson`.
  - Penggabungan kronologis berbasis UUIDv4 + *Hybrid Logical Clock* (HLC) dengan dukungan *soft-delete tombstone*.

## Build & Test

```bash
flutter pub get
dart run build_runner build
flutter test
flutter build apk --release
```
