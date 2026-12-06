import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hanjo_mobile/features/splash/domain/entities/bootstrap_state.dart';
import 'package:hanjo_mobile/features/splash/domain/repositories/bootstrap_repository.dart';
import 'package:hanjo_mobile/features/splash/presentation/providers/splash_providers.dart';
import 'package:hanjo_mobile/main.dart';
import 'package:material_ui/material_ui.dart';

class _FakeBootstrapRepository implements BootstrapRepository {
  _FakeBootstrapRepository({this.shouldFailOnFirstCall = false});

  bool shouldFailOnFirstCall;
  int callCount = 0;

  @override
  Future<BootstrapDestination> initialize({
    void Function(String message)? onProgress,
  }) async {
    callCount++;
    onProgress?.call('Menyiapkan penyimpanan lokal...');
    await Future<void>.delayed(const Duration(milliseconds: 10));

    if (shouldFailOnFirstCall && callCount == 1) {
      throw Exception('Koneksi gagal');
    }

    return BootstrapDestination.dummyPreview;
  }
}

class _PendingBootstrapRepository implements BootstrapRepository {
  _PendingBootstrapRepository(this.completer);

  final Completer<BootstrapDestination> completer;

  @override
  Future<BootstrapDestination> initialize({
    void Function(String message)? onProgress,
  }) {
    onProgress?.call('Menyiapkan penyimpanan lokal...');
    return completer.future;
  }
}

Widget _buildTestApp(BootstrapRepository repository) {
  return ProviderScope(
    overrides: [bootstrapRepositoryProvider.overrideWithValue(repository)],
    child: const HanjoPosApp(),
  );
}

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  group('SplashPage with GoRouter', () {
    testWidgets('shows loading state and redirects to DummyHomePage', (
      tester,
    ) async {
      final completer = Completer<BootstrapDestination>();
      await tester.pumpWidget(
        _buildTestApp(_PendingBootstrapRepository(completer)),
      );
      await tester.pump();

      expect(find.text('Hanjo POS'), findsOneWidget);
      expect(find.byType(LinearProgressIndicator), findsOneWidget);
      expect(find.text('Menyiapkan penyimpanan lokal...'), findsOneWidget);

      completer.complete(BootstrapDestination.dummyPreview);
      await tester.pumpAndSettle();

      expect(find.text('Dummy POS Home'), findsOneWidget);
    });

    testWidgets('shows error state and recovers on retry', (tester) async {
      final repo = _FakeBootstrapRepository(shouldFailOnFirstCall: true);
      await tester.pumpWidget(_buildTestApp(repo));

      await tester.pumpAndSettle();

      expect(find.text('Gagal menyiapkan aplikasi'), findsOneWidget);
      expect(find.text('Coba Lagi'), findsOneWidget);

      await tester.tap(find.text('Coba Lagi'));
      await tester.pumpAndSettle();

      expect(find.text('Dummy POS Home'), findsOneWidget);
      expect(repo.callCount, 2);
    });

    testWidgets('replays splash when tapping Ulangi Splash', (tester) async {
      final repo = _FakeBootstrapRepository();
      await tester.pumpWidget(_buildTestApp(repo));
      await tester.pumpAndSettle();

      expect(find.text('Dummy POS Home'), findsOneWidget);
      expect(repo.callCount, 1);

      await tester.tap(find.text('Ulangi Splash'));
      await tester.pumpAndSettle();

      expect(find.text('Dummy POS Home'), findsOneWidget);
      expect(repo.callCount, 2);
    });
  });
}
