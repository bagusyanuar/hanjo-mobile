import 'package:flutter_test/flutter_test.dart';
import 'package:hanjo_mobile/core/theme/app_theme.dart';
import 'package:hanjo_mobile/shared/widgets/h_chip.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Widget wrap(Widget child) {
    return MaterialApp(
      theme: AppTheme.light,
      home: Scaffold(body: Center(child: child)),
    );
  }

  group('HChip', () {
    testWidgets('renders label, count, and toggles selection', (tester) async {
      bool? nextSelected;
      await tester.pumpWidget(
        wrap(
          HChip(
            label: 'Coffee',
            count: 12,
            selected: false,
            onSelected: (value) => nextSelected = value,
          ),
        ),
      );

      expect(find.text('Coffee'), findsOneWidget);
      expect(find.text('12'), findsOneWidget);

      await tester.tap(find.byType(HChip));
      expect(nextSelected, isTrue);
    });

    testWidgets('uses brandPrimaryTint when tonal primary chip is selected', (
      tester,
    ) async {
      await tester.pumpWidget(wrap(const HChip(label: 'Iced', selected: true)));

      final container = tester.widget<AnimatedContainer>(
        find.byType(AnimatedContainer),
      );
      final decoration = container.decoration as BoxDecoration?;
      expect(decoration?.color, AppColors.brandPrimaryTint);
    });

    testWidgets('triggers onDeleted and ignores taps when disabled', (
      tester,
    ) async {
      var deleted = false;
      var tappedWhenDisabled = false;

      await tester.pumpWidget(
        wrap(
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              HChip(label: 'Oat Milk', onDeleted: () => deleted = true),
              HChip(
                label: 'Disabled',
                enabled: false,
                onTap: () => tappedWhenDisabled = true,
              ),
            ],
          ),
        ),
      );

      await tester.tap(find.byIcon(LucideIcons.x));
      expect(deleted, isTrue);

      await tester.tap(find.text('Disabled'));
      expect(tappedWhenDisabled, isFalse);
    });
  });
}
