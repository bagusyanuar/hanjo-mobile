import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hanjo_mobile/core/theme/bento_tokens.dart';
import 'package:hanjo_mobile/features/splash/presentation/providers/splash_providers.dart';
import 'package:hanjo_mobile/shared/widgets/h_button.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

/// Initial bootstrap splash screen for Hanjo POS.
///
/// Displays brand identity and startup progress while [SplashController]
/// prepares local offline-first state. Navigation out of this screen is
/// handled declaratively by [appRouterProvider].
class SplashPage extends ConsumerWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final splashState = ref.watch(splashControllerProvider);
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(BentoTokens.screenPadding * 1.5),
          child: Column(
            children: [
              const Spacer(),
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 360),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 84,
                        height: 84,
                        decoration: BoxDecoration(
                          color: colorScheme.primaryContainer,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Icon(
                          LucideIcons.coffee,
                          size: 42,
                          color: colorScheme.primary,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        'Hanjo POS',
                        style: textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Offline-First Coffee Shop POS',
                        style: textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 32),
                      if (splashState.phase == SplashPhase.error) ...[
                        Text(
                          splashState.statusMessage,
                          style: textTheme.bodyMedium?.copyWith(
                            color: colorScheme.error,
                            fontWeight: FontWeight.w600,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        HButton(
                          label: 'Coba Lagi',
                          isFullWidth: false,
                          leading: const Icon(LucideIcons.refreshCw, size: 18),
                          onPressed: () {
                            ref
                                .read(splashControllerProvider.notifier)
                                .startBootstrap();
                          },
                        ),
                      ] else ...[
                        SizedBox(
                          width: 160,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(999),
                            child: LinearProgressIndicator(
                              minHeight: 4,
                              backgroundColor:
                                  colorScheme.surfaceContainerHighest,
                              color: colorScheme.primary,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 200),
                          child: Text(
                            splashState.statusMessage,
                            key: ValueKey(splashState.statusMessage),
                            style: textTheme.bodySmall?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const Spacer(),
              Text(
                'v1.0.0 • Offline-First Ready',
                style: textTheme.labelSmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
