import 'package:hanjo_mobile/shared/widgets/h_button.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';

import '../../helpers/story_preview.dart';

final WidgetbookComponent hButtonStory = WidgetbookComponent(
  name: 'HButton',
  useCases: [
    WidgetbookUseCase(
      name: 'Variants & States',
      builder: (context) => StoryCenteredPadding(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 360),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                HButton(label: 'Confirm Order', onPressed: () {}),
                const SizedBox(height: 12),
                HButton(
                  label: 'Add to Order - Rp 38.000',
                  leading: const Icon(LucideIcons.shoppingBag, size: 18),
                  onPressed: () {},
                ),
                const SizedBox(height: 12),
                HButton(
                  label: 'Hold / Open Bill',
                  variant: HButtonVariant.tonal,
                  onPressed: () {},
                ),
                const SizedBox(height: 12),
                HButton(
                  label: 'Print Receipt',
                  variant: HButtonVariant.outlined,
                  leading: const Icon(LucideIcons.printer, size: 18),
                  onPressed: () {},
                ),
                const SizedBox(height: 12),
                HButton(
                  label: 'Cancel Order',
                  variant: HButtonVariant.text,
                  onPressed: () {},
                ),
                const SizedBox(height: 12),
                HButton(
                  label: 'Processing...',
                  isLoading: true,
                  onPressed: () {},
                ),
                const SizedBox(height: 12),
                const HButton(
                  label: 'Out of Stock',
                  disabled: true,
                  onPressed: null,
                ),
              ],
            ),
          ),
        ),
      ),
    ),
    WidgetbookUseCase(
      name: 'Sizes & Icon Buttons',
      builder: (context) => StoryCenteredPadding(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            HButton(
              label: 'Small Pill',
              size: HButtonSize.small,
              isFullWidth: false,
              onPressed: () {},
            ),
            const SizedBox(height: 12),
            HButton(
              label: 'Medium Pill',
              size: HButtonSize.medium,
              isFullWidth: false,
              onPressed: () {},
            ),
            const SizedBox(height: 12),
            HButton(
              label: 'Large Pill',
              size: HButtonSize.large,
              isFullWidth: false,
              onPressed: () {},
            ),
            const SizedBox(height: 20),
            Wrap(
              spacing: 12,
              children: [
                HButton.icon(
                  icon: const Icon(LucideIcons.plus, size: 18),
                  tooltip: 'Add Item',
                  onPressed: () {},
                ),
                HButton.icon(
                  icon: const Icon(LucideIcons.minus, size: 18),
                  variant: HButtonVariant.tonal,
                  tooltip: 'Remove Item',
                  onPressed: () {},
                ),
                HButton.icon(
                  icon: const Icon(LucideIcons.slidersHorizontal, size: 18),
                  variant: HButtonVariant.outlined,
                  tooltip: 'Filter',
                  onPressed: () {},
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  ],
);
