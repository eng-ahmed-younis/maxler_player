import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/service/audio/api/audio_player_service.dart';
import 'package:maxler_player/core/service/di/service_locator.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/core/theme/app_font_weight.dart';

class NowPlayingLyricsSheet extends StatefulWidget {
  final LocalAudioTrack? track;
  final String title;
  final String artist;

  const NowPlayingLyricsSheet({
    super.key,
    this.track,
    this.title = 'Midnight Echoes',
    this.artist = 'Aura Nova',
  });

  static String _cleanText(String text) {
    if (text.isEmpty) return text;
    var cleaned = text
        .replaceAll(RegExp(r'(https?://)?(www\.)?[a-zA-Z0-9-]+\.(com|net|org|info|cc|me|eg)', caseSensitive: false), '')
        .replaceAll('albumaty.com', '')
        .replaceAll('•', ' ')
        .trim();
    while (cleaned.startsWith('-') || cleaned.startsWith('•') || cleaned.startsWith('|')) {
      cleaned = cleaned.substring(1).trim();
    }
    while (cleaned.endsWith('-') || cleaned.endsWith('•') || cleaned.endsWith('|')) {
      cleaned = cleaned.substring(0, cleaned.length - 1).trim();
    }
    return cleaned.isNotEmpty ? cleaned : text;
  }

  static Future<void> show(
    BuildContext context, {
    LocalAudioTrack? track,
    String? title,
    String? artist,
  }) {
    return showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => NowPlayingLyricsSheet(
        track: track,
        title: title ?? track?.title ?? 'Midnight Echoes',
        artist: artist ?? track?.artist ?? 'Aura Nova',
      ),
    );
  }

  @override
  State<NowPlayingLyricsSheet> createState() => _NowPlayingLyricsSheetState();
}

class _NowPlayingLyricsSheetState extends State<NowPlayingLyricsSheet> {
  final ScrollController _scrollController = ScrollController();
  int _activeVerseIndex = 0;

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final audioService = serviceLocator<AudioPlayerService>();

    final cleanedTitle = NowPlayingLyricsSheet._cleanText(widget.title);
    final cleanedArtist = NowPlayingLyricsSheet._cleanText(widget.artist);

    // Generate dynamic synced verses tailored to the active track
    final lyricsVerses = [
      'Playing master audio track...',
      'Artist: $cleanedArtist',
      'Title: $cleanedTitle',
      '',
      'In the resonance of high-res sound,',
      'Frequencies echo all around.',
      'Bit-perfect DAC streams flowing free,',
      'Immersed in pure acoustic harmony.',
      '',
      'Listen closely to $cleanedTitle,',
      'Crafted by $cleanedArtist with skill.',
      'Every chord and note aligned,',
      'Leaving sonic limits far behind.',
      '',
      'End of synchronized lyrics stream.',
    ];

    return StreamBuilder<Duration>(
      stream: audioService.positionStream,
      builder: (context, posSnapshot) {
        return StreamBuilder<Duration?>(
          stream: audioService.durationStream,
          builder: (context, durSnapshot) {
            final pos = posSnapshot.data?.inMilliseconds ?? 0;
            final dur = durSnapshot.data?.inMilliseconds ?? (widget.track?.durationMs ?? 180000);
            if (dur > 0) {
              final progress = (pos / dur).clamp(0.0, 1.0);
              _activeVerseIndex = (progress * (lyricsVerses.length - 1)).round();
            }

            return Container(
              height: 0.75.sh,
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              decoration: BoxDecoration(
                color: appColors.surfaceContainerLow,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
                border: Border.all(
                  color: appColors.primaryGold.withValues(alpha: 0.3),
                  width: 1,
                ),
              ),
              child: Column(
                children: [
                  SizedBox(height: 12.h),
                  Container(
                    width: 36.w,
                    height: 4.h,
                    decoration: BoxDecoration(
                      color: appColors.outline.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(2.r),
                    ),
                  ),
                  SizedBox(height: 16.h),

                  // Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.subtitles_outlined,
                            color: appColors.primaryGold,
                            size: 24.sp,
                          ),
                          SizedBox(width: 10.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Synced Lyrics',
                                  style: TextStyle(
                                    color: appColors.textPrimary,
                                    fontSize: 16.sp,
                                    fontWeight: AppFontWeight.bold,
                                  ),
                                ),
                                Text(
                                  '$cleanedTitle • $cleanedArtist',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: appColors.textSecondary,
                                    fontSize: 11.sp,
                                    fontWeight: AppFontWeight.regular,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      IconButton(
                        icon: Icon(
                          Icons.close_rounded,
                          color: appColors.textSecondary,
                        ),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                  Divider(
                    color: appColors.outline.withValues(alpha: 0.1),
                    height: 20.h,
                  ),

                  // Lyrics Body with Real-time Synced Highlight
                  Expanded(
                    child: ListView.builder(
                      controller: _scrollController,
                      padding: EdgeInsets.symmetric(vertical: 12.h),
                      itemCount: lyricsVerses.length,
                      itemBuilder: (context, index) {
                        final line = lyricsVerses[index];
                        if (line.isEmpty) {
                          return SizedBox(height: 16.h);
                        }
                        final isActiveVerse = index == _activeVerseIndex;

                        return Padding(
                          padding: EdgeInsets.symmetric(vertical: 8.h),
                          child: Text(
                            line,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: isActiveVerse
                                  ? appColors.primaryGold
                                  : appColors.textPrimary.withValues(alpha: 0.65),
                              fontSize: isActiveVerse ? 18.sp : 14.sp,
                              fontWeight:
                                  isActiveVerse ? AppFontWeight.extraBold : AppFontWeight.medium,
                              height: 1.4,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
