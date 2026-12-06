import 'package:flutter_test/flutter_test.dart';
import 'package:hanjo_mobile/core/theme/app_theme.dart';
import 'package:hanjo_mobile/shared/widgets/h_quantity_stepper.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Widget wrap(Widget child) {
    return MaterialApp(
      theme: AppTheme.light,
      home: Scaffold(body: Center(child: child)),
    );
  }

  group('HQuantityStepper', () {
    testWidgets('increments and decrements within min and max bounds', (
      tester,
    ) async {
      var qty = 1;
      await tester.pumpWidget(
        wrap(
          StatefulBuilder(
            builder: (context, setState) {
              return HQuantityStepper(
                value: qty,
                min: 1,
                max: 2,
                onChanged: (next) => setState(() => qty = next),
              );
            },
          ),
        ),
      );

      expect(find.text('1'), findsOneWidget);

      await tester.tap(find.byIcon(LucideIcons.minus));
      await tester.pump();
      expect(find.text('1'), findsOneWidget);

      await tester.tap(find.byIcon(LucideIcons.plus));
      await tester.pump();
      expect(find.text('2'), findsOneWidget);

      await tester.tap(find.byIcon(LucideIcons.plus));
      await tester.pump();
      expect(find.text('2'), findsOneWidget);

      await tester.tap(find.byIcon(LucideIcons.minus));
      await tester.pump();
      expect(find.text('1'), findsOneWidget);
    });

    testWidgets(
      'collapses to single + button at 0 when collapseWhenZero is true',
      (tester) async {
        var qty = 0;
        await tester.pumpWidget(
          wrap(
            StatefulBuilder(
              builder: (context, setState) {
                return HQuantityStepper(
                  value: qty,
                  min: 0,
                  collapseWhenZero: true,
                  size: HQuantityStepperSize.small,
                  onChanged: (next) => setState(() => qty = next),
                );
              },
            ),
          ),
        );

        expect(find.byIcon(LucideIcons.plus), findsOneWidget);
        expect(find.byIcon(LucideIcons.minus), findsNothing);
        expect(find.text('0'), findsNothing);

        await tester.tap(find.byIcon(LucideIcons.plus));
        await tester.pumpAndSettle();

        expect(find.byIcon(LucideIcons.minus), findsOneWidget);
        expect(find.text('1'), findsOneWidget);

        await tester.tap(find.byIcon(LucideIcons.minus));
        await tester.pumpAndSettle();

        expect(find.byIcon(LucideIcons.minus), findsNothing);
        expect(find.text('0'), findsNothing);
      },
    );

    testWidgets('matches small (36), medium (48), and large (56) heights', (
      tester,
    ) async {
      await tester.pumpWidget(
        wrap(
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              HQuantityStepper(
                value: 1,
                size: HQuantityStepperSize.small,
                onChanged: (_) {},
              ),
              HQuantityStepper(
                value: 1,
                size: HQuantityStepperSize.medium,
                onChanged: (_) {},
              ),
              HQuantityStepper(
                value: 1,
                size: HQuantityStepperSize.large,
                onChanged: (_) {},
              ),
            ],
          ),
        ),
      );

      final steppers = find.byType(HQuantityStepper);
      expect(tester.getSize(steppers.at(0)).height, 36.0);
      expect(tester.getSize(steppers.at(1)).height, 48.0);
      expect(tester.getSize(steppers.at(2)).height, 56.0);
    });

    testWidgets(
      'collapses to single + button at 0 when collapseWhenZero is true',
      (tester) async {
        var qty = 0;
        await tester.pumpWidget(
          wrap(
            StatefulBuilder(
              builder: (context, setState) {
                return HQuantityStepper(
                  value: qty,
                  min: 0,
                  collapseWhenZero: true,
                  size: HQuantityStepperSize.small,
                  onChanged: (next) => setState(() => qty = next),
                );
              },
            ),
          ),
        );

        expect(find.byIcon(LucideIcons.plus), findsOneWidget);
        expect(find.byIcon(LucideIcons.minus), findsNothing);
        expect(find.text('0'), findsNothing);

        await tester.tap(find.byIcon(LucideIcons.plus));
        await tester.pumpAndSettle();

        expect(find.byIcon(LucideIcons.minus), findsOneWidget);
        expect(find.text('1'), findsOneWidget);

        await tester.tap(find.byIcon(LucideIcons.minus));
        await tester.pumpAndSettle();

        expect(find.byIcon(LucideIcons.minus), findsNothing);
        expect(find.text('0'), findsNothing);
      },
    );

    testWidgets('matches small (36), medium (48), and large (56) heights', (
      tester,
    ) async {
      await tester.pumpWidget(
        wrap(
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              HQuantityStepper(
                value: 1,
                size: HQuantityStepperSize.small,
                onChanged: (_) {},
              ),
              HQuantityStepper(
                value: 1,
                size: HQuantityStepperSize.medium,
                onChanged: (_) {},
              ),
              HQuantityStepper(
                value: 1,
                size: HQuantityStepperSize.large,
                onChanged: (_) {},
              ),
            ],
          ),
        ),
      );

      final steppers = find.byType(HQuantityStepper);
      expect(tester.getSize(steppers.at(0)).height, 36.0);
      expect(tester.getSize(steppers.at(1)).height, 48.0);
      expect(tester.getSize(steppers.at(2)).height, 56.0);
    });

    testWidgets('shows trash icon at value 1 when showTrashAtMin is true', (
      tester,
    ) async {
      var nextValue = -1;
      await tester.pumpWidget(
        wrap(
          HQuantityStepper(
            value: 1,
            min: 0,
            showTrashAtMin: true,
            onChanged: (next) => nextValue = next,
          ),
        ),
      );

      expect(find.byIcon(LucideIcons.trash2), findsOneWidget);
      await tester.tap(find.byIcon(LucideIcons.trash2));
      expect(nextValue, 0);
    });

    testWidgets('ignores taps when disabled', (tester) async {
      var changed = false;
      await tester.pumpWidget(
        wrap(
          HQuantityStepper(
            value: 2,
            enabled: false,
            onChanged: (_) => changed = true,
          ),
        ),
      );

      await tester.tap(find.byIcon(LucideIcons.plus));
      await tester.tap(find.byIcon(LucideIcons.minus));
      expect(changed, isFalse);
    });
  });
}
