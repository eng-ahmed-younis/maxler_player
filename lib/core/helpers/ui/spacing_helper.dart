import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Returns a [SizedBox] with responsive vertical height.
SizedBox verticalSpacing(double height) {
  return SizedBox(height: height.h);
}

/// Returns a [SizedBox] with responsive horizontal width.
SizedBox horizontalSpacing(double width) {
  return SizedBox(width: width.w);
}

