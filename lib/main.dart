import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hanjo_mobile/core/router/app_router.dart';
import 'package:hanjo_mobile/core/theme/app_theme.dart';
import 'package:hanjo_mobile/core/theme/theme_mode_provider.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const ProviderScope(child: HanjoPosApp()));
}

/// Root widget for the offline-first Hanjo Coffee Shop POS application.
class HanjoPosApp extends ConsumerWidget {
  const HanjoPosApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      title: 'Hanjo POS',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeMode,
      routerConfig: router,
    );
  }
}
