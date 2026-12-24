import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/service/audio/api/audio_player_service.dart';
import 'package:maxler_player/core/service/media/audio_resume_store.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/widgets/audio_track_artwork.dart';
import 'package:maxler_player/core/widgets/local_video_thumbnail.dart';
import 'package:maxler_player/core/service/di/service_locator.dart';
import 'package:maxler_player/core/service/navigation/app_routes.dart';
import 'package:maxler_player/features/profile/bloc/profile_bloc.dart';
import 'package:maxler_player/features/profile/bloc/profile_event.dart';
import 'package:maxler_player/features/profile/bloc/profile_state.dart';
import 'package:maxler_player/features/home/screens/bloc/home_bloc.dart';
import 'package:maxler_player/core/theme/system/app_system_bar_style.dart';
import 'package:maxler_player/core/utils/default_values.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/features/profile/widgets/profile_header_card.dart';
import 'package:maxler_player/features/profile/widgets/select_photo_bottom_sheet.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late final ProfileBloc _profileBloc;

  @override
  void initState() {
    super.initState();
    _profileBloc = serviceLocator<ProfileBloc>()
      ..add(const ProfileEvent.loadProfile());
    _loadStorage();
  }

  void _loadStorage({bool force = false}) {
    _profileBloc.add(
      ProfileEvent.loadStorage(
        revision: context.read<HomeBloc>().state.videoLibraryRevision,
        force: force,
      ),
    );
  }

  Future<void> _showEditAliasDialog(
    BuildContext context,
    String currentAlias,
  ) async {
    final profileBloc = context.read<ProfileBloc>();

    final newAlias = await showDialog<String>(
      context: context,
      builder: (dialogContext) => _EditAliasDialog(currentAlias: currentAlias),
    );

    if (newAlias != null && newAlias.isNotEmpty && context.mounted) {
      profileBloc.add(ProfileEvent.updateLocalAlias(alias: newAlias));
    }
  }

  Future<void> _showSelectPhotoBottomSheet(
    BuildContext context,
    String? currentPhotoPath,
  ) async {
    final profileBloc = context.read<ProfileBloc>();

    final result = await SelectPhotoBottomSheet.show(
      context: context,
      currentPhotoPath: currentPhotoPath,
    );

    if (result == null || !context.mounted) return;

    if (result == SelectPhotoBottomSheet.actionCamera) {
      await _pickAndSaveImage(context, profileBloc, ImageSource.camera);
    } else if (result == SelectPhotoBottomSheet.actionGallery) {
      await _pickAndSaveImage(context, profileBloc, ImageSource.gallery);
    } else {
      profileBloc.add(
        ProfileEvent.updateUserPhoto(
          photoPath: result.isNotEmpty ? result : null,
        ),
      );
    }
  }

  Future<void> _pickAndSaveImage(
    BuildContext context,
    ProfileBloc profileBloc,
    ImageSource source,
  ) async {
    try {
      final picker = ImagePicker();
      final xFile = await picker.pickImage(
        source: source,
        maxWidth: 512,
        maxHeight: 512,
        imageQuality: 85,
      );

      if (xFile != null && context.mounted) {
        profileBloc.add(
          ProfileEvent.updateUserPhoto(photoPath: xFile.path, fromPicker: true),
        );
      }
    } catch (e) {
      debugPrint('Error picking image: $e');
      if (context.mounted) {
        final isChannelError =
            e.toString().contains('channel-error') ||
            e.toString().contains('Unable to establish connection');

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              isChannelError
                  ? context.currentLocalizations.cameraPluginError
                  : (source == ImageSource.camera
                        ? context.currentLocalizations.cameraAccessFailed(
                            e.toString(),
                          )
                        : context.currentLocalizations.galleryAccessFailed(
                            e.toString(),
                          )),
            ),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<HomeBloc, HomeState>(
      listenWhen: (previous, current) =>
          previous.videoLibraryRevision != current.videoLibraryRevision,
      listener: (_, _) => _loadStorage(),
      child: BlocProvider.value(
        value: _profileBloc,
        child: BlocConsumer<ProfileBloc, ProfileState>(
          listenWhen: (previous, current) =>
              previous.noticeId != current.noticeId,
          listener: (context, state) {
            final l10n = context.currentLocalizations;
            final message = switch (state.notice) {
              ProfileNotice.aliasSaved => l10n.updatedAliasMsg(state.userAlias),
              ProfileNotice.photoSaved => l10n.profilePhotoSaved,
              ProfileNotice.saveFailed => l10n.profileSaveFailed,
              null => null,
            };
            if (message != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(message),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            }
          },
          builder: (context, state) {
            final appColors = context.appColors;
            final l10n = context.currentLocalizations;
            return AnnotatedRegion<SystemUiOverlayStyle>(
              value: AppSystemBarStyle.styleFor(context),
              child: Scaffold(
                backgroundColor: appColors.surface,
                appBar: AppBar(
                  backgroundColor: Colors.transparent,
                  elevation: 0,
                  leading: IconButton(
                    icon: Icon(
                      Icons.arrow_back_rounded,
                      color: appColors.textPrimary,
                    ),
                    onPressed: () => context.pop(),
                  ),
                  title: Text(
                    l10n.profileTitle,
                    style: TextStyle(
                      color: appColors.textPrimary,
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                body: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 12.h,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // User Avatar & Header Card
                      ProfileHeaderCard(
                        userAlias: state.userAlias.isEmpty
                            ? l10n.profileLocalUser
                            : state.userAlias,
                        userPhotoPath: state.userPhotoPath,
                        onEditAliasPressed: () =>
                            _showEditAliasDialog(context, state.userAlias),
                        onEditPhotoPressed: () => _showSelectPhotoBottomSheet(
                          context,
                          state.userPhotoPath,
                        ),
                      ),
                      SizedBox(height: 24.h),

                      _buildStorageCard(context, state),
                      SizedBox(height: 16.h),
                      const _ContinuePlaybackSection(),

                      // Listening & Viewing History Card
                      InkWell(
                        onTap: () async {
                          await context.push(AppRoutes.history);
                          if (context.mounted) {
                            context.read<HomeBloc>().add(
                              const RefreshRecentMediaEvent(),
                            );
                          }
                        },
                        borderRadius: BorderRadius.circular(16.r),
                        child: Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(16.r),
                          decoration: BoxDecoration(
                            color: appColors.surfaceContainerLow.withValues(
                              alpha: 0.35,
                            ),
                            borderRadius: BorderRadius.circular(16.r),
                            border: Border.all(
                              color: appColors.outline.withValues(alpha: 0.12),
                            ),
                          ),
                          child: Row(
                            children: [
                              Container(
                                padding: EdgeInsets.all(10.r),
                                decoration: BoxDecoration(
                                  color: appColors.primaryGold.withValues(
                                    alpha: 0.15,
                                  ),
                                  borderRadius: BorderRadius.circular(12.r),
                                ),
                                child: Icon(
                                  Icons.history_rounded,
                                  color: appColors.primaryGold,
                                  size: 22.sp,
                                ),
                              ),
                              SizedBox(width: 14.w),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      l10n.historyTitle,
                                      style: TextStyle(
                                        color: appColors.textPrimary,
                                        fontSize: 15.sp,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    SizedBox(height: 2.h),
                                    Text(
                                      l10n.historySubtitle,
                                      style: TextStyle(
                                        color: appColors.textSecondary,
                                        fontSize: 12.sp,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Icon(
                                Directionality.of(context) == TextDirection.rtl
                                    ? Icons.chevron_left_rounded
                                    : Icons.chevron_right_rounded,
                                color: appColors.textSecondary,
                                size: 22.sp,
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 16.h),

                      SizedBox(height: 32.h),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildStorageCard(BuildContext context, ProfileState state) {
    final colors = context.appColors;
    final l10n = context.currentLocalizations;
    final disk = state.diskUsage;
    final library = state.libraryUsage;
    final usedFraction = disk == null ? null : 1 - disk.freeGb / disk.totalGb;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: colors.outline.withValues(alpha: 0.12)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.deviceStorageLabel,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          SizedBox(height: 8.h),
          if (disk != null && usedFraction != null) ...[
            LinearProgressIndicator(
              value: usedFraction,
              color: colors.primaryGold,
            ),
            SizedBox(height: 8.h),
            Text(
              l10n.profileFreeOfTotal(
                disk.freeGb.toStringAsFixed(1),
                disk.totalGb.toStringAsFixed(1),
              ),
            ),
          ] else if (!state.isLoadingStorage)
            Text(l10n.profileStorageUnavailable),
          SizedBox(height: 16.h),
          Text(
            l10n.profileIndexedMedia,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          SizedBox(height: 8.h),
          if (library != null)
            Row(
              children: [
                Expanded(
                  child: _buildStorageStatPill(
                    appColors: colors,
                    dotColor: colors.primaryGold,
                    label: l10n.musicLabel,
                    gbText: l10n.profileGigabytes(
                      library.audioGb.toStringAsFixed(2),
                    ),
                    countText: l10n.tracksCount(library.audioCount.toString()),
                  ),
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: _buildStorageStatPill(
                    appColors: colors,
                    dotColor: colors.primaryGold,
                    label: l10n.videoLabel,
                    gbText: l10n.profileGigabytes(
                      library.videoGb.toStringAsFixed(2),
                    ),
                    countText: l10n.filesCount(library.videoCount.toString()),
                  ),
                ),
              ],
            )
          else if (!state.isLoadingStorage)
            Text(l10n.profileMediaSummaryUnavailable),
          if (state.isLoadingStorage) ...[
            SizedBox(height: 8.h),
            LinearProgressIndicator(color: colors.primaryGold),
          ] else if (disk == null || library == null)
            TextButton(
              onPressed: () => _loadStorage(force: true),
              child: Text(l10n.retry),
            ),
        ],
      ),
    );
  }

  Widget _buildStorageStatPill({
    required AppThemeColors appColors,
    required Color dotColor,
    required String label,
    required String gbText,
    required String countText,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: appColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: appColors.outline.withValues(alpha: 0.12)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 7.r,
                height: 7.r,
                decoration: BoxDecoration(
                  color: dotColor,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 6.w),
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    color: appColors.textSecondary,
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          SizedBox(height: 4.h),
          Text(
            gbText,
            style: TextStyle(
              color: appColors.textPrimary,
              fontSize: 13.sp,
              fontWeight: FontWeight.w800,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: 2.h),
          Text(
            countText,
            style: TextStyle(color: appColors.textSecondary, fontSize: 10.sp),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _ContinuePlaybackSection extends StatefulWidget {
  const _ContinuePlaybackSection();

  @override
  State<_ContinuePlaybackSection> createState() => _ContinuePlaybackSectionState();
}

class _ContinuePlaybackSectionState extends State<_ContinuePlaybackSection> {
  final Future<AudioResumeEntry?> _savedPlayback = AudioResumeStore.read();

  @override
  Widget build(BuildContext context) {
    final video = context.select(
      (HomeBloc bloc) => bloc.state.recentVideos.firstOrNull,
    );
    final audioPlayer = serviceLocator<AudioPlayerService>();
    final l10n = context.currentLocalizations;
    final artworkSize = 48.r;

    // Prefer the live session. After a cold start, use the saved local source.
    return FutureBuilder<AudioResumeEntry?>(
      future: _savedPlayback,
      builder: (context, saved) => StreamBuilder<LocalAudioTrack>(
      stream: audioPlayer.trackStream,
      builder: (context, _) {
        final resume = saved.data;
        final audio = audioPlayer.currentTrack ?? resume?.track;
        if (audio == null && video == null) return const SizedBox.shrink();

        return Column(
          children: [
            if (audio != null)
              _resumeTile(
                context,
                artwork: AudioTrackArtwork(
                  track: audio,
                  size: artworkSize,
                  placeholder: _artworkPlaceholder(
                    context,
                    Icons.headphones_rounded,
                  ),
                ),
                label: l10n.profileContinueListening,
                mediaTitle: audio.displayTitle(context),
                onTap: () {
                  final home = context.read<HomeBloc>();
                  if (audioPlayer.currentTrack == null && resume != null) {
                    home.add(HomeEvent.playTrack(
                      track: resume.track,
                      initialPosition: resume.position,
                    ));
                  } else if (!audioPlayer.isPlaying) {
                    home.add(const TogglePlayPauseEvent());
                  }
                  context.push(AppRoutes.player);
                },
              ),
            if (video != null)
              _resumeTile(
                context,
                artwork: LocalVideoThumbnail(
                  video: video,
                  placeholder: _artworkPlaceholder(
                    context,
                    Icons.videocam_outlined,
                  ),
                ),
                label: l10n.continueWatching,
                mediaTitle: video.title,
                onTap: () => context.push(AppRoutes.videoPlayer, extra: video),
              ),
          ],
        );
      },
      ),
    );
  }

  Widget _artworkPlaceholder(BuildContext context, IconData icon) {
    final colors = context.appColors;
    return ColoredBox(
      color: colors.primaryGold.withValues(alpha: 0.12),
      child: Center(child: Icon(icon, color: colors.primaryGold)),
    );
  }

  Widget _resumeTile(
    BuildContext context, {
    required Widget artwork,
    required String label,
    required String mediaTitle,
    required VoidCallback onTap,
  }) {
    final colors = context.appColors;
    final radius = BorderRadius.circular(16.r);

    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Material(
        color: colors.surfaceContainerLow.withValues(alpha: 0.35),
        borderRadius: radius,
        child: ListTile(
          shape: RoundedRectangleBorder(borderRadius: radius),
          leading: ClipRRect(
            borderRadius: BorderRadius.circular(8.r),
            child: SizedBox.square(dimension: 48.r, child: artwork),
          ),
          title: Text(label),
          subtitle: Text(
            mediaTitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          trailing: Transform.flip(
            flipX: Directionality.of(context) == TextDirection.rtl,
            child: const Icon(Icons.play_arrow_rounded),
          ),
          onTap: onTap,
        ),
      ),
    );
  }
}

class _EditAliasDialog extends StatefulWidget {
  final String currentAlias;

  const _EditAliasDialog({required this.currentAlias});

  @override
  State<_EditAliasDialog> createState() => _EditAliasDialogState();
}

class _EditAliasDialogState extends State<_EditAliasDialog> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.currentAlias);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final l10n = context.currentLocalizations;

    return AlertDialog(
      backgroundColor: appColors.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.r),
        side: BorderSide(color: appColors.primaryGold.withValues(alpha: 0.25)),
      ),
      title: Text(
        l10n.editLocalAlias,
        style: TextStyle(
          color: appColors.textPrimary,
          fontSize: 18.sp,
          fontWeight: FontWeight.w700,
        ),
      ),
      content: TextField(
        controller: _controller,
        autofocus: true,
        textInputAction: TextInputAction.done,
        onSubmitted: (val) {
          final text = val.trim();
          if (text.isNotEmpty) {
            Navigator.of(context).pop(text);
          } else {
            Navigator.of(context).pop();
          }
        },
        cursorColor: appColors.primaryGold,
        style: TextStyle(color: appColors.textPrimary, fontSize: 15.sp),
        decoration: InputDecoration(
          hintText: l10n.editLocalAliasHint,
          hintStyle: TextStyle(color: appColors.textSecondary),
          enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(
              color: appColors.outline.withValues(alpha: 0.3),
            ),
          ),
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: appColors.primaryGold),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(
            l10n.cancel,
            style: TextStyle(color: appColors.textSecondary),
          ),
        ),
        ElevatedButton(
          onPressed: () {
            final text = _controller.text.trim();
            if (text.isNotEmpty) {
              Navigator.of(context).pop(text);
            } else {
              Navigator.of(context).pop();
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: appColors.primaryGold,
            foregroundColor: Colors.black,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.r),
            ),
          ),
          child: Text(l10n.save),
        ),
      ],
    );
  }
}
