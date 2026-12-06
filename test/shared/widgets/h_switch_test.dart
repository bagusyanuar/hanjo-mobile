import 'package:flutter_test/flutter_test.dart';
import 'package:hanjo_mobile/core/theme/app_theme.dart';
import 'package:hanjo_mobile/shared/widgets/h_switch.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Widget wrap(Widget child) {
    return MaterialApp(
      theme: AppTheme.light,
      home: Scaffold(body: Center(child: child)),
    );
  }

  group('HSwitch', () {
    testWidgets('renders label, subtitle, and toggles value on tap', (
      tester,
    ) async {
      var value = false;

      await tester.pumpWidget(
        wrap(
          StatefulBuilder(
            builder: (context, setState) {
              return HSwitch(
                value: value,
                label: 'Auto-Print',
                subtitle: 'Thermal 58mm',
                onChanged: (next) => setState(() => value = next),
              );
            },
          ),
        ),
      );

      expect(find.text('Auto-Print'), findsOneWidget);
      expect(find.text('Thermal 58mm'), findsOneWidget);

      await tester.tap(find.byType(HSwitch));
      await tester.pumpAndSettle();
      expect(value, isTrue);

      await tester.tap(find.byType(HSwitch));
      await tester.pumpAndSettle();
      expect(value, isFalse);
    });

    testWidgets('ignores taps when onChanged is null', (tester) async {
      await tester.pumpWidget(
        wrap(const HSwitch(value: true, label: 'Locked', onChanged: null)),
      );

      await tester.tap(find.byType(HSwitch));
      await tester.pump();
      expect(tester.takeException(), isNull);
    });
  });
}
