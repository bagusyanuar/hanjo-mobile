import 'package:flutter/services.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

/// Visual surface variants for [HTextField].
enum HTextFieldVariant { outlined, tonal }

/// Size presets for [HTextField] and `HPasswordField`.
enum HTextFieldSize { small, medium, large }

/// Semi-headless text form field for Hanjo POS.
///
/// Renders an optional external top label above a clean input box
/// (`8/10/12` dp soft-rounded radius for `small/medium/large`, `1` px resting
/// border) with [HTextFieldVariant.outlined] (`surface`) or
/// [HTextFieldVariant.tonal] (`surfaceContainerLow`) styling, smoothly animating
/// its border and prefix icon to the brand primary color (`#FF7F00`) when focused.
///
/// Use [HTextField.search] for a pill-shaped (`999` dp) POS search bar, or
/// [HTextField.currency] for thousand-separated nominal input.
class HTextField extends StatefulWidget {
  const HTextField({
    this.label,
    this.labelWidget,
    this.labelStyle,
    this.labelSpacing = 6.0,
    this.hint,
    this.helperText,
    this.isRequired = false,
    this.prefixIcon,
    this.suffixIcon,
    this.controller,
    this.focusNode,
    this.initialValue,
    this.keyboardType,
    this.textInputAction,
    this.textCapitalization = TextCapitalization.none,
    this.inputFormatters,
    this.autofillHints,
    this.validator,
    this.autovalidateMode,
    this.onChanged,
    this.onFieldSubmitted,
    this.onTap,
    this.obscureText = false,
    this.readOnly = false,
    this.enabled,
    this.maxLines = 1,
    this.minLines,
    this.maxLength,
    this.size = HTextFieldSize.medium,
    this.variant = HTextFieldVariant.outlined,
    this.style,
    this.fillColor,
    this.borderColor,
    this.focusedBorderColor,
    this.borderWidth = 1.0,
    this.borderRadius,
    this.focusAnimationDuration = const Duration(milliseconds: 220),
    this.contentPadding,
    this.decoration,
    super.key,
  });

  /// Creates a pill-shaped (`999` dp) POS search bar with a leading search icon.
  const HTextField.search({
    this.hint = 'Search menu or order...',
    this.prefixIcon = const Icon(LucideIcons.search),
    this.suffixIcon,
    this.controller,
    this.focusNode,
    this.initialValue,
    this.onChanged,
    this.onFieldSubmitted,
    this.onTap,
    this.readOnly = false,
    this.enabled,
    this.size = HTextFieldSize.medium,
    this.variant = HTextFieldVariant.tonal,
    this.style,
    this.fillColor,
    this.borderColor,
    this.focusedBorderColor,
    this.borderWidth = 1.0,
    this.borderRadius = 999.0,
    this.focusAnimationDuration = const Duration(milliseconds: 220),
    this.contentPadding,
    super.key,
  }) : label = null,
       labelWidget = null,
       labelStyle = null,
       labelSpacing = 0.0,
       helperText = null,
       isRequired = false,
       keyboardType = TextInputType.text,
       textInputAction = TextInputAction.search,
       textCapitalization = TextCapitalization.none,
       inputFormatters = null,
       autofillHints = null,
       validator = null,
       autovalidateMode = null,
       obscureText = false,
       maxLines = 1,
       minLines = null,
       maxLength = null,
       decoration = null;

  /// Creates a numeric nominal input with automatic thousand-separator masking
  /// (e.g. `50000` → `50.000`).
  const HTextField.currency({
    this.label,
    this.labelWidget,
    this.labelStyle,
    this.labelSpacing = 6.0,
    this.hint = '0',
    this.helperText,
    this.isRequired = false,
    this.prefixIcon = const Text(
      'Rp',
      style: TextStyle(fontWeight: FontWeight.w700),
    ),
    this.suffixIcon,
    this.controller,
    this.focusNode,
    this.initialValue,
    this.textInputAction,
    this.inputFormatters = const [HCurrencyInputFormatter()],
    this.validator,
    this.autovalidateMode,
    this.onChanged,
    this.onFieldSubmitted,
    this.onTap,
    this.readOnly = false,
    this.enabled,
    this.size = HTextFieldSize.medium,
    this.variant = HTextFieldVariant.outlined,
    this.style,
    this.fillColor,
    this.borderColor,
    this.focusedBorderColor,
    this.borderWidth = 1.0,
    this.borderRadius,
    this.focusAnimationDuration = const Duration(milliseconds: 220),
    this.contentPadding,
    super.key,
  }) : keyboardType = TextInputType.number,
       textCapitalization = TextCapitalization.none,
       autofillHints = null,
       obscureText = false,
       maxLines = 1,
       minLines = null,
       maxLength = null,
       decoration = null;

