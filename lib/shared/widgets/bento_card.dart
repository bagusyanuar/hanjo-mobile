import 'package:hanjo_mobile/core/theme/app_theme.dart';
import 'package:hanjo_mobile/core/theme/bento_tokens.dart';
import 'package:material_ui/material_ui.dart';

/// Visual surface variants for [BentoCard].
enum BentoCardVariant { tonal, elevated, outlined }

/// Semi-headless Bento Grid card primitive with Material 3 surface defaults,
/// clipped Android tap ripples, optional [selected] POS highlight, and slot overrides.
class BentoCard extends StatelessWidget {
  const BentoCard({
    super.key,
    required this.child,
    this.header,
    this.footer,
    this.onTap,
    this.onLongPress,
    this.variant = BentoCardVariant.tonal,
    this.selected = false,
    this.backgroundColor,
    this.padding,
    this.borderRadius,
    this.borderSide,
    this.shadows,
    this.headerSpacing = 8.0,
    this.footerSpacing = 8.0,
  });

  final Widget child;
  final Widget? header;
  final Widget? footer;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final BentoCardVariant variant;
  final bool selected;
  final Color? backgroundColor;
  final EdgeInsetsGeometry? padding;
  final double? borderRadius;
  final BorderSide? borderSide;
  final List<BoxShadow>? shadows;
  final double headerSpacing;
  final double footerSpacing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final radius = BorderRadius.circular(
      borderRadius ?? BentoTokens.cardRadius,
    );

    final resolvedBackground =
        backgroundColor ??
        (selected
            ? (isDark
                  ? colorScheme.primaryContainer.withValues(alpha: 0.45)
                  : AppColors.brandPrimaryTint)
            : switch (variant) {
                BentoCardVariant.tonal => colorScheme.surfaceContainerLow,
                BentoCardVariant.elevated ||
                BentoCardVariant.outlined => colorScheme.surface,
              });

    final resolvedBorder =
        borderSide ??
        (selected
            ? BorderSide(color: colorScheme.primary, width: 1.5)
            : switch (variant) {
                BentoCardVariant.tonal => BorderSide(
                  color: colorScheme.outlineVariant.withValues(alpha: 0.45),
                ),
                BentoCardVariant.elevated => BorderSide(
                  color: colorScheme.outlineVariant.withValues(alpha: 0.28),
                ),
                BentoCardVariant.outlined => BorderSide(
                  color: colorScheme.outlineVariant,
                ),
              });

    final resolvedShadows =
        shadows ??
        switch (variant) {
          BentoCardVariant.elevated => [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.24 : 0.06),
              blurRadius: 20,
              offset: const Offset(0, 6),
            ),
          ],
          BentoCardVariant.tonal || BentoCardVariant.outlined => const [],
        };

    final content = Padding(
      padding: padding ?? const EdgeInsets.all(BentoTokens.cardPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (header != null) ...[header!, SizedBox(height: headerSpacing)],
          child,
          if (footer != null) ...[SizedBox(height: footerSpacing), footer!],
        ],
      ),
    );

    final isInteractive = onTap != null || onLongPress != null;

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: resolvedShadows,
      ),
      child: Material(
        color: resolvedBackground,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: resolvedBorder,
        ),
        clipBehavior: Clip.antiAlias,
        child: isInteractive
            ? InkWell(
                onTap: onTap,
                onLongPress: onLongPress,
                borderRadius: radius,
                child: content,
              )
            : content,
      ),
    );
  }
}
