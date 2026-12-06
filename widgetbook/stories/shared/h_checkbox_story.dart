import 'package:hanjo_mobile/core/theme/bento_tokens.dart';
import 'package:hanjo_mobile/shared/widgets/bento_card.dart';
import 'package:hanjo_mobile/shared/widgets/h_checkbox.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';

import '../../helpers/story_preview.dart';

final WidgetbookComponent hCheckboxStory = WidgetbookComponent(
  name: 'HCheckbox',
  useCases: [
    WidgetbookUseCase(
      name: 'Interactive POS Add-ons & Tristate',
      builder: (context) => const StoryCenteredPadding(
        child: SingleChildScrollView(child: _InteractiveCheckboxPreview()),
      ),
    ),
  ],
);

class _InteractiveCheckboxPreview extends StatefulWidget {
  const _InteractiveCheckboxPreview();

  @override
  State<_InteractiveCheckboxPreview> createState() =>
      _InteractiveCheckboxPreviewState();
}

class _InteractiveCheckboxPreviewState
    extends State<_InteractiveCheckboxPreview> {
  final Set<String> _selectedExtras = {'shot'};
  bool? _selectAllModifiers;

  static const _extras = [
    ('shot', 'Extra Espresso Shot', '+Rp 6.000'),
    ('syrup', 'Vanilla Syrup', '+Rp 5.000'),
    ('cream', 'Whipped Cream', '+Rp 4.000'),
  ];

  void _toggleExtra(String id) {
    setState(() {
      if (_selectedExtras.contains(id)) {
        _selectedExtras.remove(id);
      } else {
        _selectedExtras.add(id);
      }
    });
  }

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
          Text('Extras / Add-ons (Bento Rows)', style: textTheme.labelLarge),
          const SizedBox(height: 10),
          for (final (id, title, priceDelta) in _extras) ...[
            BentoCard(
              variant: BentoCardVariant.outlined,
              selected: _selectedExtras.contains(id),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              borderRadius: 14,
              onTap: () => _toggleExtra(id),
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
                  HCheckbox(
                    value: _selectedExtras.contains(id),
                    onChanged: (_) => _toggleExtra(id),
                  ),
                ],
              ),
            ),
            const SizedBox(height: BentoTokens.gridGap / 2),
          ],
          const SizedBox(height: 20),
          Text('Inline & Tristate', style: textTheme.labelLarge),
          const SizedBox(height: 6),
          HCheckbox(
            value: _selectAllModifiers,
            tristate: true,
            label: 'Select All Printers',
            subtitle: 'Tap to cycle: indeterminate → checked → unchecked',
            onChanged: (next) => setState(() => _selectAllModifiers = next),
          ),
          const HCheckbox(
            value: true,
            label: 'Locked Mandatory Option',
            onChanged: null,
          ),
        ],
      ),
    );
  }
}
