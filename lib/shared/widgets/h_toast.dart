import 'dart:async';

import 'package:hanjo_mobile/core/theme/app_theme.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

/// Semantic color tones for [HToast] and [HToastCard].
enum HToastTone { success, warning, error, info, primary }

/// Screen placement for [HToast.show].
enum HToastPosition { top, bottom }

/// Visual card for a non-blocking toast notification in Hanjo POS.
class HToastCard extends StatelessWidget {
  const HToastCard({
    required this.message,
    this.title,
    this.tone = HToastTone.success,
    this.icon,
    this.actionLabel,
    this.onAction,
    this.onDismiss,
    super.key,
  });

  final String message;
  final String? title;
  final HToastTone tone;
  final IconData? icon;
  final String? actionLabel;
  final VoidCallback? onAction;
  final VoidCallback? onDismiss;

  (Color accent, IconData defaultIcon) _resolveTone(ColorScheme colorScheme) {
    return switch (tone) {
      HToastTone.success => (AppColors.syncedEmerald, LucideIcons.circleCheck),
      HToastTone.warning => (AppColors.pendingAmber, LucideIcons.cloudOff),
      HToastTone.error => (AppColors.errorCoral, LucideIcons.circleAlert),
      HToastTone.info => (const Color(0xFF3B82F6), LucideIcons.info),
      HToastTone.primary => (colorScheme.primary, LucideIcons.sparkles),
    };
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;
    final isDark = theme.brightness == Brightness.dark;
    final (accent, defaultIcon) = _resolveTone(colorScheme);

    return Material(
      color: Colors.transparent,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 460),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: isDark
              ? colorScheme.surfaceContainerHigh
              : colorScheme.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: accent.withValues(alpha: 0.35), width: 1.0),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.32 : 0.08),
              blurRadius: 18,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: accent.withValues(alpha: 0.14),
                shape: BoxShape.circle,
              ),
              child: Icon(icon ?? defaultIcon, size: 17, color: accent),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (title != null) ...[
                    Text(
                      title!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 2),
                  ],
                  Text(
                    message,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.bodyMedium?.copyWith(
                      color: title != null
                          ? colorScheme.onSurfaceVariant
                          : colorScheme.onSurface,
                      fontWeight: title != null
                          ? FontWeight.w400
                          : FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(width: 8),
              TextButton(
                onPressed: onAction,
                style: TextButton.styleFrom(
                  foregroundColor: accent,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  minimumSize: const Size(0, 36),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
                child: Text(
                  actionLabel!,
                  style: textTheme.labelLarge?.copyWith(
                    color: accent,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
            if (onDismiss != null) ...[
              const SizedBox(width: 4),
              InkWell(
                onTap: onDismiss,
                borderRadius: BorderRadius.circular(999),
                child: Padding(
                  padding: const EdgeInsets.all(6),
                  child: Icon(
                    LucideIcons.x,
                    size: 16,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Overlay-based non-blocking toast controller for Hanjo POS.
///
/// Defaults to [HToastPosition.top] so bottom cashier CTA buttons remain
/// unobstructed. Automatically replaces any currently visible toast.
abstract final class HToast {
  static OverlayEntry? _activeEntry;

  /// Displays a floating toast notification over the current [Overlay].
  static void show(
    BuildContext context, {
    required String message,
    String? title,
    HToastTone tone = HToastTone.success,
    HToastPosition position = HToastPosition.top,
    IconData? icon,
    String? actionLabel,
    VoidCallback? onAction,
    Duration duration = const Duration(seconds: 3),
  }) {
    dismiss();

    final overlay = Overlay.maybeOf(context, rootOverlay: true);
    if (overlay == null) return;

    late final OverlayEntry entry;
    entry = OverlayEntry(
      builder: (overlayContext) => _HToastOverlay(
        message: message,
        title: title,
        tone: tone,
        position: position,
        icon: icon,
        actionLabel: actionLabel,
        onAction: onAction,
        duration: duration,
        onRemove: () {
          if (_activeEntry == entry) {
            _activeEntry = null;
          }
          entry.remove();
        },
      ),
    );

    _activeEntry = entry;
    overlay.insert(entry);
  }

  /// Immediately removes any active toast from the overlay.
  static void dismiss() {
    final current = _activeEntry;
    _activeEntry = null;
    if (current != null && current.mounted) {
      current.remove();
    }
  }
}

class _HToastOverlay extends StatefulWidget {
  const _HToastOverlay({
    required this.message,
    required this.title,
    required this.tone,
    required this.position,
    required this.icon,
    required this.actionLabel,
    required this.onAction,
    required this.duration,
    required this.onRemove,
  });

  final String message;
  final String? title;
  final HToastTone tone;
  final HToastPosition position;
  final IconData? icon;
  final String? actionLabel;
  final VoidCallback? onAction;
  final Duration duration;
  final VoidCallback onRemove;

  @override
  State<_HToastOverlay> createState() => _HToastOverlayState();
}

class _HToastOverlayState extends State<_HToastOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;
  late final Animation<Offset> _offset;
  Timer? _timer;
  bool _isDismissing = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 220),
    );
    _opacity = CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic);
    final beginY = widget.position == HToastPosition.top ? -0.35 : 0.35;
    _offset = Tween<Offset>(
      begin: Offset(0, beginY),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

    _controller.forward();
    _timer = Timer(widget.duration, _dismiss);
  }

  Future<void> _dismiss() async {
    if (_isDismissing || !mounted) return;
    _isDismissing = true;
    _timer?.cancel();
    await _controller.reverse();
    if (mounted) {
      widget.onRemove();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isTop = widget.position == HToastPosition.top;

    return Positioned(
      top: isTop ? 0 : null,
      bottom: isTop ? null : 0,
      left: 0,
      right: 0,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Align(
            alignment: isTop ? Alignment.topCenter : Alignment.bottomCenter,
            child: FadeTransition(
              opacity: _opacity,
              child: SlideTransition(
                position: _offset,
                child: Dismissible(
                  key: UniqueKey(),
                  direction: isTop
                      ? DismissDirection.up
                      : DismissDirection.down,
                  onDismissed: (_) {
                    _timer?.cancel();
                    widget.onRemove();
                  },
                  child: HToastCard(
                    title: widget.title,
                    message: widget.message,
                    tone: widget.tone,
                    icon: widget.icon,
                    actionLabel: widget.actionLabel,
                    onAction: widget.onAction != null
                        ? () {
                            widget.onAction!();
                            _dismiss();
                          }
                        : null,
                    onDismiss: _dismiss,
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
