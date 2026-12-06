import 'package:hanjo_mobile/core/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';

import '../../helpers/story_preview.dart';
import 'bento_card_story.dart';
import 'h_badge_story.dart';
import 'h_button_story.dart';
import 'h_checkbox_story.dart';
import 'h_chip_story.dart';
import 'h_confirm_dialog_story.dart';
import 'h_dialog_story.dart';
import 'h_password_field_story.dart';
import 'h_quantity_stepper_story.dart';
import 'h_radio_story.dart';
import 'h_skeleton_story.dart';
import 'h_switch_story.dart';
import 'h_toast_story.dart';
import 'h_text_field_story.dart';

final WidgetbookFolder sharedWidgetsFolder = WidgetbookFolder(
  name: 'Shared Widgets',
  children: [
    bentoCardStory,
    hBadgeStory,
    hButtonStory,
    hCheckboxStory,
    hChipStory,
    hConfirmDialogStory,
    hDialogStory,
    hPasswordFieldStory,
    hQuantityStepperStory,
    hRadioStory,
    hSkeletonStory,
    hSwitchStory,
    hToastStory,
    hTextFieldStory,
    WidgetbookComponent(
      name: 'Theme Tokens',
      useCases: [
        WidgetbookUseCase(
          name: 'POS Brand Palette',
          builder: (context) =>
              const StoryCenteredPadding(child: _BrandPalettePreview()),
        ),
      ],
    ),
  ],
);

class _BrandPalettePreview extends StatelessWidget {
  const _BrandPalettePreview();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        _SwatchTile(
          label: 'Primary',
          color: colorScheme.primary,
          textColor: colorScheme.onPrimary,
        ),
        const _SwatchTile(
          label: 'Tint',
          color: AppColors.brandPrimaryTint,
          textColor: Color(0xFF1F2937),
        ),
        const _SwatchTile(
          label: 'Synced',
          color: AppColors.syncedEmerald,
          textColor: Colors.white,
        ),
        const _SwatchTile(
          label: 'Pending',
          color: AppColors.pendingAmber,
          textColor: Colors.white,
        ),
        const _SwatchTile(
          label: 'Error',
          color: AppColors.errorCoral,
          textColor: Colors.white,
        ),
        SizedBox(
          width: double.infinity,
          child: Text(
            'Hanjo POS — Plus Jakarta Sans & IBM Plex Sans',
            style: textTheme.titleMedium,
          ),
        ),
      ],
    );
  }
}

class _SwatchTile extends StatelessWidget {
  const _SwatchTile({
    required this.label,
    required this.color,
    required this.textColor,
  });

  final String label;
  final Color color;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 92,
      height: 64,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelMedium
            ?.copyWith(color: textColor, fontWeight: FontWeight.w600),
      ),
    );
  }
}
