import 'package:hanjo_mobile/shared/widgets/h_password_field.dart';
import 'package:hanjo_mobile/shared/widgets/h_text_field.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';

import '../../helpers/story_preview.dart';

final WidgetbookComponent hPasswordFieldStory = WidgetbookComponent(
  name: 'HPasswordField',
  useCases: [
    WidgetbookUseCase(
      name: 'Outlet Password & Cashier PIN',
      builder: (context) => StoryCenteredPadding(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 380),
          child: const Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              HPasswordField(
                label: 'Password',
                isRequired: true,
                hint: 'Masukkan password outlet',
              ),
              SizedBox(height: 16),
              HPasswordField(
                label: 'Cashier PIN',
                hint: '6-digit PIN',
                variant: HTextFieldVariant.tonal,
                keyboardType: TextInputType.number,
                prefixIcon: Icon(LucideIcons.keyRound),
                helperText: 'Soft-rounded (10 dp) tonal PIN input',
              ),
              SizedBox(height: 16),
              HPasswordField(label: 'Disabled', hint: 'Locked', enabled: false),
            ],
          ),
        ),
      ),
    ),
  ],
);
