import 'package:hanjo_mobile/core/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Visual style variants for [HBadge].
enum HBadgeVariant { tonal, solid, outlined }

/// Semantic color tones for [HBadge].
enum HBadgeTone { primary, neutral, success, warning, error, info }

/// Size presets for [HBadge].
enum HBadgeSize { small, medium, large }

/// Semi-headless pill status/tag badge for Hanjo POS.
///
/// Supports [HBadgeVariant], [HBadgeTone], [HBadgeSize], an optional status dot
/// ([showDot]), slot-based [leading]/[trailing]/[child] composition, and
/// custom color/radius overrides.
class HBadge extends StatelessWidget {
  const HBadge({
    this.label,
    this.child,
    this.leading,
    this.trailing,
    this.variant = HBadgeVariant.tonal,
    this.tone = HBadgeTone.primary,
    this.size = HBadgeSize.medium,
    this.showDot = false,
    this.borderRadius = 999.0,
    this.backgroundColor,
    this.foregroundColor,
    this.borderColor,
    this.padding,
    this.onTap,
    super.key,
  }) : assert(
         label != null || child != null,
         'Either label or child must be provided to HBadge.',
       );

  final String? label;
  final Widget? child;
  final Widget? leading;
  final Widget? trailing;
  final HBadgeVariant variant;
  final HBadgeTone tone;
  final HBadgeSize size;
  final bool showDot;
  final double borderRadius;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final Color? borderColor;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;

  EdgeInsetsGeometry get _resolvedPadding =>
      padding ??
      switch (size) {
        HBadgeSize.small => const EdgeInsets.symmetric(
          horizontal: 8,
          vertical: 2,
        ),
        HBadgeSize.medium => const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 4,
        ),
        HBadgeSize.large => const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 6,
        ),
      };

  (Color accent, Color onSolid) _resolveToneColors(ColorScheme colorScheme) {
    return switch (tone) {
      HBadgeTone.primary => (colorScheme.primary, colorScheme.onPrimary),
      HBadgeTone.neutral => (
        colorScheme.onSurfaceVariant,
        colorScheme.inverseSurface,
      ),
      HBadgeTone.success => (AppColors.syncedEmerald, Colors.white),
      HBadgeTone.warning => (AppColors.pendingAmber, Colors.white),
      HBadgeTone.error => (AppColors.errorCoral, Colors.white),
      HBadgeTone.info => (const Color(0xFF3B82F6), Colors.white),
    };
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final (accent, onSolid) = _resolveToneColors(colorScheme);

    final resolvedBg =
        backgroundColor ??
        switch (variant) {
          HBadgeVariant.tonal => accent.withValues(alpha: 0.12),
          HBadgeVariant.solid => accent,
          HBadgeVariant.outlined => colorScheme.surface,
        };

    final resolvedFg =
        foregroundColor ??
        switch (variant) {
          HBadgeVariant.tonal || HBadgeVariant.outlined => accent,
          HBadgeVariant.solid => onSolid,
        };

    final resolvedBorder =
        borderColor ??
        switch (variant) {
          HBadgeVariant.outlined => accent.withValues(alpha: 0.45),
          HBadgeVariant.tonal || HBadgeVariant.solid => Colors.transparent,
        };

    final textStyle = switch (size) {
      HBadgeSize.small => textTheme.labelSmall,
      HBadgeSize.medium => textTheme.labelMedium,
      HBadgeSize.large => textTheme.labelLarge,
    }?.copyWith(color: resolvedFg, fontWeight: FontWeight.w600);

    final dotSize = switch (size) {
      HBadgeSize.small => 5.0,
      HBadgeSize.medium => 6.0,
      HBadgeSize.large => 7.0,
    };

    final radius = BorderRadius.circular(borderRadius);

    final content = Padding(
      padding: _resolvedPadding,
      child: DefaultTextStyle.merge(
        style: textStyle,
        child: IconTheme.merge(
          data: IconThemeData(color: resolvedFg, size: 14),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (showDot) ...[
                Container(
                  width: dotSize,
                  height: dotSize,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: resolvedFg,
                  ),
                ),
                const SizedBox(width: 6),
              ],
              if (leading != null) ...[leading!, const SizedBox(width: 4)],
              child ??
                  Text(label!, maxLines: 1, overflow: TextOverflow.ellipsis),
              if (trailing != null) ...[const SizedBox(width: 4), trailing!],
            ],
          ),
        ),
      ),
    );

    return Material(
      color: resolvedBg,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: BorderSide(color: resolvedBorder, width: 1.0),
      ),
      child: onTap != null
          ? InkWell(borderRadius: radius, onTap: onTap, child: content)
          : content,
    );
  }
}
