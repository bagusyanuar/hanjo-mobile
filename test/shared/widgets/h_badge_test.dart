import 'package:flutter_test/flutter_test.dart';
import 'package:hanjo_mobile/core/theme/app_theme.dart';
import 'package:hanjo_mobile/shared/widgets/h_badge.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Widget wrap(Widget child) {
    return MaterialApp(
      theme: AppTheme.light,
      home: Scaffold(body: Center(child: child)),
    );
  }

  group('HBadge', () {
    testWidgets('renders label and optional leading/trailing slots', (
      tester,
    ) async {
      await tester.pumpWidget(
        wrap(
          const HBadge(
            label: 'Pending Sync',
            tone: HBadgeTone.warning,
            leading: Icon(Icons.cloud_off),
            trailing: Icon(Icons.chevron_right),
          ),
        ),
      );

      expect(find.text('Pending Sync'), findsOneWidget);
      expect(find.byIcon(Icons.cloud_off), findsOneWidget);
      expect(find.byIcon(Icons.chevron_right), findsOneWidget);
    });

    testWidgets('uses pill border radius and solid tone background', (
      tester,
    ) async {
      await tester.pumpWidget(
        wrap(
          const HBadge(
            label: 'Completed',
            variant: HBadgeVariant.solid,
            tone: HBadgeTone.success,
          ),
        ),
      );

      final material = tester.widget<Material>(
        find.descendant(
          of: find.byType(HBadge),
          matching: find.byType(Material),
        ),
      );
      expect(material.color, AppColors.syncedEmerald);

      final shape = material.shape as RoundedRectangleBorder?;
      expect(shape?.borderRadius, BorderRadius.circular(999.0));
    });

    testWidgets('triggers onTap callback when provided', (tester) async {
      var tapped = false;
      await tester.pumpWidget(
        wrap(HBadge(label: 'Sync Now', onTap: () => tapped = true)),
      );

      await tester.tap(find.byType(HBadge));
      expect(tapped, isTrue);
    });
  });
}
