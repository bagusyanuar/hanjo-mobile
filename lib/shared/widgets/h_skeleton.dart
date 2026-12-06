import 'package:material_ui/material_ui.dart';

/// Material 3 shimmer skeleton placeholder for loading states in Hanjo POS.
///
/// Adapts automatically to Light and Dark themes using surface container
/// tokens, with convenient [HSkeleton.text] and [HSkeleton.circle] constructors.
class HSkeleton extends StatefulWidget {
  const HSkeleton({
    this.width,
    this.height = 16.0,
    this.borderRadius = 8.0,
    super.key,
  }) : _isCircle = false;

  /// Creates a pill-shaped text line skeleton.
  const HSkeleton.text({
    this.width,
    this.height = 14.0,
    this.borderRadius = 999.0,
    super.key,
  }) : _isCircle = false;

  /// Creates a circular skeleton placeholder (e.g. avatar or icon badge).
  const HSkeleton.circle({required double size, super.key})
    : width = size,
      height = size,
      borderRadius = 999.0,
      _isCircle = true;

  final double? width;
  final double height;
  final double borderRadius;
  final bool _isCircle;

  @override
  State<HSkeleton> createState() => _HSkeletonState();
}

class _HSkeletonState extends State<HSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    final baseColor = colorScheme.surfaceContainerHighest.withValues(
      alpha: isDark ? 0.55 : 0.75,
    );
    final highlightColor = isDark
        ? colorScheme.surfaceContainerHigh
        : colorScheme.surfaceContainerLowest;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final slide = (_controller.value * 2.4) - 1.2;

        return Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            shape: widget._isCircle ? BoxShape.circle : BoxShape.rectangle,
            borderRadius: widget._isCircle
                ? null
                : BorderRadius.circular(widget.borderRadius),
            gradient: LinearGradient(
              begin: Alignment(slide - 0.8, 0),
              end: Alignment(slide + 0.8, 0),
              colors: [baseColor, highlightColor, baseColor],
              stops: const [0.1, 0.5, 0.9],
            ),
          ),
        );
      },
    );
  }
}
