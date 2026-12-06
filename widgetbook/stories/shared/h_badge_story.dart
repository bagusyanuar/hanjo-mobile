import 'package:hanjo_mobile/shared/widgets/h_badge.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';

import '../../helpers/story_preview.dart';

final WidgetbookComponent hBadgeStory = WidgetbookComponent(
  name: 'HBadge',
  useCases: [
    WidgetbookUseCase(
      name: 'POS Status Badges',
      builder: (context) => const StoryCenteredPadding(
        child: Wrap(
          spacing: 8,
          runSpacing: 10,
          children: [
            HBadge(label: 'Completed', tone: HBadgeTone.success, showDot: true),
            HBadge(label: 'Processing', tone: HBadgeTone.info, showDot: true),
            HBadge(
              label: 'Pending Sync',
              tone: HBadgeTone.warning,
              leading: Icon(LucideIcons.cloudOff),
            ),
            HBadge(label: 'Out of Stock', tone: HBadgeTone.error),
            HBadge(
              label: 'Best Seller',
              tone: HBadgeTone.primary,
              leading: Icon(LucideIcons.flame),
            ),
            HBadge(label: 'Dine-In', tone: HBadgeTone.neutral),
          ],
        ),
      ),
    ),
    WidgetbookUseCase(
      name: 'Variants & Sizes',
      builder: (context) => const StoryCenteredPadding(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                HBadge(label: 'Tonal', variant: HBadgeVariant.tonal),
                HBadge(label: 'Solid', variant: HBadgeVariant.solid),
                HBadge(label: 'Outlined', variant: HBadgeVariant.outlined),
              ],
            ),
            SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                HBadge(
                  label: 'Small',
                  size: HBadgeSize.small,
                  tone: HBadgeTone.success,
                ),
                HBadge(
                  label: 'Medium',
                  size: HBadgeSize.medium,
                  tone: HBadgeTone.success,
                ),
                HBadge(
                  label: 'Large',
                  size: HBadgeSize.large,
                  tone: HBadgeTone.success,
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  ],
);
