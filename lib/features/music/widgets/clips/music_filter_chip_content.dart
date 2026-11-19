import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


class MusicFilterChipContent extends StatelessWidget {
  final int index;
  final String title;
  final bool isSelected;
  final Color textColor;
  final Color primaryGold;

  const MusicFilterChipContent({
    super.key,
    required this.index,
    required this.title,
    required this.isSelected,
    required this.textColor,
    required this.primaryGold,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (index == 0) ...[
          Icon(
            Icons.music_note_rounded,
            color: isSelected ? Colors.black : primaryGold,
            size: 18.sp,
          ),
          SizedBox(width: 6.w),
        ],
        Text(
          title,
          style: TextStyle(
            color: isSelected ? Colors.black : textColor,
            fontSize: 14.5.sp,
            fontWeight:
            isSelected ? FontWeight.w800 : FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
