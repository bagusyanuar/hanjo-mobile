import 'package:hanjo_mobile/shared/widgets/h_button.dart';
import 'package:hanjo_mobile/shared/widgets/h_toast.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';

import '../../helpers/story_preview.dart';

final WidgetbookComponent hToastStory = WidgetbookComponent(
  name: 'HToast',
  useCases: [
    WidgetbookUseCase(
      name: 'Interactive Overlay & Tones',
      builder: (context) => StoryCenteredPadding(
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                HButton(
                  label: 'Show Top Success Toast',
                  onPressed: () => HToast.show(
                    context,
                    title: 'Order #2140 Confirmed',
                    message: 'Added Iced Oat Latte to active order.',
                    tone: HToastTone.success,
                    actionLabel: 'Undo',
                    onAction: () {},
                  ),
                ),
                const SizedBox(height: 10),
                HButton(
                  label: 'Show Offline Warning Toast',
                  variant: HButtonVariant.tonal,
                  onPressed: () => HToast.show(
                    context,
                    title: 'Saved Offline',
                    message: 'Order queued locally. Will sync when online.',
                    tone: HToastTone.warning,
                  ),
                ),
                const SizedBox(height: 10),
                HButton(
                  label: 'Show Bottom Error Toast',
                  variant: HButtonVariant.outlined,
                  onPressed: () => HToast.show(
                    context,
                    title: 'Printer Disconnected',
                    message: 'Check Bluetooth thermal printer power.',
                    tone: HToastTone.error,
                    position: HToastPosition.bottom,
                    actionLabel: 'Retry',
                    onAction: () {},
                  ),
                ),
                const SizedBox(height: 24),
                HToastCard(
                  title: 'Synced to hanjo-erp',
                  message: '4 pending offline orders uploaded.',
                  tone: HToastTone.success,
                  onDismiss: () {},
                ),
                const SizedBox(height: 10),
                const HToastCard(
                  message: '2x Iced Americano added to cart',
                  tone: HToastTone.primary,
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  ],
);
