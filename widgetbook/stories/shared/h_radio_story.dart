import 'package:hanjo_mobile/core/theme/bento_tokens.dart';
import 'package:hanjo_mobile/shared/widgets/bento_card.dart';
import 'package:hanjo_mobile/shared/widgets/h_radio.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';

import '../../helpers/story_preview.dart';

final WidgetbookComponent hRadioStory = WidgetbookComponent(
  name: 'HRadio',
  useCases: [
    WidgetbookUseCase(
      name: 'Interactive POS Modifiers & Options',
      builder: (context) => const StoryCenteredPadding(
        child: SingleChildScrollView(child: _InteractiveRadioPreview()),
      ),
    ),
  ],
);

class _InteractiveRadioPreview extends StatefulWidget {
  const _InteractiveRadioPreview();

  @override
  State<_InteractiveRadioPreview> createState() =>
      _InteractiveRadioPreviewState();
}

class _InteractiveRadioPreviewState extends State<_InteractiveRadioPreview> {
  String _milkOption = 'regular';
  String _sugarLevel = 'normal';

  static const _milkChoices = [
    ('regular', 'Regular Fresh Milk', 'Included'),
    ('oat', 'Oatside Oat Milk', '+Rp 8.000'),
    ('almond', 'Almond Milk', '+Rp 8.000'),
  ];

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 380),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Milk Selection (Bento Rows)', style: textTheme.labelLarge),
          const SizedBox(height: 10),
          for (final (value, title, priceDelta) in _milkChoices) ...[
            BentoCard(
              variant: BentoCardVariant.outlined,
              selected: _milkOption == value,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              borderRadius: 14,
              onTap: () => setState(() => _milkOption = value),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          priceDelta,
                          style: textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  HRadio<String>(
                    value: value,
                    groupValue: _milkOption,
                    onChanged: (next) {
                      if (next != null) setState(() => _milkOption = next);
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: BentoTokens.gridGap / 2),
          ],
          const SizedBox(height: 20),
          Text('Sugar Level (Inline List)', style: textTheme.labelLarge),
          const SizedBox(height: 6),
          HRadio<String>(
            value: 'normal',
            groupValue: _sugarLevel,
            label: 'Normal Sugar (100%)',
            onChanged: (next) {
              if (next != null) setState(() => _sugarLevel = next);
            },
          ),
          HRadio<String>(
            value: 'less',
            groupValue: _sugarLevel,
            label: 'Less Sugar (50%)',
            subtitle: 'Recommended for espresso blends',
            onChanged: (next) {
              if (next != null) setState(() => _sugarLevel = next);
            },
          ),
          const HRadio<String>(
            value: 'none',
            groupValue: 'normal',
            label: 'Zero Sugar (Unavailable)',
            onChanged: null,
          ),
        ],
      ),
    );
  }
}
