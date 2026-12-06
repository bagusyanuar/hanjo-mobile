import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

/// Brand and semantic POS color tokens for hanjo_mobile.
abstract final class AppColors {
  static const Color brandPrimary = Color(0xFF6F4E37);
  static const Color brandPrimaryDark = Color(0xFFC89F7B);
  static const Color brandPrimaryContainerDark = Color(0xFF4A3222);
  static const Color brandOnPrimaryContainerDark = Color(0xFFF5E6D8);

  // Semantic POS accents
  static const Color syncedEmerald = Color(0xFF10B981);
  static const Color pendingAmber = Color(0xFFF59E0B);
  static const Color errorCoral = Color(0xFFEF4444);
}

/// Material 3 theme configuration for Light and Dark modes.
abstract final class AppTheme {
  static ThemeData get light {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.brandPrimary,
      brightness: Brightness.light,
    ).copyWith(primary: AppColors.brandPrimary);

    return _buildTheme(colorScheme);
  }

  static ThemeData get dark {
    final colorScheme =
        ColorScheme.fromSeed(
          seedColor: AppColors.brandPrimary,
          brightness: Brightness.dark,
        ).copyWith(
          primary: AppColors.brandPrimaryDark,
          onPrimary: const Color(0xFF2B1B10),
          primaryContainer: AppColors.brandPrimaryContainerDark,
          onPrimaryContainer: AppColors.brandOnPrimaryContainerDark,
        );

    return _buildTheme(colorScheme);
  }

  static ThemeData _buildTheme(ColorScheme colorScheme) {
    final baseTheme = ThemeData(useMaterial3: true, colorScheme: colorScheme);

    // TODO(tech-debt): Bundle .ttf font assets under assets/fonts/ for
    // guaranteed offline typography rendering without runtime fetching.
    final bodyTextTheme = GoogleFonts.ibmPlexSansTextTheme(baseTheme.textTheme);
    final displayTextTheme = GoogleFonts.plusJakartaSansTextTheme(
      baseTheme.textTheme,
    );

    final textTheme = bodyTextTheme.copyWith(
      displayLarge: displayTextTheme.displayLarge,
      displayMedium: displayTextTheme.displayMedium,
      displaySmall: displayTextTheme.displaySmall,
      headlineLarge: displayTextTheme.headlineLarge,
      headlineMedium: displayTextTheme.headlineMedium,
      headlineSmall: displayTextTheme.headlineSmall,
      titleLarge: displayTextTheme.titleLarge,
      titleMedium: displayTextTheme.titleMedium,
      titleSmall: displayTextTheme.titleSmall,
    );

    return baseTheme.copyWith(
      textTheme: textTheme,
      scaffoldBackgroundColor: colorScheme.surface,
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
    );
  }
}