  final String? label;
  final Widget? labelWidget;
  final TextStyle? labelStyle;
  final double labelSpacing;
  final String? hint;
  final String? helperText;
  final bool isRequired;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? initialValue;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final TextCapitalization textCapitalization;
  final List<TextInputFormatter>? inputFormatters;
  final Iterable<String>? autofillHints;
  final FormFieldValidator<String>? validator;
  final AutovalidateMode? autovalidateMode;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onFieldSubmitted;
  final VoidCallback? onTap;
  final bool obscureText;
  final bool readOnly;
  final bool? enabled;
  final int? maxLines;
  final int? minLines;
  final int? maxLength;
  final HTextFieldSize size;
  final HTextFieldVariant variant;
  final TextStyle? style;
  final Color? fillColor;
  final Color? borderColor;
  final Color? focusedBorderColor;
  final double borderWidth;
  final double? borderRadius;
  final Duration focusAnimationDuration;
  final EdgeInsetsGeometry? contentPadding;

  /// Optional full [InputDecoration] override when custom decoration is needed.
  final InputDecoration? decoration;

  @override
  State<HTextField> createState() => _HTextFieldState();
}

class _HTextFieldState extends State<HTextField> {
  bool _isFocused = false;

  double get _resolvedBorderRadius =>
      widget.borderRadius ??
      switch (widget.size) {
        HTextFieldSize.small => 8.0,
        HTextFieldSize.medium => 10.0,
        HTextFieldSize.large => 12.0,
      };

  double get _iconSize => switch (widget.size) {
    HTextFieldSize.small => 16.0,
    HTextFieldSize.medium => 18.0,
    HTextFieldSize.large => 20.0,
  };

  double get _horizontalPadding => switch (widget.size) {
    HTextFieldSize.small => 12.0,
    HTextFieldSize.medium => 14.0,
    HTextFieldSize.large => 16.0,
  };

  double get _iconTextGap => switch (widget.size) {
    HTextFieldSize.small => 6.0,
    HTextFieldSize.medium => 8.0,
    HTextFieldSize.large => 10.0,
  };

