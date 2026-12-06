import 'package:flutter_test/flutter_test.dart';
import 'package:hanjo_mobile/core/theme/app_theme.dart';
import 'package:hanjo_mobile/shared/widgets/h_text_field.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Widget wrap(Widget child) {
    return MaterialApp(
      theme: AppTheme.light,
      home: Scaffold(
        body: Center(
          child: Padding(padding: const EdgeInsets.all(16), child: child),
        ),
      ),
    );
  }

  group('HTextField', () {
    testWidgets(
      'renders external label, required asterisk, and fires onChanged',
      (tester) async {
        var latest = '';
        await tester.pumpWidget(
          wrap(
            HTextField(
              label: 'Customer Name',
              isRequired: true,
              hint: 'Enter name',
              onChanged: (v) => latest = v,
            ),
          ),
        );

        expect(find.textContaining('Customer Name'), findsOneWidget);
        expect(find.text('Enter name'), findsOneWidget);

        await tester.enterText(find.byType(TextFormField), 'Andi');
        expect(latest, 'Andi');
      },
    );

    testWidgets('shows validation error message when validator fails', (
      tester,
    ) async {
      final formKey = GlobalKey<FormState>();

      await tester.pumpWidget(
        wrap(
          Form(
            key: formKey,
            child: HTextField(
              label: 'Cash',
              validator: (v) =>
                  (v == null || v.isEmpty) ? 'Cash is required' : null,
            ),
          ),
        ),
      );

      expect(formKey.currentState!.validate(), isFalse);
      await tester.pump();
      expect(find.text('Cash is required'), findsOneWidget);
    });

    testWidgets(
      'HTextField.search uses pill border radius (999) and search icon',
      (tester) async {
        await tester.pumpWidget(wrap(const HTextField.search()));

        expect(find.byIcon(LucideIcons.search), findsOneWidget);
        final field = tester.widget<HTextField>(find.byType(HTextField));
        expect(field.borderRadius, 999.0);
      },
    );

    testWidgets('HFieldIconAction triggers onTap when enabled', (tester) async {
      var tapped = false;
      await tester.pumpWidget(
        wrap(
          HTextField.search(
            suffixIcon: HFieldIconAction(
              icon: const Icon(LucideIcons.x),
              tooltip: 'Clear',
              onTap: () => tapped = true,
            ),
          ),
        ),
      );

      await tester.tap(find.byIcon(LucideIcons.x));
      expect(tapped, isTrue);
    });

    testWidgets('HTextField.currency masks input with thousand separators', (
      tester,
    ) async {
      final controller = TextEditingController();
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        wrap(
          HTextField.currency(controller: controller, label: 'Cash Received'),
        ),
      );

      await tester.enterText(find.byType(TextFormField), '1250000');
      expect(controller.text, '1.250.000');
      expect(HCurrencyInputFormatter.parse(controller.text), 1250000);
    });

    test('HCurrencyInputFormatter format and cursor preservation', () {
      const formatter = HCurrencyInputFormatter();
      expect(HCurrencyInputFormatter.format(50000), '50.000');
      expect(HCurrencyInputFormatter.parse('50.000'), 50000);
      expect(HCurrencyInputFormatter.parse(''), isNull);

      // Typing '5' before '0.000' -> '50.000' with cursor at offset 1.
      final result = formatter.formatEditUpdate(
        const TextEditingValue(
          text: '0.000',
          selection: TextSelection.collapsed(offset: 0),
        ),
        const TextEditingValue(
          text: '50.000',
          selection: TextSelection.collapsed(offset: 1),
        ),
      );
      expect(result.text, '50.000');
      expect(result.selection.baseOffset, 1);
    });
  });
}
