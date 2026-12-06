import 'package:hanjo_mobile/core/theme/app_theme.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

/// Visual style variants for [HChip].
enum HChipVariant { tonal, outlined, solid }

/// Semantic color tones for [HChip] aligned with Hanjo POS accents.
enum HChipTone { primary, neutral, success, warning, error }

/// Size presets for [HChip].
enum HChipSize { small, medium, large }

/// Semi-headless interactive pill chip for POS categories, item modifiers,
/// and removable tags.
///
/// Uses layered Material 3 tonal surfaces, `180` ms animated state transitions,
/// and slot-based composition ([leading], [child]/[label], [count], [trailing],
/// and [onDeleted]).
class HChip extends StatelessWidget {
  const HChip({
    this.label,
    this.child,
    this.leading,
    this.trailing,
    this.count,
    this.selected = false,
    this.showCheckmark = false,
    this.showDot = false,
    this.enabled = true,
    this.variant = HChipVariant.tonal,
    this.tone = HChipTone.primary,
    this.size = HChipSize.medium,
    this.borderRadius = 999.0,
    this.onTap,
    this.onSelected,
    this.onDeleted,
    this.deleteTooltip = 'Hapus',
    this.backgroundColor,
    this.selectedBackgroundColor,
    this.foregroundColor,
    this.borderColor,
    this.padding,
    super.key,
  }) : assert(
         label != null || child != null,
         'Either label or child must be provided to HChip.',
       );

  final String? label;
  final Widget? child;
  final Widget? leading;
  final Widget? trailing;

  /// Optional compact counter displayed inside the chip (e.g. item count).
  final int? count;

  final bool selected;
  final bool showCheckmark;
  final bool showDot;
  final bool enabled;
  final HChipVariant variant;
  final HChipTone tone;
  final HChipSize size;
  final double borderRadius;
  final VoidCallback? onTap;
  final ValueChanged<bool>? onSelected;
  final VoidCallback? onDeleted;
  final String deleteTooltip;
  final Color? backgroundColor;
  final Color? selectedBackgroundColor;
  final Color? foregroundColor;
  final Color? borderColor;
  final EdgeInsetsGeometry? padding;

  bool get _isInteractive =>
      enabled && (onTap != null || onSelected != null || onDeleted != null);

