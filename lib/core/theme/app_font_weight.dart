import 'package:flutter/material.dart';

/// Helper class providing semantic font weights referencing Flutter's [FontWeight] definitions.
/// See: https://api.flutter.dev/flutter/dart-ui/FontWeight-class.html
abstract final class AppFontWeight {
  /// Thin, the least thick (w100).
  static const FontWeight thin = FontWeight.w100;
  static const FontWeight w100 = FontWeight.w100;

  /// Extra-light (w200).
  static const FontWeight extraLight = FontWeight.w200;
  static const FontWeight w200 = FontWeight.w200;

  /// Light (w300).
  static const FontWeight light = FontWeight.w300;
  static const FontWeight w300 = FontWeight.w300;

  /// Normal / Regular (w400).
  static const FontWeight regular = FontWeight.w400;
  static const FontWeight w400 = FontWeight.w400;

  /// Medium (w500).
  static const FontWeight medium = FontWeight.w500;
  static const FontWeight w500 = FontWeight.w500;

  /// Semi-bold (w600).
  static const FontWeight semiBold = FontWeight.w600;
  static const FontWeight w600 = FontWeight.w600;

  /// Bold (w700).
  static const FontWeight bold = FontWeight.w700;
  static const FontWeight w700 = FontWeight.w700;

  /// Extra-bold (w800).
  static const FontWeight extraBold = FontWeight.w800;
  static const FontWeight w800 = FontWeight.w800;

  /// Black, the most thick (w900).
  static const FontWeight black = FontWeight.w900;
  static const FontWeight w900 = FontWeight.w900;
}
