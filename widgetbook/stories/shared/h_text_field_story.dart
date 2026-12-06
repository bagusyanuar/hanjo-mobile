import 'package:hanjo_mobile/shared/widgets/h_button.dart';
import 'package:hanjo_mobile/shared/widgets/h_text_field.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';

import '../../helpers/story_preview.dart';

final WidgetbookComponent hTextFieldStory = WidgetbookComponent(
  name: 'HTextField',
  useCases: [
    WidgetbookUseCase(
      name: 'POS Search & Form Inputs',
      builder: (context) => const StoryCenteredPadding(
        child: SingleChildScrollView(child: _TextFieldPreview()),
      ),
    ),
  ],
);

class _TextFieldPreview extends StatefulWidget {
  const _TextFieldPreview();

  @override
  State<_TextFieldPreview> createState() => _TextFieldPreviewState();
}

class _TextFieldPreviewState extends State<_TextFieldPreview> {
  final _searchController = TextEditingController();
  final _cashController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _searchController.dispose();
    _cashController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 400),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('POS Search Bar (Pill 999 dp)', style: textTheme.labelLarge),
            const SizedBox(height: 8),
            HTextField.search(
              controller: _searchController,
              hint: 'Search menu or order...',
              onChanged: (_) => setState(() {}),
              suffixIcon: _searchController.text.isNotEmpty
                  ? HFieldIconAction(
                      icon: const Icon(LucideIcons.x),
                      tooltip: 'Clear search',
                      onTap: () {
                        _searchController.clear();
                        setState(() {});
                      },
                    )
                  : const Icon(LucideIcons.slidersHorizontal),
            ),
            const SizedBox(height: 20),
            HTextField(
              label: 'Customer Name',
              isRequired: true,
              hint: 'e.g. Budi (Table 12)',
              prefixIcon: const Icon(LucideIcons.user),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Name is required' : null,
            ),
            const SizedBox(height: 16),
            HTextField.currency(
              controller: _cashController,
              label: 'Cash Received',
              variant: HTextFieldVariant.tonal,
              onChanged: (_) => setState(() {}),
              helperText:
                  'Parsed: ${HCurrencyInputFormatter.parse(_cashController.text) ?? 0}',
            ),
            const SizedBox(height: 16),
            const HTextField(
              label: 'Barista Note',
              hint: 'Less ice, extra hot foam...',
              maxLines: 3,
              minLines: 2,
            ),
            const SizedBox(height: 16),
            HButton(
              label: 'Validate Form',
              onPressed: () => _formKey.currentState?.validate(),
            ),
          ],
        ),
      ),
    );
  }
}
