import 'package:hanjo_mobile/shared/widgets/h_button.dart';
import 'package:hanjo_mobile/shared/widgets/h_confirm_dialog.dart';
import 'package:hanjo_mobile/shared/widgets/h_toast.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';

import '../../helpers/story_preview.dart';

final WidgetbookComponent hConfirmDialogStory = WidgetbookComponent(
  name: 'HConfirmDialog',
  useCases: [
    WidgetbookUseCase(
      name: 'Interactive POS Confirmations',
      builder: (context) => StoryCenteredPadding(
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                HButton(
                  label: 'Close Cashier Shift (Primary)',
                  onPressed: () async {
                    final confirmed = await HConfirmDialog.show(
                      context,
                      useRootNavigator: false,
                      title: 'Close Shift #04?',
                      message: 'Pastikan seluruh uang tunai di laci sudah dihitung sebelum menutup shift.',
                      confirmLabel: 'Close Shift',
                    );
                    if (context.mounted && confirmed) {
                      HToast.show(context, message: 'Shift #04 closed.');
                    }
                  },
                ),
                const SizedBox(height: 10),
                HButton(
                  label: 'Clear Active Cart (Warning)',
                  variant: HButtonVariant.tonal,
                  onPressed: () async {
                    final confirmed = await HConfirmDialog.show(
                      context,
                      useRootNavigator: false,
                      title: 'Clear Cart?',
                      message: '3 item di keranjang saat ini akan dihapus dan tidak dapat dikembalikan.',
                      confirmLabel: 'Clear Cart',
                      tone: HConfirmDialogTone.warning,
                    );
                    if (context.mounted && confirmed) {
                      HToast.show(
                        context,
                        message: 'Cart cleared.',
                        tone: HToastTone.warning,
                      );
                    }
                  },
                ),
                const SizedBox(height: 10),
                HButton(
                  label: 'Void Order #2140 (Destructive)',
                  variant: HButtonVariant.outlined,
                  onPressed: () async {
                    final confirmed = await HConfirmDialog.show(
                      context,
                      useRootNavigator: false,
                      title: 'Void Order #2140?',
                      message: 'Transaksi yang sudah dibatalkan akan dicatat sebagai void di laporan shift.',
                      confirmLabel: 'Void Order',
                      tone: HConfirmDialogTone.destructive,
                    );
                    if (context.mounted && confirmed) {
                      HToast.show(
                        context,
                        message: 'Order #2140 voided.',
                        tone: HToastTone.error,
                      );
                    }
                  },
                ),
                const SizedBox(height: 24),
                const HConfirmDialog(
                  title: 'Void Order #2140?',
                  message:
                      'Inline preview of HConfirmDialog with destructive tone.',
                  confirmLabel: 'Void Order',
                  tone: HConfirmDialogTone.destructive,
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  ],
);
