import 'package:hanjo_mobile/core/theme/app_theme.dart';
import 'package:hanjo_mobile/core/theme/bento_tokens.dart';
import 'package:hanjo_mobile/shared/widgets/bento_card.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';

import '../../helpers/story_preview.dart';

final WidgetbookComponent bentoCardStory = WidgetbookComponent(
  name: 'BentoCard',
  useCases: [
    WidgetbookUseCase(
      name: 'POS Bento Mosaic',
      builder: (context) => StoryCenteredPadding(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: const SingleChildScrollView(child: _PosBentoMosaicPreview()),
        ),
      ),
    ),
    WidgetbookUseCase(
      name: 'Variants & Selected State',
      builder: (context) => StoryCenteredPadding(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 380),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                BentoCard(
                  variant: BentoCardVariant.tonal,
                  onTap: () {},
                  header: const Text(
                    'Tonal (Default)',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  child: const Text(
                    'Clean surfaceContainerLow tile with subtle outlineVariant border.',
                  ),
                ),
                const SizedBox(height: BentoTokens.gridGap),
                BentoCard(
                  variant: BentoCardVariant.outlined,
                  onTap: () {},
                  header: const Text(
                    'Outlined',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  child: const Text(
                    'Crisp surface card for receipt summaries and nested lists.',
                  ),
                ),
                const SizedBox(height: BentoTokens.gridGap),
                BentoCard(
                  variant: BentoCardVariant.elevated,
                  onTap: () {},
                  header: const Text(
                    'Elevated',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  child: const Text(
                    'Floating checkout bar or modal highlight with soft shadow.',
                  ),
                ),
                const SizedBox(height: BentoTokens.gridGap),
                BentoCard(
                  selected: true,
                  onTap: () {},
                  header: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Selected Payment / Item',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      Icon(
                        LucideIcons.circleCheck,
                        size: 18,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ],
                  ),
                  child: const Text(
                    'Warm primary tint + #FF7F00 border for active POS selection.',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  ],
);

class _PosBentoMosaicPreview extends StatelessWidget {
  const _PosBentoMosaicPreview();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // 2x1 Hero Revenue & Offline Sync Tile
        BentoCard(
          variant: BentoCardVariant.outlined,
          onTap: () {},
          header: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Shift #04 • Morning',
                style: textTheme.labelMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: AppColors.syncedEmerald,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'Offline Ready',
                    style: textTheme.labelSmall?.copyWith(
                      color: AppColors.syncedEmerald,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
          footer: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '38 Orders',
                style: textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              Text(
                '2 Pending Sync',
                style: textTheme.labelSmall?.copyWith(
                  color: AppColors.pendingAmber,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          child: Text(
            'Rp 2.480.000',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w700,
              color: colorScheme.primary,
            ),
          ),
        ),
        const SizedBox(height: BentoTokens.gridGap),
        // Asymmetric 1x1 + 1x1 Row
        Row(
          children: [
            Expanded(
              child: BentoCard(
                padding: const EdgeInsets.all(BentoTokens.compactPadding),
                onTap: () {},
                header: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Order #2140',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Icon(
                      LucideIcons.receipt,
                      size: 16,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ],
                ),
                footer: Text(
                  'Table 12 • 2 items',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.labelSmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                child: Text(
                  'Rp 68.000',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            const SizedBox(width: BentoTokens.gridGap),
            Expanded(
              child: BentoCard(
                padding: const EdgeInsets.all(BentoTokens.compactPadding),
                selected: true,
                onTap: () {},
                header: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'QRIS',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: colorScheme.primary,
                      ),
                    ),
                    Icon(
                      LucideIcons.qrCode,
                      size: 16,
                      color: colorScheme.primary,
                    ),
                  ],
                ),
                footer: Text(
                  'Instant confirm',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.labelSmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                child: Text(
                  'Selected',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: colorScheme.primary,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
