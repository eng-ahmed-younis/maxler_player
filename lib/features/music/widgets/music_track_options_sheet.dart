import 'dart:io' as io;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/features/home/screens/bloc/home_bloc.dart';
import 'package:maxler_player/features/music/bloc/music_bloc.dart';
import 'package:maxler_player/features/music/bloc/music_event.dart';
import 'package:on_audio_query/on_audio_query.dart';
import 'package:share_plus/share_plus.dart';
import 'package:maxler_player/core/theme/app_font_weight.dart';

class MusicTrackOptionsSheet extends StatelessWidget {
  final LocalAudioTrack track;

  const MusicTrackOptionsSheet({super.key, required this.track});

  static Future<void> show(BuildContext context, LocalAudioTrack track) {
    return showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) => MusicTrackOptionsSheet(track: track),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Container(
      decoration: BoxDecoration(
        color: appColors.surfaceContainerLow,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
        border: Border.all(
          color: appColors.primaryGold.withValues(alpha: 0.25),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.6),
            blurRadius: 24,
            offset: const Offset(0, -6),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 20.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Drag Handle
              Center(
                child: Container(
                  width: 38.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: appColors.outline.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                ),
              ),
              SizedBox(height: 16.h),

              // 1. Track Preview Header Card
              Container(
                padding: EdgeInsets.all(12.r),
                decoration: BoxDecoration(
                  color: appColors.surfaceContainer,
                  borderRadius: BorderRadius.circular(18.r),
                  border: Border.all(
                    color: appColors.outline.withValues(alpha: 0.12),
                    width: 1,
                  ),
                ),
                child: Row(
                  children: [
                    SizedBox(
                      width: 54.r,
                      height: 54.r,
                      child: QueryArtworkWidget(
                        id: track.id,
                        type: ArtworkType.AUDIO,
                        artworkQuality: FilterQuality.high,
                        artworkBorder: BorderRadius.circular(12.r),
                        nullArtworkWidget: Container(
                          decoration: BoxDecoration(
                            color: appColors.surfaceContainerHigh,
                            borderRadius: BorderRadius.circular(12.r),
                            border: Border.all(
                              color: appColors.primaryGold.withValues(alpha: 0.3),
                              width: 1,
                            ),
                          ),
                          child: Center(
                            child: Icon(
                              Icons.music_note_rounded,
                              color: appColors.primaryGold,
                              size: 26.sp,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 14.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            track.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: appColors.textPrimary,
                              fontSize: 16.sp,
                              fontWeight: AppFontWeight.bold,
                              letterSpacing: -0.2,
                            ),
                          ),
                          SizedBox(height: 3.h),
                          Text(
                            '${track.artist} • ${track.album}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: appColors.textSecondary,
                              fontSize: 12.sp,
                              fontWeight: AppFontWeight.regular,
                            ),
                          ),
                          SizedBox(height: 6.h),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 8.w,
                              vertical: 2.h,
                            ),
                            decoration: BoxDecoration(
                              color: appColors.primaryGold.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(6.r),
                              border: Border.all(
                                color: appColors.primaryGold.withValues(alpha: 0.25),
                                width: 0.5,
                              ),
                            ),
                            child: Text(
                              '${track.fileFormat.toUpperCase()} • ${track.formattedAudioSpec} • ${track.durationFormatted}',
                              style: TextStyle(
                                color: appColors.primaryGold,
                                fontSize: 10.sp,
                                fontWeight: AppFontWeight.bold,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16.h),

              // 2. Play Track Highlight Button
              Material(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(16.r),
                child: InkWell(
                  onTap: () {
                    Navigator.pop(context);
                    context.read<MusicBloc>().add(MusicEvent.playTrack(track: track));
                    context.read<HomeBloc>().add(HomeEvent.playTrack(track: track));
                  },
                  borderRadius: BorderRadius.circular(16.r),
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
                    decoration: BoxDecoration(
                      color: appColors.primaryGold.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(16.r),
                      border: Border.all(
                        color: appColors.primaryGold.withValues(alpha: 0.35),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 38.r,
                          height: 38.r,
                          decoration: BoxDecoration(
                            color: appColors.primaryGold,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: appColors.primaryGold.withValues(alpha: 0.3),
                                blurRadius: 8,
                              ),
                            ],
                          ),
                          child: Center(
                            child: Icon(
                              Icons.play_arrow_rounded,
                              color: Colors.black,
                              size: 24.sp,
                            ),
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                context.l10n.playTrack,
                                style: TextStyle(
                                  color: appColors.primaryGold,
                                  fontSize: 15.sp,
                                  fontWeight: AppFontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 1.h),
                              Text(
                                isRtl
                                    ? 'بدء التشغيل المباشر في المشغل'
                                    : 'Start instant playback in player',
                                style: TextStyle(
                                  color: appColors.primaryGold.withValues(alpha: 0.75),
                                  fontSize: 11.sp,
                                  fontWeight: AppFontWeight.regular,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          isRtl
                              ? Icons.chevron_left_rounded
                              : Icons.chevron_right_rounded,
                          color: appColors.primaryGold,
                          size: 22.sp,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 12.h),

              // 3. Secondary Actions Card Group
              Container(
                decoration: BoxDecoration(
                  color: appColors.surfaceContainer,
                  borderRadius: BorderRadius.circular(18.r),
                  border: Border.all(
                    color: appColors.outline.withValues(alpha: 0.12),
                    width: 1,
                  ),
                ),
                child: Column(
                  children: [
                    // Share Track
                    _buildOptionTile(
                      context: context,
                      appColors: appColors,
                      icon: Icons.share_rounded,
                      iconColor: appColors.primaryGold,
                      iconBgColor: appColors.primaryGold.withValues(alpha: 0.12),
                      title: context.l10n.shareTrack,
                      subtitle: isRtl
                          ? 'إرسال الملف الصوتي عبر التطبيقات'
                          : 'Send audio file via external apps',
                      onTap: () async {
                        Navigator.pop(context);
                        try {
                          final path = track.path;
                          if (path.startsWith('http://') ||
                              path.startsWith('https://')) {
                            await SharePlus.instance
                                .share(ShareParams(uri: Uri.parse(path)));
                          } else {
                            await SharePlus.instance.share(
                              ShareParams(
                                files: [XFile(path)],
                                text: track.title,
                              ),
                            );
                          }
                        } catch (_) {}
                      },
                    ),
                    Divider(
                      color: appColors.outline.withValues(alpha: 0.08),
                      height: 1,
                      indent: 60.w,
                    ),

                    // Audio Specs & Info
                    _buildOptionTile(
                      context: context,
                      appColors: appColors,
                      icon: Icons.info_outline_rounded,
                      iconColor: appColors.textPrimary,
                      iconBgColor: appColors.surfaceContainerHigh,
                      title: context.l10n.audioFormatSpecs,
                      subtitle: '${track.fileFormat.toUpperCase()} • ${track.formattedAudioSpec}',
                      onTap: () {
                        Navigator.pop(context);
                        _showInfoDialog(context, track);
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(height: 12.h),

              // 4. Delete Action Card
              Material(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(16.r),
                child: InkWell(
                  onTap: () {
                    Navigator.pop(context);
                    _showDeleteDialog(context, track);
                  },
                  borderRadius: BorderRadius.circular(16.r),
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
                    decoration: BoxDecoration(
                      color: Colors.redAccent.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(16.r),
                      border: Border.all(
                        color: Colors.redAccent.withValues(alpha: 0.25),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 36.r,
                          height: 36.r,
                          decoration: BoxDecoration(
                            color: Colors.redAccent.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          child: Center(
                            child: Icon(
                              Icons.delete_outline_rounded,
                              color: Colors.redAccent,
                              size: 20.sp,
                            ),
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                context.l10n.deleteFromDeviceStorage,
                                style: TextStyle(
                                  color: Colors.redAccent,
                                  fontSize: 14.sp,
                                  fontWeight: AppFontWeight.semiBold,
                                ),
                              ),
                              SizedBox(height: 1.h),
                              Text(
                                isRtl
                                    ? 'حذف ملف المقطع نهائياً من الذاكرة'
                                    : 'Permanently erase track file from storage',
                                style: TextStyle(
                                  color: Colors.redAccent.withValues(alpha: 0.7),
                                  fontSize: 11.sp,
                                  fontWeight: AppFontWeight.regular,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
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

  Widget _buildOptionTile({
    required BuildContext context,
    required AppThemeColors appColors,
    required IconData icon,
    required Color iconColor,
    required Color iconBgColor,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
          child: Row(
            children: [
              Container(
                width: 36.r,
                height: 36.r,
                decoration: BoxDecoration(
                  color: iconBgColor,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Center(
                  child: Icon(
                    icon,
                    color: iconColor,
                    size: 20.sp,
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: appColors.textPrimary,
                        fontSize: 14.sp,
                        fontWeight: AppFontWeight.semiBold,
                      ),
                    ),
                    SizedBox(height: 1.h),
                    Text(
                      subtitle,
                      style: TextStyle(
                        color: appColors.textSecondary,
                        fontSize: 11.sp,
                        fontWeight: AppFontWeight.regular,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                isRtl
                    ? Icons.chevron_left_rounded
                    : Icons.chevron_right_rounded,
                color: appColors.textSecondary.withValues(alpha: 0.5),
                size: 20.sp,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showInfoDialog(BuildContext context, LocalAudioTrack track) {
    final appColors = context.appColors;
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: const Color(0xFF161512),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24.r),
            side: BorderSide(
              color: appColors.primaryGold.withValues(alpha: 0.35),
              width: 1.5,
            ),
          ),
          contentPadding: EdgeInsets.all(20.r),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Header Card with Album Artwork & Title
              Row(
                children: [
                  Container(
                    width: 52.r,
                    height: 52.r,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                        color: appColors.primaryGold.withValues(alpha: 0.4),
                        width: 1,
                      ),
                    ),
                    child: QueryArtworkWidget(
                      id: track.id,
                      type: ArtworkType.AUDIO,
                      artworkQuality: FilterQuality.high,
                      artworkBorder: BorderRadius.circular(12.r),
                      nullArtworkWidget: Container(
                        decoration: BoxDecoration(
                          color: appColors.surfaceContainer,
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Icon(
                          Icons.music_note_rounded,
                          color: appColors.primaryGold,
                          size: 26.sp,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 14.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          track.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: appColors.textPrimary,
                            fontSize: 16.sp,
                            fontWeight: AppFontWeight.extraBold,
                          ),
                        ),
                        SizedBox(height: 2.h),
                        Text(
                          track.artist,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: appColors.textSecondary,
                            fontSize: 12.sp,
                          ),
                        ),
                        SizedBox(height: 6.h),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                          decoration: BoxDecoration(
                            color: appColors.primaryGold.withValues(alpha: 0.18),
                            borderRadius: BorderRadius.circular(6.r),
                            border: Border.all(
                              color: appColors.primaryGold.withValues(alpha: 0.4),
                              width: 0.8,
                            ),
                          ),
                          child: Text(
                            '${track.fileFormat.toUpperCase()} • ${track.formattedAudioSpec}',
                            style: TextStyle(
                              color: appColors.primaryGold,
                              fontSize: 10.sp,
                              fontWeight: AppFontWeight.extraBold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              SizedBox(height: 18.h),

              // 2. Audio Specs & File Details Card
              Container(
                padding: EdgeInsets.all(14.r),
                decoration: BoxDecoration(
                  color: appColors.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(
                    color: appColors.outline.withValues(alpha: 0.12),
                  ),
                ),
                child: Column(
                  children: [
                    _infoDetailRow(appColors, isRtl ? 'الألبوم' : 'Album', track.album, Icons.album_rounded),
                    _infoDivider(appColors),
                    _infoDetailRow(appColors, isRtl ? 'المدة' : 'Duration', track.durationFormatted, Icons.timer_outlined),
                    _infoDivider(appColors),
                    _infoDetailRow(appColors, isRtl ? 'الحجم' : 'File Size', track.fileSizeFormatted, Icons.sd_storage_rounded),
                    _infoDivider(appColors),
                    _infoDetailRow(appColors, isRtl ? 'التنسيق' : 'Codec', track.fileFormat.toUpperCase(), Icons.graphic_eq_rounded),
                  ],
                ),
              ),

              SizedBox(height: 14.h),

              // 3. Storage Path Container with Copy Action Button
              Container(
                padding: EdgeInsets.all(12.r),
                decoration: BoxDecoration(
                  color: appColors.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(
                    color: appColors.outline.withValues(alpha: 0.12),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.folder_open_rounded, color: appColors.primaryGold, size: 16.sp),
                            SizedBox(width: 6.w),
                            Text(
                              isRtl ? 'مسار الملف' : 'Storage Path',
                              style: TextStyle(
                                color: appColors.textSecondary,
                                fontSize: 11.sp,
                                fontWeight: AppFontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        InkWell(
                          onTap: () {
                            Clipboard.setData(ClipboardData(text: track.path));
                            ScaffoldMessenger.of(dialogContext).showSnackBar(
                              SnackBar(
                                content: Text(
                                  isRtl
                                      ? 'تم نسخ مسار الملف للحافظة'
                                      : 'File path copied to clipboard',
                                ),
                                behavior: SnackBarBehavior.floating,
                                backgroundColor: appColors.surfaceContainerLow,
                              ),
                            );
                          },
                          borderRadius: BorderRadius.circular(6.r),
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                            child: Row(
                              children: [
                                Icon(Icons.content_copy_rounded, color: appColors.primaryGold, size: 12.sp),
                                SizedBox(width: 4.w),
                                Text(
                                  isRtl ? 'نسخ' : 'Copy',
                                  style: TextStyle(
                                    color: appColors.primaryGold,
                                    fontSize: 11.sp,
                                    fontWeight: AppFontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 6.h),
                    Text(
                      track.path,
                      style: TextStyle(
                        color: appColors.textPrimary,
                        fontSize: 11.sp,
                        height: 1.3,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),

              SizedBox(height: 18.h),

              // Close Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: appColors.primaryGold,
                    foregroundColor: Colors.black,
                    padding: EdgeInsets.symmetric(vertical: 11.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14.r),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    context.l10n.close,
                    style: TextStyle(
                      fontSize: 13.sp,
                      fontWeight: AppFontWeight.extraBold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _infoDetailRow(AppThemeColors appColors, String label, String value, IconData icon) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6.h),
      child: Row(
        children: [
          Icon(icon, color: appColors.primaryGold, size: 16.sp),
          SizedBox(width: 10.w),
          Text(
            label,
            style: TextStyle(
              color: appColors.textSecondary,
              fontSize: 12.sp,
              fontWeight: AppFontWeight.medium,
            ),
          ),
          const Spacer(),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: appColors.textPrimary,
                fontSize: 12.sp,
                fontWeight: AppFontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoDivider(AppThemeColors appColors) {
    return Divider(
      height: 1,
      thickness: 1,
      color: appColors.outline.withValues(alpha: 0.08),
    );
  }

  void _showDeleteDialog(BuildContext context, LocalAudioTrack track) {
    final appColors = context.appColors;
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: appColors.surfaceContainerLow,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24.r),
            side: BorderSide(
              color: Colors.redAccent.withValues(alpha: 0.3),
              width: 1,
            ),
          ),
          title: Row(
            children: [
              Container(
                padding: EdgeInsets.all(8.r),
                decoration: BoxDecoration(
                  color: Colors.redAccent.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.delete_forever_rounded,
                  color: Colors.redAccent,
                  size: 22.sp,
                ),
              ),
              SizedBox(width: 10.w),
              Text(
                context.l10n.deleteFromDeviceStorage,
                style: TextStyle(
                  color: appColors.textPrimary,
                  fontSize: 16.sp,
                  fontWeight: AppFontWeight.bold,
                ),
              ),
            ],
          ),
          content: Text(
            isRtl
                ? 'هل أنت أحدث من التأكد من حذف "${track.title}" نهائياً من ذاكرة الجهاز؟ لا يمكن التراجع عن هذا الإجراء.'
                : 'Are you sure you want to permanently delete "${track.title}" from your device storage? This operation cannot be undone.',
            style: TextStyle(
              color: appColors.textSecondary,
              fontSize: 13.sp,
              height: 1.4,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(
                context.l10n.cancel,
                style: TextStyle(color: appColors.textSecondary),
              ),
            ),
            TextButton(
              onPressed: () async {
                Navigator.pop(dialogContext);
                try {
                  final file = io.File(track.path);
                  if (await file.exists()) {
                    await file.delete();
                  }
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          isRtl
                              ? 'تم حذف "${track.title}"'
                              : 'Deleted "${track.title}"',
                        ),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                    context.read<MusicBloc>().add(const MusicEvent.loadMusic());
                  }
                } catch (e) {
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          isRtl
                              ? 'فشل حذف المقطع: $e'
                              : 'Failed to delete track: $e',
                        ),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  }
                }
              },
              child: Text(
                context.l10n.delete,
                style: const TextStyle(
                  color: Colors.redAccent,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
