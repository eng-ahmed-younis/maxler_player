import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'app_font_weight.dart';

/// Centralized typography styles for Maxler Player with explicit weight and size naming.
abstract final class MaxlerTypography {
  /// Display (Bold 32sp)
  static TextStyle displayBold32(Color color) => TextStyle(
        color: color,
        fontSize: 32.sp,
        fontWeight: AppFontWeight.bold,
        letterSpacing: -0.5,
      );

  /// Display (Bold 28sp)
  static TextStyle displayBold28(Color color) => TextStyle(
        color: color,
        fontSize: 28.sp,
        fontWeight: AppFontWeight.bold,
        letterSpacing: -0.3,
      );

  /// Headline (Bold 24sp)
  static TextStyle headlineBold24(Color color) => TextStyle(
        color: color,
        fontSize: 24.sp,
        fontWeight: AppFontWeight.bold,
      );

  /// Headline (SemiBold 20sp)
  static TextStyle headlineSemiBold20(Color color) => TextStyle(
        color: color,
        fontSize: 20.sp,
        fontWeight: AppFontWeight.semiBold,
      );

  /// Title (SemiBold 18sp)
  static TextStyle titleSemiBold18(Color color) => TextStyle(
        color: color,
        fontSize: 18.sp,
        fontWeight: AppFontWeight.semiBold,
      );

  /// Title (SemiBold 16sp)
  static TextStyle titleSemiBold16(Color color) => TextStyle(
        color: color,
        fontSize: 16.sp,
        fontWeight: AppFontWeight.semiBold,
      );

  /// Body (Medium 15sp)
  static TextStyle bodyMedium15(Color color) => TextStyle(
        color: color,
        fontSize: 15.sp,
        fontWeight: AppFontWeight.medium,
      );

  /// Body (Regular 14sp)
  static TextStyle bodyRegular14(Color color) => TextStyle(
        color: color,
        fontSize: 14.sp,
        fontWeight: AppFontWeight.regular,
      );

  /// Body (Regular 12sp)
  static TextStyle bodyRegular12(Color color) => TextStyle(
        color: color,
        fontSize: 12.sp,
        fontWeight: AppFontWeight.regular,
      );

  /// Label (SemiBold 13sp)
  static TextStyle labelSemiBold13(Color color) => TextStyle(
        color: color,
        fontSize: 13.sp,
        fontWeight: AppFontWeight.semiBold,
      );

  /// Label (Medium 11sp)
  static TextStyle labelMedium11(Color color) => TextStyle(
        color: color,
        fontSize: 11.sp,
        fontWeight: AppFontWeight.medium,
      );

  /// Label (Medium 10sp)
  static TextStyle labelMedium10(Color color) => TextStyle(
        color: color,
        fontSize: 10.sp,
        fontWeight: AppFontWeight.medium,
      );
}
