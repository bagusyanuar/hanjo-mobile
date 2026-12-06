import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hanjo_mobile/features/splash/data/repositories/mock_bootstrap_repository.dart';
import 'package:hanjo_mobile/features/splash/domain/entities/bootstrap_state.dart';
import 'package:hanjo_mobile/features/splash/domain/repositories/bootstrap_repository.dart';

/// Lifecycle phase of the splash bootstrap screen.
enum SplashPhase { loading, ready, error }

/// UI state for [SplashController].
class SplashUiState {
  const SplashUiState({
    required this.phase,
    required this.statusMessage,
    this.destination,
    this.errorMessage,
  });

  const SplashUiState.loading([this.statusMessage = 'Memulai aplikasi...'])
    : phase = SplashPhase.loading,
      destination = null,
      errorMessage = null;

  final SplashPhase phase;
  final String statusMessage;
  final BootstrapDestination? destination;
  final String? errorMessage;
}

final bootstrapRepositoryProvider = Provider<BootstrapRepository>((ref) {
  return const MockBootstrapRepository();
});

final splashControllerProvider =
    NotifierProvider<SplashController, SplashUiState>(SplashController.new);

/// Coordinates startup initialization before routing out of the splash screen.
class SplashController extends Notifier<SplashUiState> {
  bool _isRunning = false;

  @override
  SplashUiState build() {
    Future.microtask(startBootstrap);
    return const SplashUiState.loading();
  }

  /// Runs or retries the bootstrap sequence.
  Future<void> startBootstrap() async {
    if (_isRunning) return;
    _isRunning = true;

    state = const SplashUiState.loading();

    try {
      final repository = ref.read(bootstrapRepositoryProvider);
      final destination = await repository.initialize(
        onProgress: (message) {
          if (!ref.mounted) return;
          state = SplashUiState(
            phase: SplashPhase.loading,
            statusMessage: message,
          );
        },
      );

      if (!ref.mounted) return;
      state = SplashUiState(
        phase: SplashPhase.ready,
        statusMessage: 'Siap digunakan',
        destination: destination,
      );
    } catch (error) {
      if (!ref.mounted) return;
      state = SplashUiState(
        phase: SplashPhase.error,
        statusMessage: 'Gagal menyiapkan aplikasi',
        errorMessage: error.toString(),
      );
    } finally {
      _isRunning = false;
    }
  }
}
