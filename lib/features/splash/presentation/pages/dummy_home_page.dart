import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hanjo_mobile/core/theme/bento_tokens.dart';
import 'package:hanjo_mobile/features/splash/presentation/providers/splash_providers.dart';
import 'package:hanjo_mobile/shared/widgets/h_button.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

/// Temporary destination page to verify the splash screen redirect flow.
class DummyHomePage extends ConsumerWidget {
  const DummyHomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Hanjo POS')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Padding(
              padding: const EdgeInsets.all(BentoTokens.screenPadding * 1.5),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color: colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(
                        BentoTokens.cardRadius,
                      ),
                    ),
                    child: Icon(
                      LucideIcons.circleCheck,
                      size: 32,
                      color: colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Dummy POS Home',
                    style: textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Splash bootstrap selesai dan berhasil redirect ke halaman tujuan via go_router.',
                    style: textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 28),
                  HButton(
                    label: 'Ulangi Splash',
                    leading: const Icon(LucideIcons.rotateCcw, size: 18),
                    onPressed: () {
                      ref.invalidate(splashControllerProvider);
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
