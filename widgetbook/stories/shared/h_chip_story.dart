import 'package:hanjo_mobile/shared/widgets/h_chip.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';

import '../../helpers/story_preview.dart';

final WidgetbookComponent hChipStory = WidgetbookComponent(
  name: 'HChip',
  useCases: [
    WidgetbookUseCase(
      name: 'Categories & Modifiers (Interactive)',
      builder: (context) =>
          const StoryCenteredPadding(child: _InteractiveChipPreview()),
    ),
    WidgetbookUseCase(
      name: 'Variants, Tones & Tags',
      builder: (context) => StoryCenteredPadding(
        child: Wrap(
          spacing: 8,
          runSpacing: 10,
          children: [
            HChip(
              label: 'Solid Selected',
              selected: true,
              variant: HChipVariant.solid,
              onSelected: (_) {},
            ),
            HChip(
              label: 'Outlined Selected',
              selected: true,
              variant: HChipVariant.outlined,
              onSelected: (_) {},
            ),
            HChip(label: 'Oat Milk', selected: true, onDeleted: () {}),
            const HChip(
              label: 'Synced',
              tone: HChipTone.success,
              showDot: true,
              selected: true,
            ),
            const HChip(label: 'Unavailable', enabled: false),
          ],
        ),
      ),
    ),
  ],
);

class _InteractiveChipPreview extends StatefulWidget {
  const _InteractiveChipPreview();

  @override
  State<_InteractiveChipPreview> createState() =>
      _InteractiveChipPreviewState();
}

class _InteractiveChipPreviewState extends State<_InteractiveChipPreview> {
  String _selectedCategory = 'Coffee';
  String _selectedTemp = 'Iced';

  static const _categories = [
    ('All', 24, LucideIcons.layoutGrid),
    ('Coffee', 12, LucideIcons.coffee),
    ('Non-Coffee', 7, LucideIcons.cupSoda),
    ('Pastry', 5, LucideIcons.croissant),
  ];

  static const _temps = ['Hot', 'Iced'];

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Category Filter', style: textTheme.labelLarge),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final (name, count, icon) in _categories)
              HChip(
                label: name,
                count: count,
                leading: Icon(icon),
                selected: _selectedCategory == name,
                onSelected: (_) => setState(() => _selectedCategory = name),
              ),
          ],
        ),
        const SizedBox(height: 20),
        Text('Modifier (Temperature)', style: textTheme.labelLarge),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final temp in _temps)
              HChip(
                label: temp,
                variant: HChipVariant.outlined,
                showCheckmark: true,
                selected: _selectedTemp == temp,
                onSelected: (_) => setState(() => _selectedTemp = temp),
              ),
          ],
        ),
      ],
    );
  }
}
