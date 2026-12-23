import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:maxler_player/core/ui_models/radio/radio_playback_status.dart';
import 'package:maxler_player/core/ui_models/radio/radio_station.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/features/radio/bloc/fm_radio_bloc.dart';
import 'package:maxler_player/features/radio/bloc/fm_radio_event.dart';
import 'package:maxler_player/features/radio/bloc/fm_radio_state.dart';
import 'package:maxler_player/features/radio/widgets/fm_frequency_stepper_sheet.dart';

import '../../../core/ui_models/radio/radio_station_category.dart';

class RadioStationCard extends StatelessWidget {
  const RadioStationCard({
    super.key,
    required this.station,
  });

  final RadioStation station;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final canPlay = station.streamUrl != null;

    return BlocBuilder<FmRadioBloc, FmRadioState>(
      buildWhen: (previous, current) {
        final wasSelected = previous.selectedStationId == station.id;
        final isSelected = current.selectedStationId == station.id;
        return wasSelected != isSelected ||
            previous.stations != current.stations ||
            previous.effectId != current.effectId ||
            (isSelected && previous.playbackStatus != current.playbackStatus);
      },
      builder: (context, state) {
        final activeStation = state.stations?.firstWhere(
              (s) => s.id == station.id,
              orElse: () => station,
            ) ??
            station;
        final isSelected = activeStation.id == state.selectedStationId;
        final isPlaying = isSelected && state.playbackStatus == RadioPlaybackStatus.playing;
        final isConnecting = isSelected && state.playbackStatus == RadioPlaybackStatus.connecting;

        return Card(
          margin: EdgeInsets.zero,
          elevation: 0,
          color: isSelected ? colors.surfaceContainer : colors.surfaceContainerLow,
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
            side: BorderSide(
              color: isSelected
                  ? colors.primaryGold
                  : colors.outline.withValues(alpha: 0.15),
              width: isSelected ? 1.5 : 1,
            ),
          ),
          child: ListTile(
            contentPadding: EdgeInsets.symmetric(
              horizontal: 14.w,
              vertical: 6.h,
            ),
            onTap: canPlay
                ? () => context.read<FmRadioBloc>().add(
                      RadioStationPressed(activeStation.id),
                    )
                : null,
            leading: Container(
              width: 44.r,
              height: 44.r,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isSelected
                    ? colors.primaryGold.withValues(alpha: 0.25)
                    : colors.primaryGold.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(
                  color: isSelected
                      ? colors.primaryGold
                      : colors.primaryGold.withValues(alpha: 0.3),
                ),
              ),
              child: isConnecting
                  ? SizedBox(
                      width: 20.r,
                      height: 20.r,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: colors.primaryGold,
                      ),
                    )
                  : Icon(
                      activeStation.resolvedIcon,
                      color: colors.primaryGold,
                      size: 22.sp,
                    ),
            ),
            title: Row(
              children: [
                Expanded(
                  child: Text(
                    activeStation.name,
                    style: TextStyle(
                      color: colors.textPrimary,
                      fontSize: 15.sp,
                      fontWeight: isSelected ? FontWeight.w800 : FontWeight.w700,
                    ),
                  ),
                ),
                if (isSelected)
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                    decoration: BoxDecoration(
                      color: colors.primaryGold.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                        color: colors.primaryGold.withValues(alpha: 0.5),
                      ),
                    ),
                    child: Text(
                      isPlaying
                          ? context.currentLocalizations.nowPlayingStatus
                          : (isConnecting
                              ? context.currentLocalizations.connectingStatus
                              : context.currentLocalizations.selectedStatus),
                      style: TextStyle(
                        color: colors.primaryGold,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
              ],
            ),
            subtitle: Padding(
              padding: EdgeInsets.only(top: 4.h),
              child: Wrap(
                spacing: 8.w,
                runSpacing: 4.h,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    '${activeStation.frequencyLabel} MHz',
                    textDirection: TextDirection.ltr,
                    style: TextStyle(
                      color: colors.primaryGold,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    _categoryLabel(context, activeStation.category),
                    style: TextStyle(
                      color: colors.textSecondary,
                      fontSize: 12.sp,
                    ),
                  ),
                  if (!canPlay)
                    Text(
                      context.currentLocalizations.streamUnavailable,
                      style: TextStyle(
                        color: colors.textSecondary,
                        fontSize: 11.sp,
                      ),
                    ),
                ],
              ),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (station.id.startsWith('custom_')) ...[
                  IconButton(
                    icon: Icon(
                      Icons.edit_rounded,
                      color: colors.primaryGold,
                      size: 20.sp,
                    ),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    onPressed: () {
                      FmFrequencyStepperSheet.show(
                        context,
                        stationToEdit: station,
                      );
                    },
                  ),
                  SizedBox(width: 10.w),
                ],
                if (canPlay)
                  Icon(
                    isSelected && isPlaying
                        ? Icons.pause_circle_filled_rounded
                        : Icons.play_circle_fill_rounded,
                    color: colors.primaryGold,
                    size: 32.sp,
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  String _categoryLabel(BuildContext context, RadioStationCategory category) {
    final l10n = context.currentLocalizations;
    return switch (category) {
      RadioStationCategory.religious => l10n.radioCategoryReligious,
      RadioStationCategory.news => l10n.radioCategoryNews,
      RadioStationCategory.culture => l10n.radioCategoryCulture,
      RadioStationCategory.sports => l10n.radioCategorySports,
      RadioStationCategory.music => l10n.radioCategoryMusic,
      RadioStationCategory.entertainment => l10n.radioCategoryEntertainment,
      RadioStationCategory.general => l10n.radioCategoryGeneral,
    };
  }
}
