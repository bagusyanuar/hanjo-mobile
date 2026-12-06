import 'package:hanjo_mobile/core/theme/app_theme.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

/// Visual style variants for [HQuantityStepper].
enum HQuantityStepperVariant { outlined, tonal }

/// Size presets for [HQuantityStepper], aligned with `HButtonSize` heights.
enum HQuantityStepperSize { small, medium, large }

/// Pill-shaped quantity stepper (`-  1  +`) for POS menu card lists, item
/// modifier sheets, and cart line items.
///
/// Supports `small` (`36` dp), `medium` (`48` dp), and `large` (`56` dp)
/// presets, optional [collapseWhenZero] for compact menu cards, [showTrashAtMin]
/// for cart removal, and [min]/[max] bounds.
class HQuantityStepper extends StatelessWidget {
  const HQuantityStepper({
    required this.value,
    required this.onChanged,
    this.min = 0,
    this.max,
    this.enabled = true,
    this.showTrashAtMin = false,
    this.collapseWhenZero = false,
    this.size = HQuantityStepperSize.medium,
    this.variant = HQuantityStepperVariant.outlined,
    super.key,
  }) : assert(max == null || max >= min, 'max must be >= min');

  final int value;
  final ValueChanged<int> onChanged;
  final int min;
  final int? max;
  final bool enabled;

  /// Shows a trash icon instead of minus when decrementing will reach `0`
  /// (i.e. `min == 0 && value == 1`).
  final bool showTrashAtMin;

  /// Collapses into a single circular `+` button when `value == 0 && min == 0`,
  /// ideal for dense 2-column POS menu card lists.
  final bool collapseWhenZero;

  final HQuantityStepperSize size;
  final HQuantityStepperVariant variant;

  bool get _canDecrement => enabled && value > min;
  bool get _canIncrement => enabled && (max == null || value < max!);
  bool get _isTrashState => showTrashAtMin && min == 0 && value == 1;
  bool get _isCollapsed => collapseWhenZero && min == 0 && value == 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isLight = theme.brightness == Brightness.light;

    // 2px inner padding + 1px border on each side = 6px total vertical chrome.
    final buttonExtent = switch (size) {
      HQuantityStepperSize.small => 30.0,
      HQuantityStepperSize.medium => 42.0,
      HQuantityStepperSize.large => 50.0,
    };

    final iconSize = switch (size) {
      HQuantityStepperSize.small => 14.0,
      HQuantityStepperSize.medium => 18.0,
      HQuantityStepperSize.large => 20.0,
    };

    final countWidth = switch (size) {
      HQuantityStepperSize.small => 26.0,
      HQuantityStepperSize.medium => 34.0,
      HQuantityStepperSize.large => 40.0,
    };

    final containerBg = switch (variant) {
      HQuantityStepperVariant.outlined => colorScheme.surface,
      HQuantityStepperVariant.tonal => colorScheme.surfaceContainerLow,
    };

    final containerBorder = switch (variant) {
      HQuantityStepperVariant.outlined => colorScheme.outlineVariant,
      HQuantityStepperVariant.tonal => colorScheme.outlineVariant.withValues(
        alpha: 0.45,
      ),
    };

    final textStyle = switch (size) {
      HQuantityStepperSize.small => theme.textTheme.labelLarge,
      HQuantityStepperSize.medium => theme.textTheme.titleMedium,
      HQuantityStepperSize.large => theme.textTheme.titleLarge,
    }?.copyWith(fontWeight: FontWeight.w700, color: colorScheme.onSurface);

    final incrementButton = _StepperIconButton(
      icon: LucideIcons.plus,
      tooltip: 'Tambah jumlah',
      extent: buttonExtent,
      iconSize: iconSize,
      enabled: _canIncrement,
      backgroundColor: isLight
          ? AppColors.brandPrimaryTint
          : colorScheme.primaryContainer,
      foregroundColor: colorScheme.primary,
      onTap: _canIncrement ? () => onChanged(value + 1) : null,
    );

    return Opacity(
      opacity: enabled ? 1.0 : 0.48,
      child: AnimatedSize(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOutCubic,
        child: Container(
          padding: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            color: containerBg,
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: containerBorder),
          ),
          child: _isCollapsed
              ? incrementButton
              : Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _StepperIconButton(
                      icon: _isTrashState
                          ? LucideIcons.trash2
                          : LucideIcons.minus,
                      tooltip: _isTrashState ? 'Hapus item' : 'Kurangi jumlah',
                      extent: buttonExtent,
                      iconSize: iconSize,
                      enabled: _canDecrement,
                      backgroundColor: colorScheme.surfaceContainerLow,
                      foregroundColor: _isTrashState
                          ? AppColors.errorCoral
                          : colorScheme.onSurface,
                      onTap: _canDecrement ? () => onChanged(value - 1) : null,
                    ),
                    SizedBox(
                      width: countWidth,
                      child: Text(
                        '$value',
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        style: textStyle,
                      ),
                    ),
                    incrementButton,
                  ],
                ),
        ),
      ),
    );
  }
}

class _StepperIconButton extends StatelessWidget {
  const _StepperIconButton({
    required this.icon,
    required this.tooltip,
    required this.extent,
    required this.iconSize,
    required this.enabled,
    required this.backgroundColor,
    required this.foregroundColor,
    required this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final double extent;
  final double iconSize;
  final bool enabled;
  final Color backgroundColor;
  final Color foregroundColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final effectiveFg = enabled
        ? foregroundColor
        : Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.35);

    return Semantics(
      button: true,
      enabled: enabled,
      label: tooltip,
      child: Material(
        color: enabled ? backgroundColor : Colors.transparent,
        shape: const CircleBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          customBorder: const CircleBorder(),
          child: SizedBox(
            width: extent,
            height: extent,
            child: Icon(icon, size: iconSize, color: effectiveFg),
          ),
        ),
      ),
    );
  }
}
