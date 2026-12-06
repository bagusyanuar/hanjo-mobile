import 'package:flutter_test/flutter_test.dart';
import 'package:hanjo_mobile/core/theme/app_theme.dart';
import 'package:hanjo_mobile/shared/widgets/h_radio.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Widget wrap(Widget child) {
    return MaterialApp(
      theme: AppTheme.light,
      home: Scaffold(body: Center(child: child)),
    );
  }

  group('HRadio', () {
    testWidgets('renders label, subtitle, and updates groupValue on tap', (
      tester,
    ) async {
      String? selected = 'regular';

      await tester.pumpWidget(
        wrap(
          StatefulBuilder(
            builder: (context, setState) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  HRadio<String>(
                    value: 'regular',
                    groupValue: selected,
                    label: 'Regular Milk',
                    onChanged: (next) => setState(() => selected = next),
                  ),
                  HRadio<String>(
                    value: 'oat',
                    groupValue: selected,
                    label: 'Oat Milk',
                    subtitle: '+Rp 8.000',
                    onChanged: (next) => setState(() => selected = next),
                  ),
                ],
              );
            },
          ),
        ),
      );

      expect(find.text('Regular Milk'), findsOneWidget);
      expect(find.text('Oat Milk'), findsOneWidget);
      expect(find.text('+Rp 8.000'), findsOneWidget);

      await tester.tap(find.text('Oat Milk'));
      await tester.pumpAndSettle();
      expect(selected, 'oat');
    });

    testWidgets('ignores taps when onChanged is null', (tester) async {
      await tester.pumpWidget(
        wrap(
          const HRadio<String>(
            value: 'disabled',
            groupValue: 'other',
            label: 'Unavailable',
            onChanged: null,
          ),
        ),
      );

      await tester.tap(find.text('Unavailable'));
      await tester.pump();
      expect(tester.takeException(), isNull);
    });
  });
}
