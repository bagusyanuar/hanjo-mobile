import 'package:hanjo_mobile/core/theme/bento_tokens.dart';
import 'package:hanjo_mobile/shared/widgets/bento_card.dart';
import 'package:hanjo_mobile/shared/widgets/h_switch.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';

import '../../helpers/story_preview.dart';

final WidgetbookComponent hSwitchStory = WidgetbookComponent(
  name: 'HSwitch',
  useCases: [
    WidgetbookUseCase(
      name: 'POS Settings & Sizes',
      builder: (context) => const StoryCenteredPadding(
        child: SingleChildScrollView(child: _InteractiveSwitchPreview()),
      ),
    ),
  ],
);

class _InteractiveSwitchPreview extends StatefulWidget {
  const _InteractiveSwitchPreview();

  @override
  State<_InteractiveSwitchPreview> createState() =>
      _InteractiveSwitchPreviewState();
}

class _InteractiveSwitchPreviewState extends State<_InteractiveSwitchPreview> {
  bool _autoPrint = true;
  bool _autoSync = true;
  bool _smallVal = false;
  bool _mediumVal = true;
  bool _largeVal = true;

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
          Text('POS Settings (Bento Rows)', style: textTheme.labelLarge),
          const SizedBox(height: 10),
          BentoCard(
            variant: BentoCardVariant.outlined,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            borderRadius: 14,
            onTap: () => setState(() => _autoPrint = !_autoPrint),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Auto-Print Receipt',
                        style: textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        'Print thermal receipt after checkout',
                        style: textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                HSwitch(
                  value: _autoPrint,
                  onChanged: (next) => setState(() => _autoPrint = next),
                ),
              ],
            ),
          ),
          const SizedBox(height: BentoTokens.gridGap / 2),
          BentoCard(
            variant: BentoCardVariant.outlined,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            borderRadius: 14,
            onTap: () => setState(() => _autoSync = !_autoSync),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Auto-Sync ERP',
                        style: textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        'Push queued orders when Wi-Fi returns',
                        style: textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                HSwitch(
                  value: _autoSync,
                  onChanged: (next) => setState(() => _autoSync = next),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Text('Sizes & Disabled', style: textTheme.labelLarge),
          const SizedBox(height: 6),
          HSwitch(
            value: _smallVal,
            size: HSwitchSize.small,
            label: 'Small Switch',
            onChanged: (next) => setState(() => _smallVal = next),
          ),
          HSwitch(
            value: _mediumVal,
            size: HSwitchSize.medium,
            label: 'Medium Switch (Default)',
            onChanged: (next) => setState(() => _mediumVal = next),
          ),
          HSwitch(
            value: _largeVal,
            size: HSwitchSize.large,
            label: 'Large Switch',
            subtitle: 'Recommended for tablet POS settings',
            onChanged: (next) => setState(() => _largeVal = next),
          ),
          const HSwitch(
            value: true,
            label: 'Offline Mode Enforced (Disabled)',
            onChanged: null,
          ),
        ],
      ),
    );
  }
}
