import 'package:flutter_test/flutter_test.dart';
import 'package:hanjo_mobile/core/theme/app_theme.dart';
import 'package:hanjo_mobile/shared/widgets/h_button.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Widget wrap(Widget child) {
    return MaterialApp(
      theme: AppTheme.light,
      home: Scaffold(body: Center(child: child)),
    );
  }

  group('HButton', () {
    testWidgets('renders label and triggers onPressed', (tester) async {
      var tapped = false;
      await tester.pumpWidget(
        wrap(HButton(label: 'Confirm', onPressed: () => tapped = true)),
      );

      expect(find.text('Confirm'), findsOneWidget);
      await tester.tap(find.byType(HButton));
      expect(tapped, isTrue);
    });

    testWidgets('uses pill border radius (999) by default', (tester) async {
      await tester.pumpWidget(
        wrap(HButton(label: 'Pay Now', onPressed: () {})),
      );

      final button = tester.widget<FilledButton>(find.byType(FilledButton));
      final shape = button.style?.shape?.resolve({}) as RoundedRectangleBorder?;
      expect(shape?.borderRadius, BorderRadius.circular(999.0));
    });

    testWidgets('disables interaction when isLoading or disabled is true', (
      tester,
    ) async {
      var tapCount = 0;
      await tester.pumpWidget(
        wrap(
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              HButton(
                label: 'Loading',
                isLoading: true,
                onPressed: () => tapCount++,
              ),
              HButton(
                label: 'Disabled',
                disabled: true,
                onPressed: () => tapCount++,
              ),
            ],
          ),
        ),
      );

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      await tester.tap(find.byType(FilledButton).first);
      await tester.tap(find.byType(FilledButton).last);
      expect(tapCount, 0);
    });

    testWidgets('renders circular icon-only HButton.icon', (tester) async {
      var tapped = false;
      await tester.pumpWidget(
        wrap(
          HButton.icon(
            icon: const Icon(Icons.add),
            tooltip: 'Add',
            onPressed: () => tapped = true,
          ),
        ),
      );

      expect(find.byIcon(Icons.add), findsOneWidget);
      await tester.tap(find.byType(HButton));
      expect(tapped, isTrue);
    });
  });
}
