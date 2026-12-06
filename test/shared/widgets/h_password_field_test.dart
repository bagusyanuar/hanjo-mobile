import 'package:flutter_test/flutter_test.dart';
import 'package:hanjo_mobile/core/theme/app_theme.dart';
import 'package:hanjo_mobile/shared/widgets/h_password_field.dart';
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

  group('HPasswordField', () {
    testWidgets('obscures text by default and toggles visibility on tap', (
      tester,
    ) async {
      await tester.pumpWidget(
        wrap(const HPasswordField(label: 'Password', hint: 'Enter password')),
      );

      expect(find.text('Password'), findsOneWidget);
      expect(find.byIcon(LucideIcons.eye), findsOneWidget);

      EditableText editable = tester.widget(find.byType(EditableText));
      expect(editable.obscureText, isTrue);

      await tester.tap(find.byIcon(LucideIcons.eye));
      await tester.pumpAndSettle();

      expect(find.byIcon(LucideIcons.eyeOff), findsOneWidget);
      editable = tester.widget(find.byType(EditableText));
      expect(editable.obscureText, isFalse);
    });

    testWidgets('does not toggle visibility when disabled', (tester) async {
      await tester.pumpWidget(
        wrap(const HPasswordField(label: 'Password', enabled: false)),
      );

      await tester.tap(find.byIcon(LucideIcons.eye));
      await tester.pumpAndSettle();

      expect(find.byIcon(LucideIcons.eye), findsOneWidget);
    });
  });
}
