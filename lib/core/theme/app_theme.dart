import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';
import 'app_gradients.dart';
import 'app_typography.dart';

class AppTheme {
  static final dark = _buildTheme(
    colors: AppColors.dark,
    gradients: AppGradients.dark,
    typography: AppTypography.dark,
    brightness: Brightness.dark,
  );

  static final light = _buildTheme(
    colors: AppColors.light,
    gradients: AppGradients.light,
    typography: AppTypography.light,
    brightness: Brightness.light,
  );

  static ThemeData _buildTheme({
    required AppColors colors,
    required AppGradients gradients,
    required AppTypography typography,
    required Brightness brightness,
  }) {
    final isDark = brightness == Brightness.dark;

    // Text/icon colour that sits on top of `colors.primary`.
    // Light: Vanilla on Midnight Indigo. Dark: Indigo on Vanilla.
    final onPrimary = isDark ? colors.background : colors.vanilla;

    // Text/icon colour that sits on top of `colors.secondary`.
    // Light: Indigo on Vanilla. Dark: Vanilla on lighter Indigo.
    final onSecondary = isDark ? colors.vanilla : colors.primary;

    return ThemeData(
      fontFamily: 'Inter',
      useMaterial3: true,
      brightness: brightness,
    ).copyWith(
      extensions: [colors, typography, gradients],
      colorScheme: ColorScheme(
        brightness: brightness,
        primary: colors.primary,
        onPrimary: onPrimary,
        primaryContainer: isDark ? colors.secondary300 : colors.primary100,
        onPrimaryContainer: isDark ? colors.vanilla : colors.primary900,
        secondary: colors.secondary,
        onSecondary: onSecondary,
        secondaryContainer: isDark ? colors.secondary400 : colors.secondary200,
        onSecondaryContainer: isDark ? colors.vanilla : colors.primary,
        surface: colors.surfaceLight,
        onSurface: colors.textPrimary,
        error: colors.error,
        onError: isDark ? colors.background : colors.white,
        outline: colors.border,
        outlineVariant: colors.borderLight,
        shadow: colors.shadowDark,
        scrim: colors.primary950,
      ),
      dropdownMenuTheme: const DropdownMenuThemeData(menuStyle: MenuStyle()),
      scaffoldBackgroundColor: colors.background,
      appBarTheme: AppBarTheme(
        backgroundColor: colors.background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
          statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
          systemNavigationBarColor: colors.background,
          systemNavigationBarIconBrightness: isDark
              ? Brightness.light
              : Brightness.dark,
        ),
        titleTextStyle: typography.titleLarge.copyWith(
          color: colors.textPrimary,
          fontSize: 18,
          fontWeight: FontWeight.w700,
        ),
        iconTheme: IconThemeData(color: colors.textPrimary),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: colors.background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        // Selected destination = soft Vanilla pill (light) / pressed well (dark)
        indicatorColor: isDark ? colors.surfaceDark : colors.secondary,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            color: selected ? colors.primary : colors.textSecondary,
            fontWeight: FontWeight.w600,
            fontSize: 12,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: selected ? colors.primary : colors.textSecondary,
          );
        }),
      ),
      // Soft UI: depth comes from shadows, not outlines.
      // For the full dual shadow use NeuSurface (app_neumorphism.dart).
      cardTheme: CardThemeData(
        color: colors.card,
        surfaceTintColor: Colors.transparent,
        shadowColor: colors.shadowDark,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      dividerTheme: DividerThemeData(
        color: colors.border,
        thickness: 1,
        space: 1,
      ),
      // Primary action: solid Midnight Indigo (Vanilla in dark mode)
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colors.primary,
          foregroundColor: onPrimary,
          shadowColor: colors.shadowPrimary,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: typography.button.copyWith(fontWeight: FontWeight.w700),
        ),
      ),
      // Secondary action: raised Vanilla (light) / raised Indigo (dark)
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: colors.secondary,
          foregroundColor: onSecondary,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: typography.button.copyWith(fontWeight: FontWeight.w700),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: colors.primary,
          side: BorderSide(color: colors.primary, width: 1.5),
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(50),
          ),
          textStyle: typography.button.copyWith(fontWeight: FontWeight.w700),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: colors.primary,
          textStyle: typography.button.copyWith(fontWeight: FontWeight.w600),
        ),
      ),
      // "Pressed-in well" look: slightly darker fill than the surface, no outline.
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colors.surfaceDark,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: colors.primary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: colors.error, width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: colors.error, width: 1.5),
        ),
        hintStyle: TextStyle(color: colors.text4, fontSize: 13),
        labelStyle: TextStyle(color: colors.textTertiary),
      ),
      // Chips = small raised Vanilla pills with indigo text
      chipTheme: ChipThemeData(
        backgroundColor: isDark ? colors.surfaceDark : colors.secondary,
        labelStyle: typography.labelLarge.copyWith(
          color: isDark ? colors.vanilla : colors.primary,
          fontWeight: FontWeight.w600,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide.none,
        ),
        side: BorderSide.none,
        selectedColor: colors.primary,
        secondaryLabelStyle: typography.labelLarge.copyWith(
          color: onPrimary,
          fontWeight: FontWeight.w600,
        ),
        checkmarkColor: onPrimary,
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          return states.contains(WidgetState.selected)
              ? onPrimary
              : (isDark ? colors.textTertiary : colors.white);
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          return states.contains(WidgetState.selected)
              ? colors.primary
              : colors.surfaceDark;
        }),
        trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: colors.surfaceLight,
        surfaceTintColor: Colors.transparent,
        modalBackgroundColor: colors.surfaceLight,
        modalBarrierColor: colors.primary950.withValues(alpha: 0.62),
        dragHandleColor: colors.text5,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: colors.surfaceLight,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: isDark ? colors.surfaceDark : colors.primary,
        contentTextStyle: TextStyle(
          color: isDark ? colors.textPrimary : colors.vanilla,
          fontSize: 13,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        behavior: SnackBarBehavior.floating,
      ),
      textTheme: TextTheme(
        displayLarge: typography.displayLarge.copyWith(
          color: colors.textPrimary,
        ),
        displayMedium: typography.displayMedium.copyWith(
          color: colors.textPrimary,
        ),
        displaySmall: typography.displaySmall.copyWith(
          color: colors.textPrimary,
        ),
        headlineLarge: typography.headlineLarge.copyWith(
          color: colors.textPrimary,
        ),
        headlineMedium: typography.headlineMedium.copyWith(
          color: colors.textPrimary,
        ),
        headlineSmall: typography.headlineSmall.copyWith(
          color: colors.textPrimary,
        ),
        titleLarge: typography.titleLarge.copyWith(color: colors.textPrimary),
        titleMedium: typography.titleMedium.copyWith(color: colors.textPrimary),
        titleSmall: typography.titleSmall.copyWith(color: colors.textPrimary),
        bodyLarge: typography.bodyLarge.copyWith(color: colors.textSecondary),
        bodyMedium: typography.bodyMedium.copyWith(color: colors.textSecondary),
        bodySmall: typography.bodySmall.copyWith(color: colors.textTertiary),
        labelLarge: typography.labelLarge.copyWith(color: colors.textSecondary),
        labelMedium: typography.labelMedium.copyWith(
          color: colors.textTertiary,
        ),
        labelSmall: typography.labelSmall.copyWith(color: colors.text4),
      ),
    );
  }
}

extension ColorThemeExtension on ThemeData {
  AppColors get appColors => extension<AppColors>()!;
}

extension FontThemeExtension on ThemeData {
  AppTypography get appTypography => extension<AppTypography>()!;
}

extension ThemeGetter on BuildContext {
  ThemeData get theme => Theme.of(this);
}

extension GradientThemeExtension on ThemeData {
  AppGradients get appGradients => extension<AppGradients>()!;
}

extension AppThemeContext on BuildContext {
  AppColors get appColors => Theme.of(this).extension<AppColors>()!;
  AppGradients get appGradients => Theme.of(this).extension<AppGradients>()!;
  AppTypography get appTypography => Theme.of(this).extension<AppTypography>()!;
  bool get isDark => Theme.of(this).brightness == Brightness.dark;
}
