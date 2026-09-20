import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:path_provider/path_provider.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';

class SelectPhotoBottomSheet extends StatefulWidget {
  final String? currentPhotoPath;

  const SelectPhotoBottomSheet({
    super.key,
    this.currentPhotoPath,
  });

  static Future<String?> show({
    required BuildContext context,
    String? currentPhotoPath,
  }) {
    return showModalBottomSheet<String>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      enableDrag: true,
      isDismissible: true,
      useSafeArea: true,
      builder: (context) => SelectPhotoBottomSheet(
        currentPhotoPath: currentPhotoPath,
      ),
    );
  }

  @override
  State<SelectPhotoBottomSheet> createState() => _SelectPhotoBottomSheetState();
}

class _SelectPhotoBottomSheetState extends State<SelectPhotoBottomSheet>
    with WidgetsBindingObserver {
  List<AssetEntity> _galleryPhotos = [];
  bool _isLoadingGallery = true;
  bool _hasGalleryPermission = false;

  final List<Map<String, dynamic>> _presets = const [
    {
      'id': 'preset_headphones',
      'label': 'Headphones',
      'icon': Icons.headphones_rounded,
    },
    {
      'id': 'preset_vinyl',
      'label': 'Vinyl',
      'icon': Icons.album_rounded,
    },
    {
      'id': 'preset_tube',
      'label': 'Tube Amp',
      'icon': Icons.radio_rounded,
    },
    {
      'id': 'preset_mic',
      'label': 'Studio Mic',
      'icon': Icons.mic_rounded,
    },
    {
      'id': 'preset_cassette',
      'label': 'Cassette',
      'icon': Icons.graphic_eq_rounded,
    },
    {
      'id': 'preset_wave',
      'label': 'Sound Wave',
      'icon': Icons.equalizer_rounded,
    },
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _loadDeviceGallery();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _loadDeviceGallery();
    }
  }

  Future<void> _loadDeviceGallery() async {
    try {
      final state = await PhotoManager.requestPermissionExtend();
      if (state.hasAccess) {
        final albums = await PhotoManager.getAssetPathList(
          type: RequestType.image,
          hasAll: true,
        );

        List<AssetEntity> photos = [];
        if (albums.isNotEmpty) {
          for (final album in albums) {
            final count = await album.assetCountAsync;
            if (count > 0) {
              final list = await album.getAssetListRange(start: 0, end: 60);
              photos.addAll(list);
              if (photos.length >= 60) break;
            }
          }
        }

        if (mounted) {
          setState(() {
            _hasGalleryPermission = true;
            _galleryPhotos = photos;
            _isLoadingGallery = false;
          });
        }
        return;
      }
    } catch (e) {
      debugPrint('Error loading gallery photos: $e');
    }

    if (mounted) {
      setState(() {
        _hasGalleryPermission = false;
        _isLoadingGallery = false;
      });
    }
  }

  Future<void> _handleGrantPermission() async {
    final state = await PhotoManager.requestPermissionExtend();
    if (state.hasAccess) {
      _loadDeviceGallery();
    } else {
      await PhotoManager.openSetting();
    }
  }

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return Container(
      height: 0.72.sh,
      decoration: BoxDecoration(
        color: const Color(0xFF161512),
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
        border: Border.all(
          color: appColors.primaryGold.withValues(alpha: 0.25),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          SizedBox(height: 12.h),

          // Drag Handle
          Container(
            width: 40.w,
            height: 4.h,
            decoration: BoxDecoration(
              color: appColors.outline.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(2.r),
            ),
          ),

          SizedBox(height: 16.h),

          // Sheet Header
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Select Profile Photo',
                  style: TextStyle(
                    color: appColors.textPrimary,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (widget.currentPhotoPath != null && widget.currentPhotoPath!.isNotEmpty)
                  TextButton.icon(
                    onPressed: () => Navigator.of(context).pop(''),
                    icon: Icon(Icons.delete_outline_rounded, size: 16.sp, color: appColors.error),
                    label: Text(
                      'Remove',
                      style: TextStyle(color: appColors.error, fontSize: 13.sp),
                    ),
                  ),
              ],
            ),
          ),

          SizedBox(height: 16.h),

          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Presets Section
                  Text(
                    'ACOUSTIC PRESETS',
                    style: TextStyle(
                      color: appColors.textSecondary,
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.2,
                    ),
                  ),

                  SizedBox(height: 12.h),

                  SizedBox(
                    height: 84.h,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      physics: const BouncingScrollPhysics(),
                      itemCount: _presets.length,
                      separatorBuilder: (_, index) => SizedBox(width: 12.w),
                      itemBuilder: (context, index) {
                        final preset = _presets[index];
                        final isSelected = widget.currentPhotoPath == preset['id'];

                        return InkWell(
                          onTap: () => Navigator.of(context).pop(preset['id']),
                          borderRadius: BorderRadius.circular(16.r),
                          child: Container(
                            width: 72.w,
                            padding: EdgeInsets.all(8.r),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? appColors.primaryGold.withValues(alpha: 0.15)
                                  : appColors.surfaceContainerLow,
                              borderRadius: BorderRadius.circular(16.r),
                              border: Border.all(
                                color: isSelected
                                    ? appColors.primaryGold
                                    : appColors.outline.withValues(alpha: 0.15),
                                width: isSelected ? 1.5 : 1,
                              ),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  preset['icon'] as IconData,
                                  color: appColors.primaryGold,
                                  size: 26.sp,
                                ),
                                SizedBox(height: 4.h),
                                Text(
                                  preset['label'] as String,
                                  style: TextStyle(
                                    color: appColors.textPrimary,
                                    fontSize: 10.sp,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  textAlign: TextAlign.center,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  SizedBox(height: 24.h),

                  // Device Gallery Photos Section
                  Text(
                    'DEVICE GALLERY',
                    style: TextStyle(
                      color: appColors.textSecondary,
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.2,
                    ),
                  ),

                  SizedBox(height: 12.h),

                  if (_isLoadingGallery) ...[
                    Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 32.h),
                        child: CircularProgressIndicator(
                          color: appColors.primaryGold,
                          strokeWidth: 2,
                        ),
                      ),
                    ),
                  ] else if (!_hasGalleryPermission) ...[
                    // Permission Denied Card
                    Container(
                      padding: EdgeInsets.all(18.r),
                      decoration: BoxDecoration(
                        color: appColors.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(20.r),
                        border: Border.all(
                          color: appColors.primaryGold.withValues(alpha: 0.3),
                          width: 1,
                        ),
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: EdgeInsets.all(10.r),
                                decoration: BoxDecoration(
                                  color: appColors.primaryGold.withValues(alpha: 0.15),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.no_photography_rounded,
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
                                      'Gallery Permission Required',
                                      style: TextStyle(
                                        color: appColors.textPrimary,
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    SizedBox(height: 2.h),
                                    Text(
                                      'Allow access to device photos to pick a custom profile picture.',
                                      style: TextStyle(
                                        color: appColors.textSecondary,
                                        fontSize: 11.sp,
                                        height: 1.3,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 14.h),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              onPressed: _handleGrantPermission,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: appColors.primaryGold,
                                foregroundColor: Colors.black,
                                padding: EdgeInsets.symmetric(vertical: 10.h),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12.r),
                                ),
                                elevation: 0,
                              ),
                              icon: Icon(Icons.security_rounded, size: 16.sp),
                              label: Text(
                                'Grant Gallery Access',
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ] else if (_galleryPhotos.isEmpty) ...[
                    Container(
                      padding: EdgeInsets.all(20.r),
                      decoration: BoxDecoration(
                        color: appColors.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.photo_library_outlined,
                            color: appColors.primaryGold,
                            size: 24.sp,
                          ),
                          SizedBox(width: 14.w),
                          Expanded(
                            child: Text(
                              'No photos found in device gallery.',
                              style: TextStyle(
                                color: appColors.textSecondary,
                                fontSize: 12.sp,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ] else ...[
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _galleryPhotos.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        crossAxisSpacing: 10.w,
                        mainAxisSpacing: 10.h,
                        childAspectRatio: 1.0,
                      ),
                      itemBuilder: (context, index) {
                        final asset = _galleryPhotos[index];
                        return _GalleryPhotoTile(
                          asset: asset,
                          appColors: appColors,
                          onTap: () async {
                            File? file;
                            try {
                              file = await asset.file ?? await asset.originFile;
                            } catch (_) {}

                            if (file != null && file.existsSync() && context.mounted) {
                              Navigator.of(context).pop(file.path);
                            } else {
                              try {
                                final bytes = await asset.originBytes ?? await asset.thumbnailData;
                                if (bytes != null) {
                                  final tempDir = await getTemporaryDirectory();
                                  final tempFile = File('${tempDir.path}/avatar_${asset.id}.jpg');
                                  await tempFile.writeAsBytes(bytes);
                                  if (context.mounted) {
                                    Navigator.of(context).pop(tempFile.path);
                                  }
                                }
                              } catch (_) {}
                            }
                          },
                        );
                      },
                    ),
                  ],

                  SizedBox(height: 24.h),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GalleryPhotoTile extends StatelessWidget {
  final AssetEntity asset;
  final AppThemeColors appColors;
  final VoidCallback onTap;

  const _GalleryPhotoTile({
    required this.asset,
    required this.appColors,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.r),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12.r),
        child: FutureBuilder<Uint8List?>(
          future: asset.thumbnailDataWithOption(
            const ThumbnailOption(size: ThumbnailSize(300, 300)),
          ),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.done && snapshot.data != null) {
              return Image.memory(
                snapshot.data!,
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
              );
            }
            return Container(
              color: appColors.surfaceContainerLow,
              child: Icon(
                Icons.image_rounded,
                color: appColors.outline,
                size: 24.sp,
              ),
            );
          },
        ),
      ),
    );
  }
}
