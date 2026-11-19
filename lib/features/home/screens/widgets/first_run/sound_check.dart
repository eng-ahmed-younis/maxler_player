import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/core/widgets/animated_equalizer_bars.dart';
import 'package:maxler_player/core/widgets/bouncy_pressable.dart';
import 'package:maxler_player/core/widgets/pulsing_glow_container.dart';
import 'package:maxler_player/features/home/screens/bloc/home_bloc.dart';

class SoundCheckCard extends StatelessWidget {
  const SoundCheckCard({super.key});

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      child: PulsingGlowContainer(
        glowColor: appColors.primaryGold,
        maxBlurRadius: 12.0,
        borderRadius: BorderRadius.circular(18.r),
        child: Container(
          padding: EdgeInsets.all(20.r),
          decoration: BoxDecoration(
            color: appColors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(18.r),
            border: Border.all(
              color: appColors.outline.withValues(alpha: 0.12),
              width: 1,
            ),
          ),
          child: Column(
            children: [
              Container(
                width: 50.r,
                height: 50.r,
                decoration: BoxDecoration(
                  color: appColors.surfaceContainer,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: appColors.primaryGold.withValues(alpha: 0.3),
                    width: 1,
                  ),
                ),
                child: Center(
                  child: AnimatedEqualizerBars(
                    isPlaying: true,
                    color: appColors.primaryGold,
                    height: 20.h,
                    barCount: 4,
                  ),
                ),
              ),
              SizedBox(height: 12.h),
              Text(
                context.currentLocalizations.noTracksStoredYet,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: appColors.textPrimary,
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.3,
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                context.currentLocalizations.acousticTestDesc,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: appColors.textSecondary,
                  fontSize: 14.sp,
                  height: 1.4,
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(height: 18.h),
              BouncyPressable(
                onTap: () {
                  const testToneTrack = LocalAudioTrack(
                    id: 999,
                    title: '1kHz Acoustic Frequency Test Tone',
                    artist: 'Maxler Acoustic Engine',
                    album: 'Acoustic DAC Test',
                    durationMs: 4000,
                    path: '',
                    fileSize: 352844,
                    fileFormat: 'wav',
                    bitrate: 1411000,
                    sampleRate: 44100,
                  );
                  context.read<HomeBloc>().add(
                        const HomeEvent.playTrack(track: testToneTrack),
                      );
                },
                child: Container(
                  height: 48.h,
                  decoration: BoxDecoration(
                    color: appColors.surfaceContainer,
                    borderRadius: BorderRadius.circular(20.r),
                    border: Border.all(
                      color: appColors.primaryGold.withValues(alpha: 0.5),
                      width: 1,
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: Center(
                      child: Text(
                        context.currentLocalizations.runNoiseTest,
                        style: TextStyle(
                          color: appColors.primaryGold,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

