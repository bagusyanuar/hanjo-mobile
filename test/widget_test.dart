import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hanjo_mobile/main.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('HanjoPosApp renders bootstrap placeholder', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: HanjoPosApp()));
    await tester.pumpAndSettle();

    expect(find.text('Hanjo POS'), findsOneWidget);
    expect(
      find.text('Offline-First Coffee Shop POS Architecture Ready'),
      findsOneWidget,
    );
  });
}
