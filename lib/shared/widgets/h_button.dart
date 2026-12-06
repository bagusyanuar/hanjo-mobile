import 'package:hanjo_mobile/core/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Visual hierarchy variants for [HButton].
enum HButtonVariant { primary, tonal, outlined, text }

/// Size presets for [HButton].
enum HButtonSize { small, medium, large }

/// Reusable pill-shaped button for the Hanjo POS design system.
///
/// Defaults to a full pill (`999` dp radius), supports [HButtonVariant]
/// hierarchy, [HButtonSize] presets, built-in [isLoading] and [disabled]
/// states, slot-based [child]/[leading] composition, an icon-only
/// [HButton.icon] constructor, and [ButtonStyle] overrides.
class HButton extends StatelessWidget {
  const HButton({
    required this.onPressed,
    this.label,
    this.child,
    this.leading,
    this.variant = HButtonVariant.primary,
    this.size = HButtonSize.medium,
    this.isLoading = false,
    this.disabled = false,
    this.isFullWidth = true,
    this.borderRadius,
    this.tooltip,
    this.style,
    super.key,
  }) : icon = null,
       _isIconOnly = false,
       assert(
         label != null || child != null,
         'Either label or child must be provided to HButton.',
       );

  /// Creates a circular icon-only button sharing [HButton] variants and sizes.
  const HButton.icon({
    required Widget this.icon,
    required this.onPressed,
    this.variant = HButtonVariant.primary,
    this.size = HButtonSize.medium,
    this.isLoading = false,
    this.disabled = false,
    this.borderRadius,
    this.tooltip,
    this.style,
    super.key,
  }) : label = null,
       child = null,
       leading = null,
       isFullWidth = false,
       _isIconOnly = true;

  final VoidCallback? onPressed;
  final String? label;
  final Widget? child;
  final Widget? leading;
  final Widget? icon;
  final HButtonVariant variant;
  final HButtonSize size;
  final bool isLoading;
  final bool disabled;
  final bool isFullWidth;
  final double? borderRadius;
  final String? tooltip;
  final bool _isIconOnly;

  /// Optional [ButtonStyle] merged on top of the variant's default style.
  final ButtonStyle? style;

  static const double _pillRadius = 999.0;

  double get _resolvedBorderRadius => borderRadius ?? _pillRadius;

  double get _height => switch (size) {
    HButtonSize.small => 40.0,
    HButtonSize.medium => 48.0,
    HButtonSize.large => 56.0,
  };

  EdgeInsetsGeometry get _padding => _isIconOnly
      ? EdgeInsets.zero
      : switch (size) {
          HButtonSize.small => const EdgeInsets.symmetric(horizontal: 16),
          HButtonSize.medium => const EdgeInsets.symmetric(horizontal: 22),
          HButtonSize.large => const EdgeInsets.symmetric(horizontal: 28),
        };

  ButtonStyle _buildBaseStyle(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isLight = colorScheme.brightness == Brightness.light;
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(_resolvedBorderRadius),
    );
    final minimumSize = _isIconOnly
        ? Size(_height, _height)
        : (isFullWidth ? Size.fromHeight(_height) : Size(48, _height));
    final fixedSize = _isIconOnly ? Size(_height, _height) : null;

    return switch (variant) {
      HButtonVariant.primary => FilledButton.styleFrom(
        minimumSize: minimumSize,
        fixedSize: fixedSize,
        padding: _padding,
        shape: shape,
        disabledBackgroundColor: colorScheme.primary.withValues(alpha: 0.32),
        disabledForegroundColor: colorScheme.onPrimary.withValues(alpha: 0.85),
      ),
      HButtonVariant.tonal => FilledButton.styleFrom(
        minimumSize: minimumSize,
        fixedSize: fixedSize,
        padding: _padding,
        shape: shape,
        backgroundColor: isLight
            ? AppColors.brandPrimaryTint
            : colorScheme.primaryContainer,
        foregroundColor: isLight
            ? AppColors.brandPrimary
            : colorScheme.onPrimaryContainer,
      ),
      HButtonVariant.outlined => OutlinedButton.styleFrom(
        minimumSize: minimumSize,
        fixedSize: fixedSize,
        padding: _padding,
        shape: shape,
        side: BorderSide(color: colorScheme.outlineVariant),
      ),
      HButtonVariant.text => TextButton.styleFrom(
        minimumSize: minimumSize,
        fixedSize: fixedSize,
        padding: _padding,
        shape: shape,
      ),
    };
  }

  Widget _buildContent(BuildContext context) {
    if (isLoading) {
      final colorScheme = Theme.of(context).colorScheme;
      final indicatorColor = switch (variant) {
        HButtonVariant.primary => colorScheme.onPrimary,
        HButtonVariant.tonal => colorScheme.primary,
        HButtonVariant.outlined || HButtonVariant.text => colorScheme.primary,
      };

      return SizedBox(
        width: 18,
        height: 18,
        child: CircularProgressIndicator(strokeWidth: 2, color: indicatorColor),
      );
    }

    if (_isIconOnly) return icon!;

    final content =
        child ?? Text(label!, maxLines: 1, overflow: TextOverflow.ellipsis);
    if (leading == null) return content;

    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        leading!,
        const SizedBox(width: 8),
        Flexible(child: content),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final effectiveOnPressed = (isLoading || disabled) ? null : onPressed;
    final baseStyle = _buildBaseStyle(context);
    final mergedStyle = style?.merge(baseStyle) ?? baseStyle;
    final content = _buildContent(context);

    final button = switch (variant) {
      HButtonVariant.primary => FilledButton(
        onPressed: effectiveOnPressed,
        style: mergedStyle,
        child: content,
      ),
      HButtonVariant.tonal => FilledButton.tonal(
        onPressed: effectiveOnPressed,
        style: mergedStyle,
        child: content,
      ),
      HButtonVariant.outlined => OutlinedButton(
        onPressed: effectiveOnPressed,
        style: mergedStyle,
        child: content,
      ),
      HButtonVariant.text => TextButton(
        onPressed: effectiveOnPressed,
        style: mergedStyle,
        child: content,
      ),
    };

    if (tooltip != null && tooltip!.isNotEmpty) {
      return Tooltip(message: tooltip!, child: button);
    }
    return button;
  }
}
