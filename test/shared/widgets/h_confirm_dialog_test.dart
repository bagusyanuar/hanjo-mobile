import 'package:flutter_test/flutter_test.dart';
import 'package:hanjo_mobile/core/theme/app_theme.dart';
import 'package:hanjo_mobile/shared/widgets/h_confirm_dialog.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Widget wrap(Widget child) {
    return MaterialApp(
      theme: AppTheme.light,
      home: Scaffold(body: Center(child: child)),
    );
  }

  group('HConfirmDialog', () {
    testWidgets('HConfirmDialog.show returns true when confirmed', (
      tester,
    ) async {
      bool? result;
      await tester.pumpWidget(
        wrap(
          Builder(
            builder: (context) => ElevatedButton(
              onPressed: () async {
                result = await HConfirmDialog.show(
                  context,
                  title: 'Void Order?',
                  message: 'This action cannot be undone.',
                  confirmLabel: 'Void',
                  cancelLabel: 'Back',
                  tone: HConfirmDialogTone.destructive,
                );
              },
              child: const Text('Open'),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      expect(find.text('Void Order?'), findsOneWidget);
      expect(find.text('This action cannot be undone.'), findsOneWidget);

      await tester.tap(find.text('Void'));
      await tester.pumpAndSettle();

      expect(result, isTrue);
    });

    testWidgets('HConfirmDialog.show returns false when cancelled', (
      tester,
    ) async {
      bool? result;
      await tester.pumpWidget(
        wrap(
          Builder(
            builder: (context) => ElevatedButton(
              onPressed: () async {
                result = await HConfirmDialog.show(
                  context,
                  title: 'Close Shift?',
                  message: 'Confirm cash count.',
                  confirmLabel: 'Close',
                  cancelLabel: 'Cancel',
                );
              },
              child: const Text('Open'),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();

      expect(result, isFalse);
    });
  });
}
