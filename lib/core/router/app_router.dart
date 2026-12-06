import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hanjo_mobile/features/splash/domain/entities/bootstrap_state.dart';
import 'package:hanjo_mobile/features/splash/presentation/pages/dummy_home_page.dart';
import 'package:hanjo_mobile/features/splash/presentation/pages/splash_page.dart';
import 'package:hanjo_mobile/features/splash/presentation/providers/splash_providers.dart';
import 'package:material_ui/material_ui.dart';

/// Centralized route paths for the Hanjo POS application.
abstract final class AppRoutes {
  static const String splash = '/splash';
  static const String dummyHome = '/dummy-home';
}

/// Centralized [GoRouter] provider with Riverpod-driven redirect guards.
final appRouterProvider = Provider<GoRouter>((ref) {
  final refreshNotifier = _RouterRefreshNotifier();

  ref.listen<SplashUiState>(splashControllerProvider, (_, _) {
    refreshNotifier.refresh();
  });

  final router = GoRouter(
    initialLocation: AppRoutes.splash,
    refreshListenable: refreshNotifier,
    redirect: (context, state) {
      final splashState = ref.read(splashControllerProvider);
      final isOnSplash = state.matchedLocation == AppRoutes.splash;

      if (splashState.phase != SplashPhase.ready) {
        return isOnSplash ? null : AppRoutes.splash;
      }

      if (isOnSplash) {
        return switch (splashState.destination) {
          BootstrapDestination.dummyPreview ||
          BootstrapDestination.login ||
          BootstrapDestination.posHome ||
          null => AppRoutes.dummyHome,
        };
      }

      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        pageBuilder: (context, state) =>
            _fadePage(key: state.pageKey, child: const SplashPage()),
      ),
      GoRoute(
        path: AppRoutes.dummyHome,
        pageBuilder: (context, state) =>
            _fadePage(key: state.pageKey, child: const DummyHomePage()),
      ),
    ],
  );

  ref.onDispose(() {
    router.dispose();
    refreshNotifier.dispose();
  });

  return router;
});

CustomTransitionPage<void> _fadePage({
  required LocalKey key,
  required Widget child,
}) {
  return CustomTransitionPage<void>(
    key: key,
    child: child,
    transitionDuration: const Duration(milliseconds: 280),
    transitionsBuilder: (_, animation, _, child) =>
        FadeTransition(opacity: animation, child: child),
  );
}

class _RouterRefreshNotifier extends ChangeNotifier {
  void refresh() => notifyListeners();
}
