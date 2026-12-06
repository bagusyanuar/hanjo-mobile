# Testing, Dependencies & Assets

## Dependencies & Assets (`pubspec.yaml`)
- Prefer the Flutter SDK and existing packages in `pubspec.yaml` before adding new dependencies.
- Run `flutter pub get` whenever `pubspec.yaml` is modified.
- Register every added asset (images, icons, fonts) in `pubspec.yaml` and remove unused assets.

## Testing (`test/`)
- Mirror the `lib/` directory structure under `test/` with a `_test.dart` suffix (e.g., `lib/features/pos/domain/usecases/checkout_order_usecase.dart` → `test/features/pos/domain/usecases/checkout_order_usecase_test.dart`).
- Add or update unit tests for `domain/` (use cases, entities) and `data/` (repositories, mappers, offline queue), and widget tests for key `presentation/` flows in `test/`.
- For Riverpod tests, use `ProviderContainer` (unit tests) and `ProviderScope(overrides: [...])` (widget tests) to mock repositories or use cases cleanly.
- Ensure all tests in `test/` pass (`flutter test`) after code changes.
