import 'package:material_ui/material_ui.dart';

class AppColors {
  AppColors._();

  static const background = Color(0xFFF2F4F6);
  static const surface = Color(0xFFFFFFFF);
  static const steel = Color(0xFF2E3B4A);
  static const steelLight = Color(0xFF5B6B7B);
  static const teal = Color(0xFF3F8F8B);
  static const border = Color(0xFFDDE2E7);
  static const ink = Color(0xFF1C2630);
  static const success = Color(0xFF3E9B6B);
  static const warning = Color(0xFFD08C2F);
  static const danger = Color(0xFFC0504D);
}

class AppTheme {
  AppTheme._();

  static ThemeData get light {
    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.steel,
      brightness: Brightness.light,
    ).copyWith(
      primary: AppColors.steel,
      secondary: AppColors.teal,
      surface: AppColors.surface,
      onSurface: AppColors.ink,
      error: AppColors.danger,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: AppColors.background,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.steel,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.4,
          color: Colors.white,
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppColors.border),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.steel,
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
