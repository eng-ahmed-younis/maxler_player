import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:maxler_player/core/constants/more/fm_radio_presets.dart';
import 'package:maxler_player/core/ui_models/radio/radio_playback_status.dart';
import 'package:maxler_player/core/ui_models/radio/radio_station.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/features/radio/bloc/fm_radio_bloc.dart';
import 'package:maxler_player/features/radio/bloc/fm_radio_event.dart';
import 'package:maxler_player/features/radio/bloc/fm_radio_state.dart';
import 'package:maxler_player/features/radio/widgets/radio_equalizer_visualizer.dart';

class FmHeroPlayerCard extends StatelessWidget {
  const FmHeroPlayerCard({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final l10n = context.currentLocalizations;

    return BlocBuilder<FmRadioBloc, FmRadioState>(
      buildWhen: (previous, current) =>
          previous.selectedStationId != current.selectedStationId ||
          previous.playbackStatus != current.playbackStatus ||
          previous.stations != current.stations ||
          previous.isMuted != current.isMuted ||
          previous.volume != current.volume,
      builder: (context, state) {
        final stations = state.stations ?? FmRadioPresets.getCairoStations(l10n);

        RadioStation? station;
        if (state.selectedStationId != null) {
          try {
            station = stations.firstWhere(
              (s) => s.id == state.selectedStationId,
            );
          } catch (_) {
            station = stations.firstOrNull;
          }
        } else {
          station = stations.firstOrNull;
        }

        final isPlaying = state.playbackStatus == RadioPlaybackStatus.playing;
        final isMuted = state.isMuted || state.volume == 0.0;

        return Container(
          width: double.infinity,
          padding: EdgeInsets.all(18.r),
          decoration: BoxDecoration(
            color: colors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(24.r),
            border: Border.all(
              color: colors.primaryGold.withValues(alpha: 0.4),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: colors.primaryGold.withValues(alpha: 0.12),
                blurRadius: 24,
                spreadRadius: 4,
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Top Chips Row (Live, Signal, Stereo, RDS)
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                reverse: true,
                child: Row(
                  children: [
                    _buildChip(
                      context,
                      label: 'RDS',
                      color: colors.primaryGold,
                    ),
                    SizedBox(width: 6.w),
                    _buildChip(
                      context,
                      label: 'STEREO',
                      color: colors.primaryGold,
                    ),
                    SizedBox(width: 6.w),
                    _buildChip(
                      context,
                      label: l10n.signalPercentage('98'),
                      icon: Icons.wifi_rounded,
                      color: colors.primaryGold,
                    ),
                    SizedBox(width: 6.w),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 4.h,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.amber.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(20.r),
                        border: Border.all(
                          color: Colors.amber.withValues(alpha: 0.5),
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 7.r,
                            height: 7.r,
                            decoration: const BoxDecoration(
                              color: Colors.amber,
                              shape: BoxShape.circle,
                            ),
                          ),
                          SizedBox(width: 6.w),
                          Text(
                            l10n.liveBroadcast,
                            style: TextStyle(
                              color: Colors.amber,
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 18.h),

              // Station Info & Artwork Row
              Row(
                children: [
                  Container(
                    width: 42.r,
                    height: 42.r,
                    decoration: BoxDecoration(
                      color: colors.surfaceContainer,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: colors.primaryGold.withValues(alpha: 0.3),
                      ),
                    ),
                    child: IconButton(
                      padding: EdgeInsets.zero,
                      icon: Icon(
                        Icons.star_rounded,
                        color: colors.primaryGold,
                        size: 22.sp,
                      ),
                      onPressed: () {},
                    ),
                  ),

                  SizedBox(width: 14.w),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          station?.name ?? l10n.selectStation,
                          textAlign: TextAlign.right,
                          style: TextStyle(
                            color: colors.textPrimary,
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          station != null
                              ? l10n.stationFrequencyDesc(station.frequencyLabel)
                              : l10n.fmTunerTitle,
                          textAlign: TextAlign.right,
                          style: TextStyle(
                            color: colors.primaryGold,
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(width: 14.w),

                  Container(
                    width: 56.r,
                    height: 56.r,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          colors.surfaceContainer,
                          colors.primaryGold.withValues(alpha: 0.25),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(16.r),
                      border: Border.all(
                        color: colors.primaryGold.withValues(alpha: 0.5),
                        width: 1.2,
                      ),
                    ),
                    child: Center(
                      child: Icon(
                        station?.resolvedIcon ?? Icons.radio_rounded,
                        color: colors.primaryGold,
                        size: 28.sp,
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 20.h),

              // Equalizer Visualizer
              RadioEqualizerVisualizer(isPlaying: isPlaying),

              SizedBox(height: 10.h),

              // Frequency Range Label Bar
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '108.0 FM',
                    style: TextStyle(
                      color: colors.textSecondary,
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        l10n.digitalPrecisionTuning,
                        style: TextStyle(
                          color: colors.primaryGold,
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(width: 4.w),
                      Icon(
                        Icons.cell_tower_rounded,
                        color: colors.primaryGold,
                        size: 14.sp,
                      ),
                    ],
                  ),
                  Text(
                    '87.5 FM',
                    style: TextStyle(
                      color: colors.textSecondary,
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 20.h),

              // Playback Control Buttons Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // Volume / Mute Button
                  IconButton(
                    icon: Icon(
                      isMuted
                          ? Icons.volume_off_rounded
                          : Icons.volume_up_rounded,
                      color: isMuted ? colors.primaryGold : colors.textSecondary,
                      size: 24.sp,
                    ),
                    onPressed: () {
                      context.read<FmRadioBloc>().add(const ToggleMute());
                    },
                  ),
                  // Skip Previous
                  Container(
                    width: 48.r,
                    height: 48.r,
                    decoration: BoxDecoration(
                      color: colors.surfaceContainer,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: colors.outline.withValues(alpha: 0.2),
                      ),
                    ),
                    child: IconButton(
                      icon: Icon(
                        Icons.skip_previous_rounded,
                        color: colors.textPrimary,
                        size: 26.sp,
                      ),
                      onPressed: () {
                        context.read<FmRadioBloc>().add(const PreviousStation());
                      },
                    ),
                  ),
                  // Play / Pause Button
                  Container(
                    width: 68.r,
                    height: 68.r,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [
                          colors.primaryGold,
                          colors.primaryGold.withValues(alpha: 0.8),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: colors.primaryGold.withValues(alpha: 0.4),
                          blurRadius: 18,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: IconButton(
                      icon: Icon(
                        isPlaying
                            ? Icons.pause_rounded
                            : Icons.play_arrow_rounded,
                        color: Colors.black87,
                        size: 38.sp,
                      ),
                      onPressed: () {
                        if (station != null) {
                          context.read<FmRadioBloc>().add(
                                RadioStationPressed(station.id),
                              );
                        } else if (stations.isNotEmpty) {
                          context.read<FmRadioBloc>().add(
                                RadioStationPressed(stations.first.id),
                              );
                        }
                      },
                    ),
                  ),
                  // Skip Next
                  Container(
                    width: 48.r,
                    height: 48.r,
                    decoration: BoxDecoration(
                      color: colors.surfaceContainer,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: colors.outline.withValues(alpha: 0.2),
                      ),
                    ),
                    child: IconButton(
                      icon: Icon(
                        Icons.skip_next_rounded,
                        color: colors.textPrimary,
                        size: 26.sp,
                      ),
                      onPressed: () {
                        context.read<FmRadioBloc>().add(const NextStation());
                      },
                    ),
                  ),
                  IconButton(
                    icon: Icon(
                      Icons.radio_button_checked_rounded,
                      color: colors.textSecondary,
                      size: 24.sp,
                    ),
                    onPressed: () {},
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildChip(
    BuildContext context, {
    required String label,
    IconData? icon,
    required Color color,
  }) {
    final colors = context.appColors;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: colors.surfaceContainer,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: color.withValues(alpha: 0.35),
        ),
      ),
      child: Row(
        children: [
          if (icon != null) ...[
            Icon(icon, color: color, size: 12.sp),
            SizedBox(width: 4.w),
          ],
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 11.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
