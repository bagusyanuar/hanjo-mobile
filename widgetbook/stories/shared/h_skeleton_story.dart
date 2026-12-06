import 'package:hanjo_mobile/core/theme/bento_tokens.dart';
import 'package:hanjo_mobile/shared/widgets/bento_card.dart';
import 'package:hanjo_mobile/shared/widgets/h_skeleton.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';

import '../../helpers/story_preview.dart';

final WidgetbookComponent hSkeletonStory = WidgetbookComponent(
  name: 'HSkeleton',
  useCases: [
    WidgetbookUseCase(
      name: 'POS Loading Placeholders',
      builder: (context) => StoryCenteredPadding(
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Category Chips Skeleton',
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                const SizedBox(height: 10),
                const Wrap(
                  spacing: 8,
                  children: [
                    HSkeleton(width: 72, height: 34, borderRadius: 999),
                    HSkeleton(width: 96, height: 34, borderRadius: 999),
                    HSkeleton(width: 88, height: 34, borderRadius: 999),
                  ],
                ),
                const SizedBox(height: 20),
                Text(
                  '2-Column Menu Grid Skeleton',
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                const SizedBox(height: 10),
                const Row(
                  children: [
                    Expanded(child: _MenuCardSkeleton()),
                    SizedBox(width: BentoTokens.gridGap),
                    Expanded(child: _MenuCardSkeleton()),
                  ],
                ),
                const SizedBox(height: 20),
                Text(
                  'Order List Row Skeleton',
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                const SizedBox(height: 10),
                const BentoCard(
                  variant: BentoCardVariant.outlined,
                  child: Row(
                    children: [
                      HSkeleton.circle(size: 40),
                      SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            HSkeleton.text(width: 140, height: 14),
                            SizedBox(height: 8),
                            HSkeleton.text(width: 90, height: 12),
                          ],
                        ),
                      ),
                      HSkeleton.text(width: 64, height: 16),
                    ],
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

class _MenuCardSkeleton extends StatelessWidget {
  const _MenuCardSkeleton();

  @override
  Widget build(BuildContext context) {
    return const BentoCard(
      padding: EdgeInsets.all(BentoTokens.compactPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          HSkeleton(height: 96, borderRadius: 12),
          SizedBox(height: 10),
          HSkeleton.text(width: 110, height: 14),
          SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              HSkeleton.text(width: 60, height: 14),
              HSkeleton.circle(size: 30),
            ],
          ),
        ],
      ),
    );
  }
}
