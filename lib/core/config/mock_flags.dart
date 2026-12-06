/// Per-feature mock data source switches.
///
/// Set a feature flag to `false` once its local DB / backend sync is ready.
abstract final class MockFlags {
  static const bool auth = true;
  static const bool catalog = true;
  static const bool pos = true;
  static const bool orders = true;
  static const bool shift = true;
}
