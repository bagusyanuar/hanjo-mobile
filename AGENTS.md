# AGENTS.md — hanjo_mobile

Primary development guide for the **hanjo_mobile** Flutter project — an **offline-first Coffee Shop POS** integrated with `hanjo-erp` (primary target: **Android**).

## 1. Project Overview
- **Package**: `hanjo_mobile`
- **Primary Target**: Android mobile & tablet
- **Architecture**: Feature-First Clean Architecture (`domain`, `data`, `presentation`) with **Offline-First** local storage & sync queue
- **Tech Stack**: Flutter (Dart `^3.14.0`), `flutter_riverpod` (state management & DI), `dio` (ERP sync), Material Design (`material_ui`), standard lints via `flutter_lints` (`analysis_options.yaml`).

## 2. Mandatory Verification Commands
Before considering any change complete, ensure the following commands pass cleanly:
- **Static analysis**: `flutter analyze` (must report `No issues found!`; avoid `// ignore:` without a clear justification)
- **Formatting**: `dart format .`
- **Testing**: `flutter test`
- **Dependencies** (whenever `pubspec.yaml` changes): `flutter pub get`

## 3. Modular Rules (`.agents/rules/`)
Detailed domain rules are split into `.agents/rules/`:
- `dart-flutter-standards.md` — Clean Architecture layers, Offline-First data flow, Riverpod state management/DI, `lib/` structure, naming, widget best practices, lifecycle, async safety, and null safety.
- `android-ui-ux.md` — POS responsiveness (mobile & tablet), overflow prevention, Material 3 theming, async UI states, and Android ergonomics.
- `visual-craft-anti-slop.md` — Coffee Shop POS visual craft, Bento composition, semantic POS accents, and anti-AI-slop standards.
- `android-platform-security.md` — `android/` configuration, permissions (e.g., Bluetooth thermal printer), and credential security.
- `testing-and-dependencies.md` — Unit/widget testing standards, dependency management, and assets.
