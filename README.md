# hanjo_mobile

Aplikasi **Point of Sale (POS) Coffee Shop** berbasis Flutter dengan arsitektur **Offline-First** yang terintegrasi dengan `hanjo-erp` (target utama: **Android** mobile & tablet).

## Konteks & Tujuan Project

- **Domain**: Operasional kasir (*Point of Sale*) untuk coffee shop — mencakup katalog menu & modifier, keranjang & checkout, riwayat transaksi/open bill, manajemen shift kasir, serta cetak struk thermal.
- **Pendekatan Offline-First**: Seluruh transaksi dan operasional kasir tetap berjalan penuh tanpa koneksi internet menggunakan penyimpanan lokal sebagai *source of truth*, lalu disinkronkan ke `hanjo-erp` secara bertahap ketika perangkat kembali online.
- **Target Pengguna**: Kasir & staf outlet coffee shop.

## Arsitektur & Tech Stack

- **Target Utama**: Android (mobile & tablet)
- **Arsitektur**: Feature-First Clean Architecture (`domain`, `data`, `presentation`) + Offline-First sync queue
- **Tech Stack**:
  - Dart SDK `^3.14.0` & Flutter
  - `flutter_riverpod` (`^3.5.0`) untuk state management & dependency injection
  - `dio` (`^5.11.1`) untuk komunikasi API & sinkronisasi ke `hanjo-erp`
  - `material_ui` (`^1.1.0`) dengan Material 3 theming (`AppTheme.light` / `AppTheme.dark`)
  - `google_fonts` (`^9.0.0`) & `lucide_icons_flutter` (`^4.0.5`)
  - `widgetbook` (`^3.25.0`, dev) untuk preview komponen UI reusable
- **Panduan Pengembangan**: Lihat [AGENTS.md](AGENTS.md) dan aturan detail di `.agents/rules/`.

## Struktur Direktori Utama

```text
lib/
  core/
    config/mock_flags.dart     # Switch mock/real source per fitur
    error/                     # Failure, AppException, dan Result<T>
    network/dio_client.dart    # Konfigurasi Dio client untuk hanjo-erp
    sync/sync_status.dart      # Status sinkronisasi offline-first
    theme/                     # AppTheme, AppColors, BentoTokens, ThemeModeNotifier
  shared/
    widgets/                   # Komponen UI reusable (prefix H, mis. HButton)
  features/                    # Modul fitur (domain, data, presentation)
  main.dart                    # Entry point (ProviderScope + HanjoPosApp)
widgetbook/
  main.dart                    # Entrypoint Widgetbook untuk preview komponen UI
test/                          # Unit & widget tests (mirror struktur lib/)
.agents/
  rules/                       # Standar arsitektur, UI/UX, keamanan, testing
  skills/                      # Workflow skill (scaffold, testing, git-commit, dll.)
```

## Cara Menjalankan Project

### 1. Prasyarat
- Flutter SDK (kompatibel dengan Dart `^3.14.0`)
- Android SDK / Android Studio (untuk perangkat Android fisik atau emulator)

### 2. Install Dependencies
```zsh
flutter pub get
```

### 3. Koneksi Perangkat Android (Wireless Debugging / USB)

Untuk menjalankan langsung di HP Android secara wireless (Wi-Fi yang sama antara Mac & HP):

1. Aktifkan **Developer options → Wireless debugging** di HP Android.
2. Jika baru pertama kali menghubungkan Mac dan HP, lakukan pairing:
   ```zsh
   adb pair <IP>:<PORT_PAIRING>
   ```
   Masukkan 6 digit pairing code yang tampil di layar HP.
3. Sambungkan ke port utama Wireless debugging:
   ```zsh
   adb connect <IP>:<PORT_UTAMA>
   ```
4. Pastikan perangkat terdeteksi:
   ```zsh
   flutter devices
   ```

*(Jika `adb` belum ada di `PATH` macOS, gunakan `~/Library/Android/sdk/platform-tools/adb` atau tambahkan ke `~/.zshrc`. Untuk memutus koneksi wireless, jalankan `adb disconnect`.)*

### 4. Menjalankan Aplikasi

```zsh
flutter run
```
*(Tambahkan `-d <device_id>` jika ada lebih dari satu perangkat/emulator aktif, atau `--dart-define=API_BASE_URL=https://...` untuk mengarahkan endpoint `hanjo-erp`.)*

#### Kontrol di Terminal `flutter run`:
- **`r`** → **Hot Reload** (update perubahan UI cepat tanpa reset state)
- **`R`** → **Hot Restart** (ulang aplikasi dari `main()`)
- **`q`** → **Quit** (hentikan sesi `flutter run`)

## Preview Komponen Reusable (Widgetbook)

Project ini menggunakan **Widgetbook** untuk preview dan pengujian visual komponen UI secara terisolasi, lengkap dengan toggle **Light/Dark theme** dan **Text Scale**.

```zsh
# Jalankan di perangkat Android / emulator aktif
flutter run -t widgetbook/main.dart

# Atau jalankan di Chrome (jika tersedia)
flutter run -t widgetbook/main.dart -d chrome
```

## Verifikasi & Testing

Sebelum melakukan commit, pastikan seluruh pemeriksaan berikut lolos:

```zsh
dart format .
flutter analyze
flutter test
```
