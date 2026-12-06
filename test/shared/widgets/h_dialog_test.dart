import 'package:flutter_test/flutter_test.dart';
import 'package:hanjo_mobile/core/theme/app_theme.dart';
import 'package:hanjo_mobile/shared/widgets/h_button.dart';
import 'package:hanjo_mobile/shared/widgets/h_dialog.dart';
import 'package:hanjo_mobile/shared/widgets/h_text_field.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Widget wrap(Widget child) {
    return MaterialApp(
      theme: AppTheme.light,
      home: Scaffold(body: Center(child: child)),
    );
  }

  group('HDialog', () {
    testWidgets('renders title, subtitle, child, and footer slots', (
      tester,
    ) async {
      await tester.pumpWidget(
        wrap(
          HDialog(
            title: 'Hold Bill',
            subtitle: 'Save locally',
            footer: HButton(label: 'Save', onPressed: () {}),
            child: const HTextField(label: 'Table'),
          ),
        ),
      );

      expect(find.text('Hold Bill'), findsOneWidget);
      expect(find.text('Save locally'), findsOneWidget);
      expect(find.text('Table'), findsOneWidget);
      expect(find.text('Save'), findsOneWidget);
    });

    testWidgets('HDialog.show returns typed value and closes via close icon', (
      tester,
    ) async {
      String? result = 'initial';

      await tester.pumpWidget(
        wrap(
          Builder(
            builder: (context) => ElevatedButton(
              onPressed: () async {
                result = await HDialog.show<String>(
                  context,
                  builder: (dialogContext) => HDialog(
                    title: 'Table Name',
                    footer: HButton(
                      label: 'Submit',
                      onPressed: () =>
                          Navigator.of(dialogContext).pop('Table 12'),
                    ),
                    child: const Text('Form Body'),
                  ),
                );
              },
              child: const Text('Open'),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Submit'));
      await tester.pumpAndSettle();
      expect(result, 'Table 12');

      // Reopen and dismiss via close icon -> null
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(LucideIcons.x));
      await tester.pumpAndSettle();
      expect(result, isNull);
    });

    testWidgets(
      'HDialog.show with useRootNavigator: false renders HTextField inside nested MaterialApp',
      (tester) async {
        await tester.pumpWidget(
          WidgetsApp(
            color: const Color(0xFFFFFFFF),
            builder: (context, _) => MaterialApp(
              theme: AppTheme.light,
              home: Scaffold(
                body: Builder(
                  builder: (context) => ElevatedButton(
                    onPressed: () => HDialog.show<void>(
                      context,
                      useRootNavigator: false,
                      builder: (_) => const HDialog(
                        title: 'Open Shift',
                        child: HTextField.currency(label: 'Opening Cash'),
                      ),
                    ),
                    child: const Text('Open'),
                  ),
                ),
              ),
            ),
          ),
        );

        await tester.tap(find.text('Open'));
        await tester.pumpAndSettle();

        expect(find.text('Opening Cash'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  });
}
