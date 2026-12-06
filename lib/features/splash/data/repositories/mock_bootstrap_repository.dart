import 'package:hanjo_mobile/features/splash/domain/entities/bootstrap_state.dart';
import 'package:hanjo_mobile/features/splash/domain/repositories/bootstrap_repository.dart';

/// Mock implementation of [BootstrapRepository] for previewing the splash flow.
class MockBootstrapRepository implements BootstrapRepository {
  const MockBootstrapRepository({
    this.stepDelay = const Duration(milliseconds: 550),
  });

  final Duration stepDelay;

  @override
  Future<BootstrapDestination> initialize({
    void Function(String message)? onProgress,
  }) async {
    onProgress?.call('Menyiapkan penyimpanan lokal...');
    await Future<void>.delayed(stepDelay);

    onProgress?.call('Memeriksa sesi kasir...');
    await Future<void>.delayed(stepDelay);

    onProgress?.call('Menyiapkan katalog menu...');
    await Future<void>.delayed(stepDelay);

    return BootstrapDestination.dummyPreview;
  }
}
