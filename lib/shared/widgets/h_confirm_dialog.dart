import 'package:hanjo_mobile/core/theme/app_theme.dart';
import 'package:hanjo_mobile/shared/widgets/h_button.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

/// Semantic tone for [HConfirmDialog].
enum HConfirmDialogTone { primary, warning, destructive }

/// Reusable Material 3 confirmation dialog for Hanjo POS actions such as
/// voiding orders, clearing the cart, or closing a cashier shift.
class HConfirmDialog extends StatelessWidget {
  const HConfirmDialog({
    required this.title,
    required this.message,
    this.body,
    this.confirmLabel = 'Confirm',
    this.cancelLabel = 'Cancel',
    this.tone = HConfirmDialogTone.primary,
    this.icon,
    this.onConfirm,
    this.onCancel,
    super.key,
  });

  final String title;
  final String message;

  /// Optional extra content rendered below [message] (e.g. order summary).
  final Widget? body;

  final String confirmLabel;
  final String cancelLabel;
  final HConfirmDialogTone tone;
  final IconData? icon;
  final VoidCallback? onConfirm;
  final VoidCallback? onCancel;

  /// Shows [HConfirmDialog] and resolves to `true` if confirmed or `false`
  /// if cancelled/dismissed.
  static Future<bool> show(
    BuildContext context, {
    required String title,
    required String message,
    Widget? body,
    String confirmLabel = 'Confirm',
    String cancelLabel = 'Cancel',
    HConfirmDialogTone tone = HConfirmDialogTone.primary,
    IconData? icon,
    bool barrierDismissible = true,
    bool useRootNavigator = true,
  }) async {
    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: barrierDismissible,
      useRootNavigator: useRootNavigator,
      builder: (dialogContext) => HConfirmDialog(
        title: title,
        message: message,
        body: body,
        confirmLabel: confirmLabel,
        cancelLabel: cancelLabel,
        tone: tone,
        icon: icon,
        onConfirm: () => Navigator.of(dialogContext).pop(true),
        onCancel: () => Navigator.of(dialogContext).pop(false),
      ),
    );
    return result ?? false;
  }

  (Color accent, IconData defaultIcon) _resolveTone(ColorScheme colorScheme) {
    return switch (tone) {
      HConfirmDialogTone.primary => (
        colorScheme.primary,
        LucideIcons.circleHelp,
      ),
      HConfirmDialogTone.warning => (
        AppColors.pendingAmber,
        LucideIcons.triangleAlert,
      ),
      HConfirmDialogTone.destructive => (
        AppColors.errorCoral,
        LucideIcons.trash2,
      ),
    };
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;
    final isDark = theme.brightness == Brightness.dark;
    final (accent, defaultIcon) = _resolveTone(colorScheme);

    return Dialog(
      backgroundColor: isDark
          ? colorScheme.surfaceContainerHigh
          : colorScheme.surface,
      surfaceTintColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(
          color: colorScheme.outlineVariant.withValues(alpha: 0.55),
        ),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 400),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.14),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon ?? defaultIcon, size: 22, color: accent),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                title,
                style: textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                message,
                style: textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              if (body != null) ...[const SizedBox(height: 16), body!],
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: HButton(
                      label: cancelLabel,
                      variant: HButtonVariant.outlined,
                      onPressed:
                          onCancel ?? () => Navigator.of(context).pop(false),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: HButton(
                      label: confirmLabel,
                      style: tone == HConfirmDialogTone.primary
                          ? null
                          : FilledButton.styleFrom(
                              backgroundColor: accent,
                              foregroundColor: Colors.white,
                            ),
                      onPressed:
                          onConfirm ?? () => Navigator.of(context).pop(true),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
