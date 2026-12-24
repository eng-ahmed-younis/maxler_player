import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:maxler_player/core/constants/online_media/online_music_region.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/presentation/bloc/online_music_bloc.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/presentation/bloc/online_music_event.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/presentation/bloc/online_music_state.dart';

class OnlineMusicRegionChips extends StatelessWidget {
  const OnlineMusicRegionChips({super.key, this.onRegionSelected});

  final VoidCallback? onRegionSelected;

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return BlocBuilder<OnlineMusicBloc, OnlineMusicState>(
      buildWhen: (prev, curr) => prev.selectedRegion != curr.selectedRegion,
      builder: (context, state) {
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          child: Row(
            children: OnlineMusicRegion.values.map((region) {
              final isSelected = state.selectedRegion == region;
              return Padding(
                padding: EdgeInsets.only(left: 8.w),
                child: InkWell(
                  onTap: () {
                    onRegionSelected?.call();
                    context
                        .read<OnlineMusicBloc>()
                        .add(SelectRegionFilter(region));
                  },
                  borderRadius: BorderRadius.circular(20.r),
                  child: Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? appColors.primaryGold
                          : appColors.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(20.r),
                      border: Border.all(
                        color: isSelected
                            ? appColors.primaryGold
                            : appColors.outline.withValues(alpha: 0.25),
                        width: isSelected ? 1.4 : 1.0,
                      ),
                      boxShadow: isSelected
                          ? [
                              BoxShadow(
                                color: appColors.primaryGold.withValues(alpha: 0.3),
                                blurRadius: 10,
                                spreadRadius: 1,
                              ),
                            ]
                          : null,
                    ),
                    child: Text(
                      region.label,
                      style: TextStyle(
                        color: isSelected
                            ? Colors.black
                            : appColors.textPrimary,
                        fontSize: 13.sp,
                        fontWeight:
                            isSelected ? FontWeight.w800 : FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        );
      },
    );
  }
}