  EdgeInsetsGeometry get _resolvedPadding =>
      widget.contentPadding ??
      switch (widget.size) {
        HTextFieldSize.small => const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 10,
        ),
        HTextFieldSize.medium => const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 12,
        ),
        HTextFieldSize.large => const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
      };

  Color _resolveFillColor(ColorScheme colorScheme) {
    if (widget.fillColor != null) return widget.fillColor!;
    return switch (widget.variant) {
      HTextFieldVariant.outlined => colorScheme.surface,
      HTextFieldVariant.tonal => colorScheme.surfaceContainerLow,
    };
  }

  Color _resolveRestingBorderColor(ColorScheme colorScheme) {
    if (widget.borderColor != null) return widget.borderColor!;
    return switch (widget.variant) {
      HTextFieldVariant.outlined => colorScheme.outlineVariant,
      HTextFieldVariant.tonal => colorScheme.outlineVariant.withValues(
        alpha: 0.45,
      ),
    };
  }

  TextStyle? _resolveTextStyle(BuildContext context) {
    if (widget.style != null) return widget.style;
    final textTheme = Theme.of(context).textTheme;
    return switch (widget.size) {
      HTextFieldSize.small => textTheme.bodyMedium,
      HTextFieldSize.medium => textTheme.bodyLarge,
      HTextFieldSize.large => textTheme.bodyLarge?.copyWith(fontSize: 17),
    };
  }

  InputDecoration _buildDecoration(
    BuildContext context,
    Color animatedBorderColor,
  ) {
    if (widget.decoration != null) return widget.decoration!;

    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final resolvedTextStyle = _resolveTextStyle(context);
    final radius = BorderRadius.circular(_resolvedBorderRadius);
    final isEnabled = widget.enabled ?? true;
    final activeSide = BorderSide(
      color: animatedBorderColor,
      width: widget.borderWidth,
    );
    final iconColor = !isEnabled
        ? colorScheme.onSurfaceVariant.withValues(alpha: 0.45)
        : (_isFocused
              ? (widget.focusedBorderColor ?? colorScheme.primary)
              : colorScheme.onSurfaceVariant);

    return InputDecoration(
      hintText: widget.hint,
      hintStyle: resolvedTextStyle?.copyWith(
        color: colorScheme.onSurfaceVariant.withValues(alpha: 0.7),
      ),
      helperText: widget.helperText,
      helperStyle: textTheme.bodySmall?.copyWith(
        color: colorScheme.onSurfaceVariant,
      ),
      isDense: true,
      filled: true,
      fillColor: _resolveFillColor(colorScheme),
      prefixIcon: widget.prefixIcon != null
          ? IconTheme.merge(
              data: IconThemeData(size: _iconSize),
              child: Padding(
                padding: EdgeInsetsDirectional.only(
                  start: _horizontalPadding,
                  end: _iconTextGap,
                ),
                child: widget.prefixIcon,
              ),
            )
          : null,
      suffixIcon: widget.suffixIcon != null
          ? IconTheme.merge(
              data: IconThemeData(size: _iconSize),
              child: Padding(
                padding: EdgeInsetsDirectional.only(
                  start: 8,
                  end: _horizontalPadding,
                ),
                child: widget.suffixIcon,
              ),
            )
          : null,
      prefixIconColor: iconColor,
      suffixIconColor: colorScheme.onSurfaceVariant,
      prefixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
      suffixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
      border: OutlineInputBorder(borderRadius: radius, borderSide: activeSide),
      enabledBorder: OutlineInputBorder(
        borderRadius: radius,
        borderSide: activeSide,
      ),
      disabledBorder: OutlineInputBorder(
        borderRadius: radius,
        borderSide: BorderSide(
          color: _resolveRestingBorderColor(colorScheme)
              .withValues(alpha: 0.45),
          width: widget.borderWidth,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: radius,
        borderSide: activeSide,
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: radius,
        borderSide: BorderSide(
          color: colorScheme.error,
          width: widget.borderWidth,
        ),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: radius,
        borderSide: BorderSide(
          color: colorScheme.error,
          width: widget.borderWidth,
        ),
      ),
      contentPadding: _resolvedPadding,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final resolvedLabelStyle =
        widget.labelStyle ??
        textTheme.labelLarge?.copyWith(
          fontWeight: FontWeight.w600,
          color: colorScheme.onSurface,
        );

    final resolvedLabel =
        widget.labelWidget ??
        (widget.label != null
            ? (widget.isRequired
                  ? Text.rich(
                      TextSpan(
                        text: widget.label!,
                        style: resolvedLabelStyle,
                        children: [
                          TextSpan(
                            text: ' *',
                            style: resolvedLabelStyle?.copyWith(
                              color: colorScheme.error,
                            ),
                          ),
                        ],
                      ),
                    )
                  : Text(widget.label!, style: resolvedLabelStyle))
            : null);

    final resolvedTextStyle = _resolveTextStyle(context);

    final targetBorderColor = _isFocused
        ? (widget.focusedBorderColor ?? colorScheme.primary)
        : _resolveRestingBorderColor(colorScheme);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (resolvedLabel != null) ...[
          resolvedLabel,
          SizedBox(height: widget.labelSpacing),
        ],
        Focus(
          onFocusChange: (focused) {
            if (_isFocused != focused) {
              setState(() => _isFocused = focused);
            }
          },
          child: TweenAnimationBuilder<Color?>(
            tween: ColorTween(end: targetBorderColor),
            duration: widget.focusAnimationDuration,
            curve: Curves.easeOutCubic,
            builder: (context, animatedColor, _) {
              return TextFormField(
                controller: widget.controller,
                focusNode: widget.focusNode,
                initialValue: widget.initialValue,
                keyboardType: widget.keyboardType,
                textInputAction: widget.textInputAction,
                textCapitalization: widget.textCapitalization,
                inputFormatters: widget.inputFormatters,
                autofillHints: widget.autofillHints,
                validator: widget.validator,
                autovalidateMode: widget.autovalidateMode,
                onChanged: widget.onChanged,
                onFieldSubmitted: widget.onFieldSubmitted,
                onTap: widget.onTap,
                obscureText: widget.obscureText,
                readOnly: widget.readOnly,
                enabled: widget.enabled,
                maxLines: widget.obscureText ? 1 : widget.maxLines,
                minLines: widget.minLines,
                maxLength: widget.maxLength,
                style: resolvedTextStyle,
                decoration: _buildDecoration(
                  context,
                  animatedColor ?? targetBorderColor,
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

/// Hoverable icon action for [HTextField] suffixes without a circular
/// `IconButton` overlay; shifts icon color smoothly on hover.
class HFieldIconAction extends StatefulWidget {
  const HFieldIconAction({
    required this.icon,
    required this.onTap,
    this.tooltip,
    this.enabled = true,
    this.color,
    this.hoverColor,
    super.key,
  });

  final Widget icon;
  final VoidCallback? onTap;
  final String? tooltip;
  final bool enabled;
  final Color? color;
  final Color? hoverColor;

  @override
  State<HFieldIconAction> createState() => _HFieldIconActionState();
}

class _HFieldIconActionState extends State<HFieldIconAction> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final resolvedColor = !widget.enabled
        ? colorScheme.onSurfaceVariant.withValues(alpha: 0.45)
        : (_isHovered
              ? (widget.hoverColor ?? colorScheme.primary)
              : (widget.color ?? colorScheme.onSurfaceVariant));

    final interactive = Semantics(
      button: true,
      enabled: widget.enabled,
      label: widget.tooltip,
      child: MouseRegion(
        cursor: widget.enabled
            ? SystemMouseCursors.click
            : SystemMouseCursors.basic,
        onEnter: widget.enabled
            ? (_) => setState(() => _isHovered = true)
            : null,
        onExit: widget.enabled
            ? (_) => setState(() => _isHovered = false)
            : null,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.enabled ? widget.onTap : null,
          child: IconTheme.merge(
            data: IconThemeData(color: resolvedColor),
            child: widget.icon,
          ),
        ),
      ),
    );

    if (widget.tooltip == null) return interactive;
    return Tooltip(message: widget.tooltip, child: interactive);
  }
}

/// Formats numeric input with a thousand separator (default `.`, e.g. `50.000`)
/// while preserving cursor position during typing and deletion.
class HCurrencyInputFormatter extends TextInputFormatter {
  const HCurrencyInputFormatter({this.separator = '.'});

  final String separator;

  /// Formats an integer [value] using [separator] (e.g. `50000` → `'50.000'`).
  static String format(int value, {String separator = '.'}) {
    final isNegative = value < 0;
    final digits = value.abs().toString();
    final formatted = _insertSeparators(digits, separator);
    return isNegative ? '-$formatted' : formatted;
  }

  /// Parses a masked string (e.g. `'50.000'`) back to an [int], or `null` if empty.
  static int? parse(String text) {
    final digits = text.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.isEmpty) return null;
    return int.tryParse(digits);
  }

  static String _insertSeparators(String digits, String separator) {
    if (digits.length <= 3) return digits;
    final buffer = StringBuffer();
    final mod = digits.length % 3;
    for (var i = 0; i < digits.length; i++) {
      if (i > 0 && (i - mod) % 3 == 0) {
        buffer.write(separator);
      }
      buffer.write(digits[i]);
    }
    return buffer.toString();
  }

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final rawText = newValue.text;
    final selectionEnd = newValue.selection.end.clamp(0, rawText.length);

    var digitsBeforeCursor = 0;
    for (var i = 0; i < selectionEnd; i++) {
      final code = rawText.codeUnitAt(i);
      if (code >= 48 && code <= 57) {
        digitsBeforeCursor++;
      }
    }

    var digits = rawText.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.isEmpty) {
      return TextEditingValue.empty;
    }

    // Collapse leading zeros (e.g. '0050' -> '50') while keeping single '0'.
    final trimmed = digits.replaceFirst(RegExp(r'^0+'), '');
    final removedLeadingZeros = digits.length - trimmed.length;
    digits = trimmed.isEmpty ? '0' : trimmed;
    if (removedLeadingZeros > 0) {
      digitsBeforeCursor = (digitsBeforeCursor - removedLeadingZeros).clamp(
        0,
        digits.length,
      );
      if (trimmed.isEmpty) digitsBeforeCursor = 1;
    }

    final formatted = _insertSeparators(digits, separator);

    var targetOffset = 0;
    var seenDigits = 0;
    while (targetOffset < formatted.length && seenDigits < digitsBeforeCursor) {
      final code = formatted.codeUnitAt(targetOffset);
      if (code >= 48 && code <= 57) {
        seenDigits++;
      }
      targetOffset++;
    }

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: targetOffset),
    );
  }
}
