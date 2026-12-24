import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/service/audio/api/audio_player_service.dart';
import 'package:maxler_player/core/service/di/service_locator.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/core/widgets/animated_equalizer_bars.dart';
import 'package:maxler_player/core/widgets/bouncy_pressable.dart';
import 'package:maxler_player/core/widgets/pulsing_glow_container.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/domain/model/online_track.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/presentation/widgets/online_track_player_sheet.dart';

extension _OnlineTrackToLocalTrack on OnlineTrack {
  LocalAudioTrack toLocalAudioTrack() {
    return LocalAudioTrack(
      id: id.hashCode,
      title: title,
      artist: artistName,
      album: genre ?? 'Online Music',
      durationMs: durationMs,
      path: streamUrl,
      fileSize: 0,
      fileFormat: 'mp3',
      albumArtUri: artworkUrl,
    );
  }
}

class PlayUrlBottomSheet extends StatefulWidget {
  const PlayUrlBottomSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const PlayUrlBottomSheet(),
    );
  }

  @override
  State<PlayUrlBottomSheet> createState() => _PlayUrlBottomSheetState();
}

class _PlayUrlBottomSheetState extends State<PlayUrlBottomSheet>
    with SingleTickerProviderStateMixin {
  final _urlController = TextEditingController();
  final _titleController = TextEditingController();
  late final AnimationController _animController;
  late final Animation<double> _fadeAnim;
  late final Animation<Offset> _slideAnim;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _fadeAnim = CurvedAnimation(parent: _animController, curve: Curves.easeOut);
    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.1),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _animController, curve: Curves.easeOutCubic));

    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    _urlController.dispose();
    _titleController.dispose();
    super.dispose();
  }

  Future<void> _pasteClipboard() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    if (data?.text != null && data!.text!.isNotEmpty) {
      setState(() {
        _urlController.text = data.text!;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).clearSnackBars();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(context.currentLocalizations.urlPastedSuccess),
            duration: const Duration(seconds: 1),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  Future<void> _handlePlay(BuildContext context) async {
    final url = _urlController.text.trim();
    if (url.isEmpty) return;

    if (url.contains('soundcloud.com') || url.contains('on.soundcloud.com')) {
      ScaffoldMessenger.of(context).clearSnackBars();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.currentLocalizations.soundcloudPageUrlNotice,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5),
              ),
              const SizedBox(height: 4),
              Text(
                context.currentLocalizations.directStreamAdvice,
                style: const TextStyle(fontSize: 12),
              ),
            ],
          ),
          backgroundColor: context.appColors.surfaceContainerLow,
          duration: const Duration(seconds: 4),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    final title = _titleController.text.trim().isNotEmpty
        ? _titleController.text.trim()
        : context.currentLocalizations.externalDirectStream;

    const defaultArtwork = 'https://images.unsplash.com/photo-1511671782779-c97d3d27a1d4?w=500&q=80';

    final track = OnlineTrack(
      id: 'custom_${DateTime.now().millisecondsSinceEpoch}',
      title: title,
      artistName: context.currentLocalizations.externalStreamLabel,
      durationMs: 0,
      streamUrl: url,
      artworkUrl: defaultArtwork,
    );

    final audioPlayerService = serviceLocator<AudioPlayerService>();
    try {
      await audioPlayerService.playTrack(track.toLocalAudioTrack());
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.currentLocalizations.unableToPlayAudio)),
        );
      }
      return;
    }
    if (!context.mounted) return;

    Navigator.of(context).pop();
    OnlineTrackPlayerSheet.show(context, track);
  }

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final l10n = context.currentLocalizations;

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: FadeTransition(
        opacity: _fadeAnim,
        child: SlideTransition(
          position: _slideAnim,
          child: Container(
            padding: EdgeInsets.fromLTRB(24.w, 18.h, 24.w, 36.h),
            decoration: BoxDecoration(
              color: appColors.surfaceContainerLow,
              borderRadius: BorderRadius.vertical(top: Radius.circular(32.r)),
              border: Border.all(
                color: appColors.primaryGold.withValues(alpha: 0.4),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.6),
                  blurRadius: 36,
                  spreadRadius: 4,
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Handle Bar
                Center(
                  child: Container(
                    width: 48.w,
                    height: 5.h,
                    decoration: BoxDecoration(
                      color: appColors.outline.withValues(alpha: 0.4),
                      borderRadius: BorderRadius.circular(3.r),
                    ),
                  ),
                ),
                SizedBox(height: 20.h),

                // Header Center Glowing Badge with Live Equalizer
                Center(
                  child: PulsingGlowContainer(
                    glowColor: appColors.primaryGold,
                    maxBlurRadius: 18.0,
                    borderRadius: BorderRadius.circular(100.r),
                    child: Container(
                      width: 68.r,
                      height: 68.r,
                      decoration: BoxDecoration(
                        color: appColors.primaryGold.withValues(alpha: 0.15),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: appColors.primaryGold.withValues(alpha: 0.4),
                          width: 1.5,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.add_link_rounded,
                            color: appColors.primaryGold,
                            size: 28.sp,
                          ),
                          SizedBox(height: 2.h),
                          AnimatedEqualizerBars(
                            isPlaying: true,
                            color: appColors.primaryGold,
                            height: 10.h,
                            barCount: 5,
                            barWidth: 2.w,
                            spacing: 1.5.w,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 16.h),

                // Dialog Title
                Center(
                  child: Text(
                    l10n.pasteAudioUrlTitle,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: appColors.textPrimary,
                      fontSize: 21.sp,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -0.3,
                    ),
                  ),
                ),
                SizedBox(height: 6.h),
                Center(
                  child: Text(
                    context.currentLocalizations.supportsDirectAudioLinks,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: appColors.textSecondary,
                      fontSize: 12.5.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                SizedBox(height: 20.h),

                // URL TextField
                Container(
                  decoration: BoxDecoration(
                    color: appColors.surfaceContainer,
                    borderRadius: BorderRadius.circular(18.r),
                    border: Border.all(
                      color: appColors.primaryGold.withValues(alpha: 0.3),
                      width: 1.2,
                    ),
                  ),
                  child: TextField(
                    controller: _urlController,
                    style: TextStyle(
                      color: appColors.textPrimary,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                    ),
                    onChanged: (_) => setState(() {}),
                    decoration: InputDecoration(
                      hintText: l10n.pasteAudioUrlHint,
                      hintStyle: TextStyle(
                        color: appColors.textSecondary.withValues(alpha: 0.65),
                        fontSize: 13.sp,
                      ),
                      prefixIcon: Icon(
                        Icons.link_rounded,
                        color: appColors.primaryGold,
                        size: 22.sp,
                      ),
                      suffixIcon: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (_urlController.text.isNotEmpty)
                            IconButton(
                              icon: Icon(Icons.close_rounded, color: appColors.textSecondary, size: 18.sp),
                              onPressed: () {
                                setState(() {
                                  _urlController.clear();
                                });
                              },
                            ),
                          Container(
                            margin: EdgeInsets.all(6.r),
                            decoration: BoxDecoration(
                              color: appColors.primaryGold.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            child: IconButton(
                              icon: Icon(
                                Icons.content_paste_rounded,
                                color: appColors.primaryGold,
                                size: 18.sp,
                              ),
                              onPressed: _pasteClipboard,
                              tooltip: l10n.pasteFromClipboard,
                            ),
                          ),
                        ],
                      ),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 16.h,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 14.h),

                // Optional Title TextField
                Container(
                  decoration: BoxDecoration(
                    color: appColors.surfaceContainer,
                    borderRadius: BorderRadius.circular(18.r),
                    border: Border.all(
                      color: appColors.outline.withValues(alpha: 0.2),
                    ),
                  ),
                  child: TextField(
                    controller: _titleController,
                    style: TextStyle(
                      color: appColors.textPrimary,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                    ),
                    decoration: InputDecoration(
                      hintText: context.currentLocalizations.trackNameOptionalHint,
                      hintStyle: TextStyle(
                        color: appColors.textSecondary.withValues(alpha: 0.65),
                        fontSize: 13.sp,
                      ),
                      prefixIcon: Icon(
                        Icons.title_rounded,
                        color: appColors.textSecondary,
                        size: 22.sp,
                      ),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 16.h,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 28.h),

                // Action Buttons Row
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.of(context).pop(),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: appColors.textPrimary,
                          side: BorderSide(
                            color: appColors.outline.withValues(alpha: 0.3),
                            width: 1,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16.r),
                          ),
                          padding: EdgeInsets.symmetric(vertical: 15.h),
                        ),
                        child: Text(
                          context.currentLocalizations.cancel,
                          style: TextStyle(
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 14.w),
                    Expanded(
                      flex: 2,
                      child: BouncyPressable(
                        onTap: () => _handlePlay(context),
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: 15.h),
                          decoration: BoxDecoration(
                            color: appColors.primaryGold,
                            borderRadius: BorderRadius.circular(16.r),
                            boxShadow: [
                              BoxShadow(
                                color: appColors.primaryGold.withValues(alpha: 0.4),
                                blurRadius: 16,
                                spreadRadius: 1,
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.play_arrow_rounded, color: Colors.black, size: 22.sp),
                              SizedBox(width: 6.w),
                              Text(
                                l10n.playUrlAction,
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 15.5.sp,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
