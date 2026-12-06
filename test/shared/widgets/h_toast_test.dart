import 'package:flutter_test/flutter_test.dart';
import 'package:hanjo_mobile/core/theme/app_theme.dart';
import 'package:hanjo_mobile/shared/widgets/h_toast.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Widget wrap(Widget child) {
    return MaterialApp(
      theme: AppTheme.light,
      home: Scaffold(body: Center(child: child)),
    );
  }

  group('HToast', () {
    testWidgets('HToastCard renders title, message, action, and dismiss', (
      tester,
    ) async {
      var actionTapped = false;
      var dismissTapped = false;

      await tester.pumpWidget(
        wrap(
          HToastCard(
            title: 'Saved Offline',
            message: 'Queued for sync',
            tone: HToastTone.warning,
            actionLabel: 'Undo',
            onAction: () => actionTapped = true,
            onDismiss: () => dismissTapped = true,
          ),
        ),
      );

      expect(find.text('Saved Offline'), findsOneWidget);
      expect(find.text('Queued for sync'), findsOneWidget);

      await tester.tap(find.text('Undo'));
      expect(actionTapped, isTrue);

      await tester.tap(find.byIcon(LucideIcons.x));
      expect(dismissTapped, isTrue);
    });

    testWidgets(
      'HToast.show inserts overlay and auto-dismisses after duration',
      (tester) async {
        await tester.pumpWidget(
          wrap(
            Builder(
              builder: (context) => ElevatedButton(
                onPressed: () => HToast.show(
                  context,
                  message: 'Order #2140 synced',
                  duration: const Duration(seconds: 2),
                ),
                child: const Text('Trigger'),
              ),
            ),
          ),
        );

        await tester.tap(find.text('Trigger'));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 250));

        expect(find.text('Order #2140 synced'), findsOneWidget);

        await tester.pump(const Duration(seconds: 2));
        await tester.pumpAndSettle();

        expect(find.text('Order #2140 synced'), findsNothing);
      },
    );
  });
}
