import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';

class MainTopBar extends StatefulWidget {
  final String? title;
  final VoidCallback? onSearchPressed;
  final ValueChanged<String>? onSearchChanged;
  final VoidCallback? onFilterPressed;
  final VoidCallback? onProfilePressed;
  final ValueChanged<int>? onFilterChipSelected;

  const MainTopBar({
    super.key,
    this.title,
    this.onSearchPressed,
    this.onSearchChanged,
    this.onFilterPressed,
    this.onProfilePressed,
    this.onFilterChipSelected,
  });

  @override
  State<MainTopBar> createState() => _MainTopBarState();
}

class _MainTopBarState extends State<MainTopBar> {
  int _selectedChipIndex = 0;
  final TextEditingController _searchController = TextEditingController();
  Timer? _searchDebounceTimer;

  @override
  void dispose() {
    _searchDebounceTimer?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchInputChanged(String query) {
    setState(() {}); // Rebuild to toggle clear button visibility
    _searchDebounceTimer?.cancel();
    _searchDebounceTimer = Timer(const Duration(milliseconds: 250), () {
      widget.onSearchChanged?.call(query);
    });
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() {});
    _searchDebounceTimer?.cancel();
    widget.onSearchChanged?.call('');
  }

  String _getDynamicSearchHint(BuildContext context) {
    switch (_selectedChipIndex) {
      case 1:
        return 'Search songs, artists, albums, DSD...';
      case 2:
        return 'Search 4K movies, clips, recordings...';
      case 3:
        return 'Search local vaults, SD Card, Downloads...';
      default:
        return context.l10n.searchTracksHint;
    }
  }

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final displayTitle = widget.title ?? context.l10n.homeTitle;

    final chips = [
      context.l10n.filterAllFiles,
      context.l10n.filterAudioFlac,
      context.l10n.filterVideos,
      context.l10n.filterFolders,
    ];

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Top Row: App Emblem + Title + Profile Button
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _buildAppLogoEmblem(appColors),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      context.l10n.maxlerBrandSubtitle,
                      style: TextStyle(
                        color: appColors.primaryGold,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.2,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      displayTitle,
                      style: TextStyle(
                        color: appColors.textPrimary,
                        fontSize: 26.sp,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.5,
                      ),
                    ),
                  ],
                ),
              ),
              _buildActionButton(
                appColors: appColors,
                icon: Icons.person_outline_rounded,
                onTap: widget.onProfilePressed,
              ),
            ],
          ),
          SizedBox(height: 14.h),

          // 2. Music-Optimized Search Bar with Clear Button & Tune Filter
          Container(
            height: 56.h,
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            decoration: BoxDecoration(
              color: appColors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(
                color: _searchController.text.isNotEmpty
                    ? appColors.primaryGold.withValues(alpha: 0.6)
                    : appColors.outline.withValues(alpha: 0.15),
                width: _searchController.text.isNotEmpty ? 1.5 : 1,
              ),
              boxShadow: _searchController.text.isNotEmpty
                  ? [
                      BoxShadow(
                        color: appColors.primaryGold.withValues(alpha: 0.12),
                        blurRadius: 10,
                      )
                    ]
                  : null,
            ),
            child: Row(
              children: [
                Icon(
                  Icons.manage_search_rounded,
                  color: appColors.primaryGold,
                  size: 22.sp,
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    onTap: widget.onSearchPressed,
                    onChanged: _onSearchInputChanged,
                    cursorColor: appColors.primaryGold,
                    style: TextStyle(
                      color: appColors.textPrimary,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                    ),
                    decoration: InputDecoration(
                      filled: false,
                      fillColor: Colors.transparent,
                      hintText: _getDynamicSearchHint(context),
                      hintStyle: TextStyle(
                        color: appColors.textSecondary.withValues(alpha: 0.55),
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w400,
                      ),
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      disabledBorder: InputBorder.none,
                      focusedErrorBorder: InputBorder.none,
                      errorBorder: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                ),

                // Clear Search Query Button
                if (_searchController.text.isNotEmpty)
                  GestureDetector(
                    onTap: _clearSearch,
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 6.w),
                      child: Icon(
                        Icons.clear_rounded,
                        color: appColors.textSecondary,
                        size: 18.sp,
                      ),
                    ),
                  ),

                SizedBox(width: 6.w),

                // Sort & Filter Tune Button inside right
                GestureDetector(
                  onTap: widget.onFilterPressed,
                  child: Container(
                    width: 34.r,
                    height: 34.r,
                    decoration: BoxDecoration(
                      color: appColors.surfaceContainer,
                      borderRadius: BorderRadius.circular(10.r),
                      border: Border.all(
                        color: appColors.primaryGold.withValues(alpha: 0.35),
                        width: 1,
                      ),
                    ),
                    child: Center(
                      child: Icon(
                        Icons.tune_rounded,
                        color: appColors.primaryGold,
                        size: 18.sp,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 12.h),

          // 3. Category Filter Chips Row
          SizedBox(
            height: 36.h,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: chips.length,
              separatorBuilder: (context, index) => SizedBox(width: 8.w),
              itemBuilder: (context, index) {
                final isSelected = index == _selectedChipIndex;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedChipIndex = index;
                    });
                    widget.onFilterChipSelected?.call(index);
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 8.h,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? appColors.primaryGold
                          : appColors.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(18.r),
                      border: Border.all(
                        color: isSelected
                            ? appColors.primaryGold
                            : appColors.outline.withValues(alpha: 0.15),
                        width: 1,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        chips[index],
                        style: TextStyle(
                          color: isSelected ? Colors.black : appColors.textPrimary,
                          fontSize: 13.sp,
                          fontWeight:
                              isSelected ? FontWeight.w700 : FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppLogoEmblem(AppThemeColors appColors) {
    return Container(
      width: 44.r,
      height: 44.r,
      decoration: BoxDecoration(
        color: appColors.surfaceContainerLow,
        shape: BoxShape.circle,
        border: Border.all(
          color: appColors.primaryGold.withValues(alpha: 0.35),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: appColors.primaryGold.withValues(alpha: 0.1),
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Center(
        child: Icon(
          Icons.graphic_eq_rounded,
          color: appColors.primaryGold,
          size: 22.sp,
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required AppThemeColors appColors,
    required IconData icon,
    VoidCallback? onTap,
  }) {
    return Container(
      width: 42.r,
      height: 42.r,
      decoration: BoxDecoration(
        color: appColors.surfaceContainerLow,
        shape: BoxShape.circle,
        border: Border.all(
          color: appColors.outline.withValues(alpha: 0.15),
          width: 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        shape: const CircleBorder(),
        child: InkWell(
          onTap: onTap,
          customBorder: const CircleBorder(),
          child: Center(
            child: Icon(
              icon,
              color: appColors.textPrimary,
              size: 20.sp,
            ),
          ),
        ),
      ),
    );
  }
}