  EdgeInsetsGeometry get _resolvedPadding =>
      padding ??
      switch (size) {
        HChipSize.small => const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 6,
        ),
        HChipSize.medium => const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 8,
        ),
        HChipSize.large => const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 10,
        ),
      };

  (Color accent, Color onSolid) _resolveToneColors(ColorScheme colorScheme) {
    return switch (tone) {
      HChipTone.primary => (colorScheme.primary, colorScheme.onPrimary),
      HChipTone.neutral => (
        colorScheme.onSurfaceVariant,
        colorScheme.inverseSurface,
      ),
      HChipTone.success => (AppColors.syncedEmerald, Colors.white),
      HChipTone.warning => (AppColors.pendingAmber, Colors.white),
      HChipTone.error => (AppColors.errorCoral, Colors.white),
    };
  }

  void _handleTap() {
    if (!enabled) return;
    onSelected?.call(!selected);
    onTap?.call();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isLight = theme.brightness == Brightness.light;
    final (accent, onSolid) = _resolveToneColors(colorScheme);

    final Color resolvedBg = selected
        ? (selectedBackgroundColor ??
              switch (variant) {
                HChipVariant.tonal =>
                  (tone == HChipTone.primary && isLight)
                      ? AppColors.brandPrimaryTint
                      : accent.withValues(alpha: 0.16),
                HChipVariant.outlined =>
                  (tone == HChipTone.primary && isLight)
                      ? AppColors.brandPrimaryTint.withValues(alpha: 0.7)
                      : accent.withValues(alpha: 0.10),
                HChipVariant.solid => accent,
              })
        : (backgroundColor ??
              switch (variant) {
                HChipVariant.tonal => colorScheme.surfaceContainerLow,
                HChipVariant.outlined => colorScheme.surface,
                HChipVariant.solid => colorScheme.surfaceContainerHighest,
              });

    final Color resolvedFg =
        foregroundColor ??
        (selected
            ? switch (variant) {
                HChipVariant.solid => onSolid,
                HChipVariant.tonal || HChipVariant.outlined =>
                  tone == HChipTone.neutral ? colorScheme.onSurface : accent,
              }
            : colorScheme.onSurfaceVariant);

    final Color resolvedBorder =
        borderColor ??
        (selected
            ? switch (variant) {
                HChipVariant.solid => Colors.transparent,
                HChipVariant.tonal ||
                HChipVariant.outlined => accent.withValues(
                  alpha: tone == HChipTone.neutral ? 0.55 : 0.75,
                ),
              }
            : switch (variant) {
                HChipVariant.tonal => colorScheme.outlineVariant.withValues(
                  alpha: 0.45,
                ),
                HChipVariant.outlined => colorScheme.outlineVariant.withValues(
                  alpha: 0.85,
                ),
                HChipVariant.solid => Colors.transparent,
              });

    final textStyle = switch (size) {
      HChipSize.small => theme.textTheme.labelSmall,
      HChipSize.medium => theme.textTheme.labelMedium,
      HChipSize.large => theme.textTheme.labelLarge,
    }?.copyWith(color: resolvedFg, fontWeight: FontWeight.w600);

    final iconSize = switch (size) {
      HChipSize.small => 13.0,
      HChipSize.medium => 15.0,
      HChipSize.large => 16.0,
    };

    final dotSize = switch (size) {
      HChipSize.small => 6.0,
      HChipSize.medium => 7.0,
      HChipSize.large => 8.0,
    };

    final dotColor = (selected && variant == HChipVariant.solid)
        ? onSolid
        : accent;

    final radius = BorderRadius.circular(borderRadius);
    final hasTapAction = enabled && (onTap != null || onSelected != null);

    return Opacity(
      opacity: enabled ? 1.0 : 0.48,
      child: Material(
        color: Colors.transparent,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOutCubic,
          decoration: BoxDecoration(
            color: resolvedBg,
            borderRadius: radius,
            border: Border.all(color: resolvedBorder, width: 1.0),
          ),
          child: InkWell(
            onTap: hasTapAction ? _handleTap : null,
            borderRadius: radius,
            splashColor: _isInteractive ? accent.withValues(alpha: 0.12) : null,
            child: Padding(
              padding: _resolvedPadding,
              child: DefaultTextStyle.merge(
                style: textStyle,
                child: IconTheme.merge(
                  data: IconThemeData(color: resolvedFg, size: iconSize),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (showCheckmark && selected) ...[
                        Icon(LucideIcons.check, size: iconSize),
                        const SizedBox(width: 6),
                      ] else if (showDot) ...[
                        Container(
                          width: dotSize,
                          height: dotSize,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: dotColor,
                          ),
                        ),
                        const SizedBox(width: 6),
                      ] else if (leading != null) ...[
                        leading!,
                        const SizedBox(width: 6),
                      ],
                      Flexible(
                        child:
                            child ??
                            Text(
                              label!,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                      ),
                      if (count != null) ...[
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 1,
                          ),
                          decoration: BoxDecoration(
                            color: selected && variant == HChipVariant.solid
                                ? onSolid.withValues(alpha: 0.2)
                                : resolvedFg.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            '$count',
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: resolvedFg,
                              fontWeight: FontWeight.w700,
                              fontSize: size == HChipSize.small ? 10 : 11,
                            ),
                          ),
                        ),
                      ],
                      if (trailing != null) ...[
                        const SizedBox(width: 6),
                        trailing!,
                      ],
                      if (onDeleted != null) ...[
                        const SizedBox(width: 4),
                        InkWell(
                          onTap: enabled ? onDeleted : null,
                          borderRadius: BorderRadius.circular(999),
                          child: Semantics(
                            button: true,
                            label: deleteTooltip,
                            child: Padding(
                              padding: const EdgeInsets.all(2),
                              child: Icon(
                                LucideIcons.x,
                                size: iconSize - 1,
                                color: resolvedFg.withValues(alpha: 0.8),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
