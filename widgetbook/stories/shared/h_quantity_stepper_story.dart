import 'package:hanjo_mobile/core/theme/bento_tokens.dart';
import 'package:hanjo_mobile/shared/widgets/bento_card.dart';
import 'package:hanjo_mobile/shared/widgets/h_button.dart';
import 'package:hanjo_mobile/shared/widgets/h_quantity_stepper.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';

import '../../helpers/story_preview.dart';

final WidgetbookComponent hQuantityStepperStory = WidgetbookComponent(
  name: 'HQuantityStepper',
  useCases: [
    WidgetbookUseCase(
      name: 'Sizes & Card List Behavior',
      builder: (context) => const StoryCenteredPadding(
        child: SingleChildScrollView(child: _InteractiveStepperPreview()),
      ),
    ),
  ],
);

class _InteractiveStepperPreview extends StatefulWidget {
  const _InteractiveStepperPreview();

  @override
  State<_InteractiveStepperPreview> createState() =>
      _InteractiveStepperPreviewState();
}

class _InteractiveStepperPreviewState
    extends State<_InteractiveStepperPreview> {
  int _latteQty = 1;
  int _matchaQty = 0;
  int _mediumQty = 1;
  int _largeQty = 2;
  int _cartQty = 1;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 400),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Small (36 dp) in 2-Col Card List (collapseWhenZero)',
            style: textTheme.labelLarge,
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: BentoCard(
                  padding: const EdgeInsets.all(BentoTokens.compactPadding),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Iced Latte',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            child: Text(
                              'Rp 28k',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: textTheme.labelLarge?.copyWith(
                                color: colorScheme.primary,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          HQuantityStepper(
                            value: _latteQty,
                            min: 0,
                            collapseWhenZero: true,
                            size: HQuantityStepperSize.small,
                            onChanged: (next) =>
                                setState(() => _latteQty = next),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: BentoTokens.gridGap),
              Expanded(
                child: BentoCard(
                  padding: const EdgeInsets.all(BentoTokens.compactPadding),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Matcha Oat',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            child: Text(
                              'Rp 32k',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: textTheme.labelLarge?.copyWith(
                                color: colorScheme.primary,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          HQuantityStepper(
                            value: _matchaQty,
                            min: 0,
                            collapseWhenZero: true,
                            size: HQuantityStepperSize.small,
                            onChanged: (next) =>
                                setState(() => _matchaQty = next),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            'Medium (48 dp) — Aligned with HButtonSize.medium',
            style: textTheme.labelLarge,
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              HQuantityStepper(
                value: _mediumQty,
                min: 1,
                max: 20,
                size: HQuantityStepperSize.medium,
                onChanged: (next) => setState(() => _mediumQty = next),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: HButton(
                  label: 'Add - Rp ${_mediumQty * 28}.000',
                  size: HButtonSize.medium,
                  onPressed: () {},
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            'Large (56 dp) — Aligned with HButtonSize.large',
            style: textTheme.labelLarge,
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              HQuantityStepper(
                value: _largeQty,
                min: 1,
                max: 20,
                size: HQuantityStepperSize.large,
                onChanged: (next) => setState(() => _largeQty = next),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: HButton(
                  label: 'Checkout',
                  size: HButtonSize.large,
                  onPressed: () {},
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            'Cart Line Item (Tonal + Trash Icon at 1)',
            style: textTheme.labelLarge,
          ),
          const SizedBox(height: 10),
          HQuantityStepper(
            value: _cartQty,
            min: 0,
            showTrashAtMin: true,
            size: HQuantityStepperSize.small,
            variant: HQuantityStepperVariant.tonal,
            onChanged: (next) => setState(() => _cartQty = next),
          ),
        ],
      ),
    );
  }
}
