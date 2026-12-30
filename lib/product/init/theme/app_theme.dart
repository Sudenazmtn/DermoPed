import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import '../../utils/constants/app_colors.dart';
import '../../utils/constants/app_ratios.dart';

/// Tema ve metin stillerinin tek kaynağı. Boyutlar AppFontSizes'tan gelir.
class AppTheme {
  AppTheme._();

  /// Başlık fontu (Bricolage Grotesque).
  static TextStyle display(
    double size, {
    Color color = AppColors.ink,
    FontWeight weight = FontWeight.w800,
    double height = AppRatios.lineHeightDisplay,
    double letterSpacing = AppRatios.letterSpacingDisplay,
  }) {
    return GoogleFonts.bricolageGrotesque(
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  /// Gövde fontu (DM Sans).
  static TextStyle body(
    double size, {
    Color color = AppColors.ink,
    FontWeight weight = FontWeight.w400,
    double height = AppRatios.lineHeightBody,
  }) {
    return GoogleFonts.dmSans(
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: height,
    );
  }

  static ThemeData get light {
    final base = ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: AppColors.violet),
      scaffoldBackgroundColor: AppColors.bg,
    );
    return base.copyWith(
      textTheme: GoogleFonts.dmSansTextTheme(base.textTheme)
          .apply(bodyColor: AppColors.ink, displayColor: AppColors.ink),
    );
  }
}
