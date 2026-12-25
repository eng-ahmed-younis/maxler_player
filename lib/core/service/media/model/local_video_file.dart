import 'dart:typed_data';

import 'package:equatable/equatable.dart';

class LocalVideoFile extends Equatable {
  final String id;
  final String title;
  final int durationMs;
  final String path;
  final int fileSize;
  final String resolution;
  final String mimeType;
  final List<String> tags;
  final Uint8List? thumbnailBytes;

  /// PhotoManager ID used to request a preview after the scan.
  final String? thumbnailAssetId;
  final String? thumbnailUrl;

  const LocalVideoFile({
    required this.id,
    required this.title,
    required this.durationMs,
    required this.path,
    required this.fileSize,
    required this.resolution,
    required this.mimeType,
    this.tags = const [],
    this.thumbnailBytes,
    this.thumbnailAssetId,
    this.thumbnailUrl,
  });

  String get durationFormatted {
    final duration = Duration(milliseconds: durationMs);
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    final hours = duration.inHours;
    if (hours > 0) {
      return '$hours:$minutes:$seconds';
    }
    return '$minutes:$seconds';
  }

  String get fileSizeFormatted {
    if (fileSize <= 0) return '0 B';
    final kb = fileSize / 1024;
    if (kb < 1024) return '${kb.toStringAsFixed(1)} KB';
    final mb = kb / 1024;
    if (mb < 1024) return '${mb.toStringAsFixed(1)} MB';
    final gb = mb / 1024;
    return '${gb.toStringAsFixed(1)} GB';
  }

  String detailsLabel({bool includeDuration = false}) => [
    if (resolution.isNotEmpty) resolution,
    if (fileSize > 0) fileSizeFormatted,
    if (includeDuration && durationMs > 0) durationFormatted,
  ].join(' • ');

  @override
  List<Object?> get props => [
    id,
    title,
    durationMs,
    path,
    fileSize,
    resolution,
    mimeType,
    tags,
    thumbnailBytes,
    thumbnailAssetId,
    thumbnailUrl,
  ];
}
