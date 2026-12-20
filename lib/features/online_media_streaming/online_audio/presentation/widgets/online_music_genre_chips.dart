import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:maxler_player/core/constants/online_media/online_music_genre.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/presentation/bloc/online_music_bloc.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/presentation/bloc/online_music_event.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/presentation/bloc/online_music_state.dart';

class OnlineMusicGenreChips extends StatelessWidget {
  const OnlineMusicGenreChips({super.key});

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final appTexts = context.currentLocalizations;

    return BlocBuilder<OnlineMusicBloc, OnlineMusicState>(
      buildWhen: (prev, curr) => prev.selectedGenre != curr.selectedGenre,
      builder: (context, state) {
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          child: Row(
            children: OnlineMusicGenre.values.map((genre) {
              final isSelected = state.selectedGenre == genre;
              return Padding(
                padding: EdgeInsets.only(left: 8.w),
                child: InkWell(
                  onTap: () {
                    context
                        .read<OnlineMusicBloc>()
                        .add(SelectGenreFilter(genre));
                  },
                  borderRadius: BorderRadius.circular(20.r),
                  child: Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? appColors.primaryGold
                          : appColors.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(20.r),
                      border: Border.all(
                        color: isSelected
                            ? appColors.primaryGold
                            : appColors.outline.withValues(alpha: 0.2),
                      ),
                    ),
                    child: Text(
                      genre.title(appTexts),
                      style: TextStyle(
                        color: isSelected
                            ? Colors.black
                            : appColors.textSecondary,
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
