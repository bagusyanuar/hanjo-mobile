import 'package:flutter_test/flutter_test.dart';
import 'package:hanjo_mobile/core/theme/app_theme.dart';
import 'package:hanjo_mobile/shared/widgets/h_checkbox.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Widget wrap(Widget child) {
    return MaterialApp(
      theme: AppTheme.light,
      home: Scaffold(body: Center(child: child)),
    );
  }

  group('HCheckbox', () {
    testWidgets('toggles boolean state and renders label and subtitle', (
      tester,
    ) async {
      bool? checked = false;

      await tester.pumpWidget(
        wrap(
          StatefulBuilder(
            builder: (context, setState) {
              return HCheckbox(
                value: checked,
                label: 'Extra Espresso Shot',
                subtitle: '+Rp 6.000',
                onChanged: (next) => setState(() => checked = next),
              );
            },
          ),
        ),
      );

      expect(find.text('Extra Espresso Shot'), findsOneWidget);
      expect(find.text('+Rp 6.000'), findsOneWidget);

      await tester.tap(find.byType(HCheckbox));
      await tester.pumpAndSettle();
      expect(checked, isTrue);
      expect(find.byIcon(LucideIcons.check), findsOneWidget);

      await tester.tap(find.byType(HCheckbox));
      await tester.pumpAndSettle();
      expect(checked, isFalse);
    });

    testWidgets('cycles false -> true -> null -> false when tristate is true', (
      tester,
    ) async {
      bool? state = false;

      await tester.pumpWidget(
        wrap(
          StatefulBuilder(
            builder: (context, setState) {
              return HCheckbox(
                value: state,
                tristate: true,
                label: 'Tristate',
                onChanged: (next) => setState(() => state = next),
              );
            },
          ),
        ),
      );

      await tester.tap(find.byType(HCheckbox));
      await tester.pumpAndSettle();
      expect(state, isTrue);

      await tester.tap(find.byType(HCheckbox));
      await tester.pumpAndSettle();
      expect(state, isNull);
      expect(find.byIcon(LucideIcons.minus), findsOneWidget);

      await tester.tap(find.byType(HCheckbox));
      await tester.pumpAndSettle();
      expect(state, isFalse);
    });

    testWidgets('ignores taps when onChanged is null', (tester) async {
      await tester.pumpWidget(
        wrap(const HCheckbox(value: true, label: 'Disabled', onChanged: null)),
      );

      await tester.tap(find.byType(HCheckbox));
      await tester.pump();
      expect(tester.takeException(), isNull);
    });
  });
}
