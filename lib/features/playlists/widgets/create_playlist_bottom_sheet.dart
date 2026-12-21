import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/features/home/screens/bloc/home_bloc.dart';

class CreatePlaylistResult {
  final String name;
  final List<LocalAudioTrack> selectedTracks;

  const CreatePlaylistResult({
    required this.name,
    required this.selectedTracks,
  });
}

class CreatePlaylistBottomSheet extends StatefulWidget {
  const CreatePlaylistBottomSheet({super.key});

  static Future<CreatePlaylistResult?> show({
    required BuildContext context,
  }) {
    return showModalBottomSheet<CreatePlaylistResult>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      enableDrag: true,
      isDismissible: true,
      useSafeArea: true,
      builder: (context) => const CreatePlaylistBottomSheet(),
    );
  }

  @override
  State<CreatePlaylistBottomSheet> createState() =>
      _CreatePlaylistBottomSheetState();
}

class _CreatePlaylistBottomSheetState
    extends State<CreatePlaylistBottomSheet> {
  late final TextEditingController _nameController;
  String _searchQuery = '';
  final Set<LocalAudioTrack> _selectedTracks = {};

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    final homeState = context.read<HomeBloc>().state;
    final availableTracks = homeState.audioTracks;

    final filteredTracks = _searchQuery.isEmpty
        ? availableTracks
        : availableTracks.where((t) {
            final query = _searchQuery.toLowerCase();
            return t.title.toLowerCase().contains(query) ||
                t.artist.toLowerCase().contains(query);
          }).toList();

    return Padding(
      padding: EdgeInsets.only(bottom: bottomInset),
      child: Container(
        height: 0.85.sh,
        decoration: BoxDecoration(
          color: appColors.surfaceContainerLow,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
          border: Border.all(
            color: appColors.primaryGold.withValues(alpha: 0.3),
            width: 1.2,
          ),
          boxShadow: [
            BoxShadow(
              color: appColors.primaryGold.withValues(alpha: 0.15),
              blurRadius: 28,
              offset: const Offset(0, -6),
            ),
          ],
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 20.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Smooth Drag Handle Bar
                Center(
                  child: Container(
                    width: 38.w,
                    height: 4.h,
                    decoration: BoxDecoration(
                      color: appColors.outline.withValues(alpha: 0.35),
                      borderRadius: BorderRadius.circular(2.r),
                    ),
                  ),
                ),
                SizedBox(height: 16.h),

                // Header Title
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(10.r),
                          decoration: BoxDecoration(
                            color: appColors.primaryGold.withValues(alpha: 0.15),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: appColors.primaryGold.withValues(alpha: 0.4),
                              width: 1,
                            ),
                          ),
                          child: Icon(
                            Icons.playlist_add_rounded,
                            color: appColors.primaryGold,
                            size: 22.sp,
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Text(
                          context.currentLocalizations.newPlaylist,
                          style: TextStyle(
                            color: appColors.textPrimary,
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                    if (_selectedTracks.isNotEmpty)
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                        decoration: BoxDecoration(
                          color: appColors.primaryGold.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(
                            color: appColors.primaryGold.withValues(alpha: 0.4),
                          ),
                        ),
                        child: Text(
                          isRtl
                              ? 'تم تحديد ${_selectedTracks.length}'
                              : 'Selected (${_selectedTracks.length})',
                          style: TextStyle(
                            color: appColors.primaryGold,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                  ],
                ),
                SizedBox(height: 18.h),

                // Playlist Name Input Field
                TextField(
                  controller: _nameController,
                  autofocus: true,
                  style: TextStyle(
                    color: appColors.textPrimary,
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w600,
                  ),
                  cursorColor: appColors.primaryGold,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: appColors.surfaceContainer,
                    hintText: isRtl ? 'أدخل اسم قائمة التشغيل...' : 'Enter playlist name...',
                    hintStyle: TextStyle(
                      color: appColors.textSecondary.withValues(alpha: 0.5),
                    ),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 14.h,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14.r),
                      borderSide: BorderSide(
                        color: appColors.outline.withValues(alpha: 0.2),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14.r),
                      borderSide: BorderSide(
                        color: appColors.primaryGold,
                        width: 1.5,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 16.h),

                // Section Title: Add Songs to Playlist
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      isRtl ? 'اختر الأغاني للإضافة للقائمة:' : 'Select Audio Tracks to Add:',
                      style: TextStyle(
                        color: appColors.textSecondary,
                        fontSize: 12.5.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    if (availableTracks.isNotEmpty)
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            if (_selectedTracks.length == availableTracks.length) {
                              _selectedTracks.clear();
                            } else {
                              _selectedTracks.addAll(availableTracks);
                            }
                          });
                        },
                        child: Text(
                          _selectedTracks.length == availableTracks.length
                              ? (isRtl ? 'إلغاء التحديد' : 'Deselect All')
                              : (isRtl ? 'تحديد الكل' : 'Select All'),
                          style: TextStyle(
                            color: appColors.primaryGold,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                  ],
                ),
                SizedBox(height: 10.h),

                // Search Bar to filter available tracks
                TextField(
                  onChanged: (val) {
                    setState(() {
                      _searchQuery = val;
                    });
                  },
                  cursorColor: appColors.primaryGold,
                  style: TextStyle(
                    color: appColors.textPrimary,
                    fontSize: 13.5.sp,
                  ),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: appColors.surfaceContainer,
                    hintText: isRtl ? 'ابحث في أغاني الجهاز...' : 'Search device tracks...',
                    hintStyle: TextStyle(
                      color: appColors.textSecondary.withValues(alpha: 0.5),
                      fontSize: 12.5.sp,
                    ),
                    prefixIcon: Icon(
                      Icons.search_rounded,
                      color: appColors.textSecondary,
                      size: 18.sp,
                    ),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 14.w,
                      vertical: 10.h,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.r),
                      borderSide: BorderSide(
                        color: appColors.outline.withValues(alpha: 0.15),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.r),
                      borderSide: BorderSide(
                        color: appColors.primaryGold,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 12.h),

                // Tracks List
                Expanded(
                  child: availableTracks.isEmpty
                      ? Center(
                          child: Text(
                            isRtl ? 'لا توجد أغانٍ مفهرسة على الجهاز' : 'No tracks found on device storage',
                            style: TextStyle(
                              color: appColors.textSecondary,
                              fontSize: 13.sp,
                            ),
                          ),
                        )
                      : filteredTracks.isEmpty
                          ? Center(
                              child: Text(
                                isRtl ? 'لا توجد نتائج تطابق البحث' : 'No tracks match search',
                                style: TextStyle(
                                  color: appColors.textSecondary,
                                  fontSize: 13.sp,
                                ),
                              ),
                            )
                          : ListView.separated(
                              physics: const BouncingScrollPhysics(),
                              itemCount: filteredTracks.length,
                              separatorBuilder: (context, index) =>
                                  SizedBox(height: 8.h),
                              itemBuilder: (context, index) {
                                final track = filteredTracks[index];
                                final isSelected =
                                    _selectedTracks.contains(track);

                                return Container(
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? appColors.primaryGold
                                            .withValues(alpha: 0.12)
                                        : appColors.surfaceContainer,
                                    borderRadius: BorderRadius.circular(14.r),
                                    border: Border.all(
                                      color: isSelected
                                          ? appColors.primaryGold
                                          : appColors.outline
                                              .withValues(alpha: 0.1),
                                      width: isSelected ? 1.5 : 1,
                                    ),
                                  ),
                                  child: Material(
                                    color: Colors.transparent,
                                    borderRadius: BorderRadius.circular(14.r),
                                    child: InkWell(
                                      onTap: () {
                                        setState(() {
                                          if (isSelected) {
                                            _selectedTracks.remove(track);
                                          } else {
                                            _selectedTracks.add(track);
                                          }
                                        });
                                      },
                                      borderRadius: BorderRadius.circular(14.r),
                                      child: Padding(
                                        padding: EdgeInsets.all(12.r),
                                        child: Row(
                                          children: [
                                            // Selection Checkbox Icon
                                            Container(
                                              width: 24.r,
                                              height: 24.r,
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                color: isSelected
                                                    ? appColors.primaryGold
                                                    : Colors.transparent,
                                                border: Border.all(
                                                  color: isSelected
                                                      ? appColors.primaryGold
                                                      : appColors.textSecondary
                                                          .withValues(alpha: 0.4),
                                                  width: 1.5,
                                                ),
                                              ),
                                              child: isSelected
                                                  ? Icon(
                                                      Icons.check_rounded,
                                                      color: Colors.black,
                                                      size: 16.sp,
                                                    )
                                                  : null,
                                            ),
                                            SizedBox(width: 12.w),

                                            // Track Info
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    track.title,
                                                    maxLines: 1,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    style: TextStyle(
                                                      color: appColors.textPrimary,
                                                      fontSize: 14.sp,
                                                      fontWeight:
                                                          FontWeight.w700,
                                                    ),
                                                  ),
                                                  SizedBox(height: 2.h),
                                                  Text(
                                                    '${track.artist} • ${track.durationFormatted}',
                                                    maxLines: 1,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    style: TextStyle(
                                                      color: appColors
                                                          .textSecondary,
                                                      fontSize: 12.sp,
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
                                );
                              },
                            ),
                ),
                SizedBox(height: 16.h),

                // Action Buttons (Cancel & Create Playlist)
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        style: OutlinedButton.styleFrom(
                          padding: EdgeInsets.symmetric(vertical: 14.h),
                          side: BorderSide(
                            color: appColors.outline.withValues(alpha: 0.3),
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14.r),
                          ),
                        ),
                        child: Text(
                          isRtl ? 'إلغاء' : 'Cancel',
                          style: TextStyle(
                            color: appColors.textSecondary,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          final name = _nameController.text.trim();
                          Navigator.pop(
                            context,
                            CreatePlaylistResult(
                              name: name.isEmpty ? 'My Playlist' : name,
                              selectedTracks: _selectedTracks.toList(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: appColors.primaryGold,
                          foregroundColor: Colors.black,
                          padding: EdgeInsets.symmetric(vertical: 14.h),
                          elevation: 4,
                          shadowColor:
                              appColors.primaryGold.withValues(alpha: 0.4),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14.r),
                          ),
                        ),
                        child: Text(
                          isRtl ? 'إنشاء القائمة' : 'Create Playlist',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w800,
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
