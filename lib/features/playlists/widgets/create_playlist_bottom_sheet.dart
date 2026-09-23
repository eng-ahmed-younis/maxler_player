import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/core/theme/app_font_weight.dart';

class CreatePlaylistResult {
  final String name;
  final String formatTag;

  const CreatePlaylistResult({
    required this.name,
    required this.formatTag,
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

class _CreatePlaylistBottomSheetState extends State<CreatePlaylistBottomSheet> {
  late final TextEditingController _nameController;
  String _selectedFormatTag = 'FLAC';

  final List<String> _formatTags = ['FLAC', '24-BIT', 'DSD', '4K HDR', 'LOCAL', 'ALAC'];

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: 'My Custom Playlist');
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.only(bottom: bottomInset),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF161512),
          borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
          border: Border.all(
            color: appColors.primaryGold.withValues(alpha: 0.25),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.6),
              blurRadius: 24,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 20.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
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
                  children: [
                    Container(
                      padding: EdgeInsets.all(8.r),
                      decoration: BoxDecoration(
                        color: appColors.primaryGold.withValues(alpha: 0.15),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.playlist_add_rounded,
                        color: appColors.primaryGold,
                        size: 22.sp,
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Text(
                      context.l10n.newPlaylist,
                      style: TextStyle(
                        color: appColors.textPrimary,
                        fontSize: 18.sp,
                        fontWeight: AppFontWeight.extraBold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20.h),

                // Playlist Name Input Label
                Text(
                  'Playlist Name',
                  style: TextStyle(
                    color: appColors.textSecondary,
                    fontSize: 12.sp,
                    fontWeight: AppFontWeight.bold,
                  ),
                ),
                SizedBox(height: 8.h),

                // Playlist Name TextField
                TextField(
                  controller: _nameController,
                  style: TextStyle(
                    color: appColors.textPrimary,
                    fontSize: 14.sp,
                    fontWeight: AppFontWeight.semiBold,
                  ),
                  cursorColor: appColors.primaryGold,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: appColors.surfaceContainerLow,
                    hintText: 'Enter playlist title...',
                    hintStyle: TextStyle(
                      color: appColors.textSecondary.withValues(alpha: 0.5),
                    ),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 14.h,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.r),
                      borderSide: BorderSide(
                        color: appColors.outline.withValues(alpha: 0.2),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.r),
                      borderSide: BorderSide(
                        color: appColors.primaryGold,
                        width: 1.5,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20.h),

                // Audio Format Tag Label
                Text(
                  'Format Tag / Quality Badge',
                  style: TextStyle(
                    color: appColors.textSecondary,
                    fontSize: 12.sp,
                    fontWeight: AppFontWeight.bold,
                  ),
                ),
                SizedBox(height: 10.h),

                // Format Tags Chips
                Wrap(
                  spacing: 8.w,
                  runSpacing: 8.h,
                  children: _formatTags.map((tag) {
                    final isSelected = _selectedFormatTag == tag;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedFormatTag = tag;
                        });
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 14.w,
                          vertical: 8.h,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? appColors.primaryGold.withValues(alpha: 0.2)
                              : appColors.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(10.r),
                          border: Border.all(
                            color: isSelected
                                ? appColors.primaryGold
                                : appColors.outline.withValues(alpha: 0.2),
                            width: isSelected ? 1.5 : 1,
                          ),
                        ),
                        child: Text(
                          tag,
                          style: TextStyle(
                            color: isSelected
                                ? appColors.primaryGold
                                : appColors.textSecondary,
                            fontSize: 11.sp,
                            fontWeight: AppFontWeight.bold,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
                SizedBox(height: 28.h),

                // Action Buttons (Cancel & Create)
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
                          'Cancel',
                          style: TextStyle(
                            color: appColors.textSecondary,
                            fontSize: 14.sp,
                            fontWeight: AppFontWeight.bold,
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
                              name: name.isEmpty ? 'New Custom Playlist' : name,
                              formatTag: _selectedFormatTag,
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: appColors.primaryGold,
                          foregroundColor: Colors.black,
                          padding: EdgeInsets.symmetric(vertical: 14.h),
                          elevation: 4,
                          shadowColor: appColors.primaryGold.withValues(alpha: 0.4),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14.r),
                          ),
                        ),
                        child: Text(
                          'Create Playlist',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 14.sp,
                            fontWeight: AppFontWeight.extraBold,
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
