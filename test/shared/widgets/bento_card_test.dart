import 'package:flutter_test/flutter_test.dart';
import 'package:hanjo_mobile/core/theme/app_theme.dart';
import 'package:hanjo_mobile/shared/widgets/bento_card.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Widget wrap(Widget child) {
    return MaterialApp(
      theme: AppTheme.light,
      home: Scaffold(body: Center(child: child)),
    );
  }

  group('BentoCard', () {
    testWidgets('renders header, child, and footer slots', (tester) async {
      await tester.pumpWidget(
        wrap(
          const BentoCard(
            header: Text('Header'),
            footer: Text('Footer'),
            child: Text('Body'),
          ),
        ),
      );

      expect(find.text('Header'), findsOneWidget);
      expect(find.text('Body'), findsOneWidget);
      expect(find.text('Footer'), findsOneWidget);
    });

    testWidgets('triggers onTap and onLongPress when interactive', (
      tester,
    ) async {
      var tapped = false;
      var longPressed = false;

      await tester.pumpWidget(
        wrap(
          BentoCard(
            onTap: () => tapped = true,
            onLongPress: () => longPressed = true,
            child: const Text('Interactive Tile'),
          ),
        ),
      );

      await tester.tap(find.byType(BentoCard));
      expect(tapped, isTrue);

      await tester.longPress(find.byType(BentoCard));
      expect(longPressed, isTrue);
    });

    testWidgets('applies primary tint and border when selected', (
      tester,
    ) async {
      await tester.pumpWidget(
        wrap(const BentoCard(selected: true, child: Text('Selected Card'))),
      );

      final material = tester.widget<Material>(
        find.descendant(
          of: find.byType(BentoCard),
          matching: find.byType(Material),
        ),
      );
      expect(material.color, AppColors.brandPrimaryTint);

      final shape = material.shape as RoundedRectangleBorder?;
      expect(shape?.side.color, AppColors.brandPrimary);
      expect(shape?.side.width, 1.5);
    });

    testWidgets('renders without overflow on narrow Android viewport', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        wrap(
          const Padding(
            padding: EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: BentoCard(
                    child: Text(
                      'Order #2140 Long Title',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: BentoCard(
                    child: Text(
                      'Rp 120.000',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );

      expect(tester.takeException(), isNull);
    });
  });
}
