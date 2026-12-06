import 'package:hanjo_mobile/shared/widgets/h_button.dart';
import 'package:hanjo_mobile/shared/widgets/h_dialog.dart';
import 'package:hanjo_mobile/shared/widgets/h_text_field.dart';
import 'package:hanjo_mobile/shared/widgets/h_toast.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';

import '../../helpers/story_preview.dart';

final WidgetbookComponent hDialogStory = WidgetbookComponent(
  name: 'HDialog',
  useCases: [
    WidgetbookUseCase(
      name: 'POS Form Dialog',
      builder: (context) => StoryCenteredPadding(
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                HButton(
                  label: 'Open Shift Cash Dialog',
                  leading: const Icon(LucideIcons.wallet, size: 18),
                  onPressed: () async {
                    final openingCash = await HDialog.show<int>(
                      context,
                      useRootNavigator: false,
                      builder: (_) => const _OpenShiftFormDialog(),
                    );
                    if (context.mounted && openingCash != null) {
                      HToast.show(
                        context,
                        message:
                            'Shift opened with Rp ${HCurrencyInputFormatter.format(openingCash)}',
                      );
                    }
                  },
                ),
                const SizedBox(height: 24),
                HDialog(
                  title: 'Hold / Open Bill',
                  subtitle: 'Save this order locally before checkout',
                  leading: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primary
                          .withValues(alpha: 0.12),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      LucideIcons.bookmark,
                      size: 18,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  footer: Row(
                    children: [
                      Expanded(
                        child: HButton(
                          label: 'Cancel',
                          variant: HButtonVariant.outlined,
                          onPressed: () {},
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: HButton(label: 'Save Bill', onPressed: () {}),
                      ),
                    ],
                  ),
                  child: const Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      HTextField(
                        label: 'Table / Customer Name',
                        isRequired: true,
                        hint: 'e.g. Table 12 - Budi',
                      ),
                      SizedBox(height: 12),
                      HTextField(
                        label: 'Note',
                        hint: 'Optional barista note',
                        maxLines: 2,
                      ),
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

class _OpenShiftFormDialog extends StatefulWidget {
  const _OpenShiftFormDialog();

  @override
  State<_OpenShiftFormDialog> createState() => _OpenShiftFormDialogState();
}

class _OpenShiftFormDialogState extends State<_OpenShiftFormDialog> {
  final _formKey = GlobalKey<FormState>();
  final _cashController = TextEditingController(text: '250.000');

  @override
  void dispose() {
    _cashController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return HDialog(
      title: 'Open Cashier Shift',
      subtitle: 'Enter initial cash drawer amount',
      footer: Row(
        children: [
          Expanded(
            child: HButton(
              label: 'Cancel',
              variant: HButtonVariant.outlined,
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: HButton(
              label: 'Start Shift',
              onPressed: () {
                if (_formKey.currentState?.validate() ?? false) {
                  final amount =
                      HCurrencyInputFormatter.parse(_cashController.text) ?? 0;
                  Navigator.of(context).pop(amount);
                }
              },
            ),
          ),
        ],
      ),
      child: Form(
        key: _formKey,
        child: HTextField.currency(
          controller: _cashController,
          label: 'Opening Cash',
          isRequired: true,
          validator: (v) {
            final parsed = HCurrencyInputFormatter.parse(v ?? '');
            if (parsed == null) return 'Opening cash is required';
            return null;
          },
        ),
      ),
    );
  }
}
