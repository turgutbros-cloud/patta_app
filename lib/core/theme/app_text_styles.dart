import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// Patta-inspired typography system
/// Using Archivo for display (geometric, bold) and Inter for body (clean, readable)
class AppTextStyles {
  // Display Font: Archivo (geometric, bold, modern)
  static TextStyle _display(double size, FontWeight weight) {
    return GoogleFonts.archivo(
      fontSize: size,
      fontWeight: weight,
      color: AppColors.black,
      height: 1.1,
      letterSpacing: -0.02 * size, // Tighter tracking for display
    );
  }
  
  // Body Font: Inter (clean, readable)
  static TextStyle _body(double size, FontWeight weight) {
    return GoogleFonts.inter(
      fontSize: size,
      fontWeight: weight,
      color: AppColors.black,
      height: 1.5,
      letterSpacing: 0,
    );
  }
  
  // Display Styles (Headings)
  static TextStyle get displayLarge => _display(48, FontWeight.w900);
  static TextStyle get displayMedium => _display(36, FontWeight.w800);
  static TextStyle get displaySmall => _display(28, FontWeight.w700);
  
  // Heading Styles
  static TextStyle get headingLarge => _display(24, FontWeight.w700);
  static TextStyle get headingMedium => _display(20, FontWeight.w600);
  static TextStyle get headingSmall => _display(18, FontWeight.w600);
  
  // Body Styles
  static TextStyle get bodyLarge => _body(16, FontWeight.w500);
  static TextStyle get bodyMedium => _body(14, FontWeight.w400);
  static TextStyle get bodySmall => _body(12, FontWeight.w400);
  
  // Label Styles (Buttons, Tags)
  static TextStyle get labelLarge => _body(14, FontWeight.w600);
  static TextStyle get labelMedium => _body(12, FontWeight.w600);
  static TextStyle get labelSmall => _body(10, FontWeight.w600);
  
  // Special: Product Price
  static TextStyle get price => _display(24, FontWeight.w800);
  static TextStyle get priceSmall => _display(16, FontWeight.w700);
  
  // Special: Uppercase labels
  static TextStyle get uppercase => _body(11, FontWeight.w700).copyWith(
    letterSpacing: 1.5,
  );
}

/// Text style extensions for quick modifications
extension TextStyleX on TextStyle {
  TextStyle get white => copyWith(color: AppColors.white);
  TextStyle get gray => copyWith(color: AppColors.gray500);
  TextStyle get lightGray => copyWith(color: AppColors.gray400);
  TextStyle get error => copyWith(color: AppColors.error);
  TextStyle get success => copyWith(color: AppColors.success);
  
  TextStyle opacity(double opacity) => copyWith(
    color: color?.withOpacity(opacity),
  );
}
