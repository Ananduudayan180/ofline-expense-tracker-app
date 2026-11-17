import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// Plus Jakarta Sans typography scale defined in Stitch Design Specs
class AppTypography {
  AppTypography._();

  /// Theme-aware typography provider based on current BuildContext
  static AppTypographyScale of(BuildContext context) {
    final colors = AppColors.of(context);
    return AppTypographyScale(colors.ink, colors.textMuted);
  }
}

class AppTypographyScale {
  final Color ink;
  final Color textMuted;

  const AppTypographyScale(this.ink, this.textMuted);

  TextStyle get displayHero => GoogleFonts.plusJakartaSans(
    fontSize: 40,
    fontWeight: FontWeight.w700,
    height: 48 / 40,
    letterSpacing: -1.2,
    color: ink,
  );

  TextStyle get displayHeroMobile => GoogleFonts.plusJakartaSans(
    fontSize: 34,
    fontWeight: FontWeight.w700,
    height: 40 / 34,
    letterSpacing: -0.68,
    color: ink,
  );

  TextStyle get numericHero => GoogleFonts.plusJakartaSans(
    fontSize: 36,
    fontWeight: FontWeight.w700,
    height: 44 / 36,
    letterSpacing: -0.72,
    color: ink,
  );

  TextStyle get headlineLg => GoogleFonts.plusJakartaSans(
    fontSize: 26,
    fontWeight: FontWeight.w700,
    height: 32 / 26,
    letterSpacing: -0.52,
    color: ink,
  );

  TextStyle get headlineMd => GoogleFonts.plusJakartaSans(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    height: 26 / 20,
    letterSpacing: -0.2,
    color: ink,
  );

  TextStyle get titleSm => GoogleFonts.plusJakartaSans(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    height: 22 / 16,
    color: ink,
  );

  TextStyle get titleMd => GoogleFonts.plusJakartaSans(
    fontSize: 18,
    fontWeight: FontWeight.w700,
    height: 24 / 18,
    color: ink,
  );

  TextStyle get chartValue => GoogleFonts.plusJakartaSans(
    fontSize: 22,
    fontWeight: FontWeight.w800,
    height: 28 / 22,
    color: ink,
  );

  TextStyle get bodyLg => GoogleFonts.plusJakartaSans(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 24 / 16,
    color: ink,
  );

  TextStyle get bodyMd => GoogleFonts.plusJakartaSans(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 20 / 14,
    color: textMuted,
  );

  TextStyle get labelMd => GoogleFonts.plusJakartaSans(
    fontSize: 13,
    fontWeight: FontWeight.w600,
    height: 18 / 13,
    letterSpacing: 0.13,
    color: ink,
  );

  TextStyle get labelLg => GoogleFonts.plusJakartaSans(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 20 / 14,
    color: ink,
  );

  TextStyle get labelSm => GoogleFonts.plusJakartaSans(
    fontSize: 11,
    fontWeight: FontWeight.w600,
    height: 14 / 11,
    letterSpacing: 0.33,
    color: textMuted,
  );

  TextStyle get bodySm => GoogleFonts.plusJakartaSans(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    height: 18 / 13,
    color: textMuted,
  );

  TextStyle get labelXs => GoogleFonts.plusJakartaSans(
    fontSize: 10,
    fontWeight: FontWeight.w600,
    height: 14 / 10,
    letterSpacing: 0.2,
    color: textMuted,
  );

  /// Maps the app's semantic type scale to Material's standard text roles.
  TextTheme toTextTheme() => TextTheme(
    displayLarge: displayHero,
    displayMedium: displayHeroMobile,
    displaySmall: numericHero,
    headlineLarge: headlineLg,
    headlineMedium: headlineMd,
    headlineSmall: titleSm,
    titleLarge: titleMd,
    titleMedium: titleSm,
    titleSmall: labelMd,
    bodyLarge: bodyLg,
    bodyMedium: bodyMd,
    bodySmall: bodySm,
    labelLarge: labelMd,
    labelMedium: labelSm,
    labelSmall: labelXs,
  );
}

extension AppTypographyContext on BuildContext {
  AppTypographyScale get typography => AppTypography.of(this);
}
