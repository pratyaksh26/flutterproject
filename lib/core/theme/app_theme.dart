import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';
import 'app_constants.dart';
import 'app_typography.dart';

/// Centralized [ThemeData] configuration for the RM Field Portal application.
abstract final class AppTheme {
  static ThemeData get lightTheme {
    final OutlineInputBorder baseInputBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppRadii.input),
      borderSide: const BorderSide(
        color: AppColors.divider,
        width: AppSizes.inputBorderWidth,
      ),
    );

    return ThemeData(
      useMaterial3: true,
      fontFamily: AppTypography.fontFamily,
      scaffoldBackgroundColor: AppColors.scaffoldBackground,
      colorScheme: const ColorScheme.light(
        primary: AppColors.primaryBrand,
        onPrimary: AppColors.surfaceCard,
        secondary: AppColors.secondaryNavy,
        onSecondary: AppColors.surfaceCard,
        surface: AppColors.surfaceCard,
        onSurface: AppColors.textPrimary,
        error: AppColors.statusError,
        onError: AppColors.surfaceCard,
      ),
      textTheme: const TextTheme(
        headlineMedium: AppTypography.h1,
        titleMedium: AppTypography.h2,
        bodyMedium: AppTypography.bodyPrimary,
        bodySmall: AppTypography.caption,
        labelLarge: AppTypography.buttonLabel,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.secondaryNavy,
        foregroundColor: AppColors.surfaceCard,
        elevation: 0,
        centerTitle: false,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surfaceCard,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.md,
        ),
        border: baseInputBorder,
        enabledBorder: baseInputBorder,
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.input),
          borderSide: const BorderSide(
            color: AppColors.secondaryNavy,
            width: AppSizes.inputFocusedBorderWidth,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.input),
          borderSide: const BorderSide(
            color: AppColors.statusError,
            width: AppSizes.inputBorderWidth,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.input),
          borderSide: const BorderSide(
            color: AppColors.statusError,
            width: AppSizes.inputFocusedBorderWidth,
          ),
        ),
        prefixIconColor: AppColors.secondaryNavy,
        suffixIconColor: AppColors.textSecondary,
        labelStyle: AppTypography.bodySecondary,
        hintStyle: AppTypography.bodySecondary,
        floatingLabelStyle: AppTypography.caption.copyWith(
          color: AppColors.secondaryNavy,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryBrand,
          foregroundColor: AppColors.surfaceCard,
          minimumSize: const Size(double.infinity, AppSizes.buttonHeight),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadii.button),
          ),
          textStyle: AppTypography.buttonLabel,
          elevation: 0,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.primaryBrand,
          textStyle: AppTypography.captionLink,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.xs,
            vertical: AppSpacing.xs,
          ),
          minimumSize: Size.zero,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((Set<WidgetState> states) {
          if (states.contains(WidgetState.selected)) {
            return AppColors.primaryBrand;
          }
          return AppColors.surfaceCard;
        }),
        checkColor: const WidgetStatePropertyAll<Color>(AppColors.surfaceCard),
        side: const BorderSide(
          color: AppColors.textSecondary,
          width: AppSizes.inputFocusedBorderWidth,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.xs),
        ),
        visualDensity: VisualDensity.compact,
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
    );
  }
}
