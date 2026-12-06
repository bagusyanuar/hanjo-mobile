import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hanjo_mobile/features/splash/data/repositories/mock_bootstrap_repository.dart';
import 'package:hanjo_mobile/features/splash/presentation/providers/splash_providers.dart';
import 'package:hanjo_mobile/main.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets(
    'HanjoPosApp boots into SplashPage and redirects to DummyHomePage',
    (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            bootstrapRepositoryProvider.overrideWithValue(
              const MockBootstrapRepository(
                stepDelay: Duration(milliseconds: 10),
              ),
            ),
          ],
          child: const HanjoPosApp(),
        ),
      );

      expect(find.text('Hanjo POS'), findsOneWidget);

      await tester.pumpAndSettle();

      expect(find.text('Dummy POS Home'), findsOneWidget);
    },
  );
}
