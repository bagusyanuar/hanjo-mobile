import 'package:hanjo_mobile/features/splash/domain/entities/bootstrap_state.dart';

/// Contract for running offline-first startup initialization tasks.
abstract interface class BootstrapRepository {
  /// Runs startup checks (local storage, session, initial sync) and emits
  /// progress messages before returning the resolved [BootstrapDestination].
  Future<BootstrapDestination> initialize({
    void Function(String message)? onProgress,
  });
}
