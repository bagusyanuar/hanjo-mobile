import 'package:flutter_test/flutter_test.dart';
import 'package:hanjo_mobile/core/theme/app_theme.dart';
import 'package:hanjo_mobile/shared/widgets/h_skeleton.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Widget wrap(Widget child) {
    return MaterialApp(
      theme: AppTheme.light,
      home: Scaffold(body: Center(child: child)),
    );
  }

  group('HSkeleton', () {
    testWidgets(
      'renders rectangle, text, and circle variants with exact sizes',
      (tester) async {
        await tester.pumpWidget(
          wrap(
            const Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                HSkeleton(width: 120, height: 40),
                SizedBox(height: 8),
                HSkeleton.text(width: 80, height: 14),
                SizedBox(height: 8),
                HSkeleton.circle(size: 36),
              ],
            ),
          ),
        );

        final skeletons = find.byType(HSkeleton);
        expect(tester.getSize(skeletons.at(0)), const Size(120, 40));
        expect(tester.getSize(skeletons.at(1)), const Size(80, 14));
        expect(tester.getSize(skeletons.at(2)), const Size(36, 36));
      },
    );

    testWidgets('animates cleanly without exceptions', (tester) async {
      await tester.pumpWidget(wrap(const HSkeleton(width: 100, height: 20)));

      await tester.pump(const Duration(milliseconds: 500));
      await tester.pump(const Duration(milliseconds: 500));
      expect(tester.takeException(), isNull);
    });
  });
}
