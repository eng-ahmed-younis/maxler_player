import 'package:equatable/equatable.dart';

class LocalAudioTrack extends Equatable {
  final int id;
  final String title;
  final String artist;
  final String album;
  final int? albumId;
  final int durationMs;
  final String path;
  final int fileSize;
  final String fileFormat;
  final int? bitrate;
  final int? sampleRate;
  final String? albumArtUri;

  const LocalAudioTrack({
    required this.id,
    required this.title,
    required this.artist,
    required this.album,
    this.albumId,
    required this.durationMs,
    required this.path,
    required this.fileSize,
    required this.fileFormat,
    this.bitrate,
    this.sampleRate,
    this.albumArtUri,
  });

  String get durationFormatted {
    if (durationMs <= 0) return '—';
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

  String get formattedAudioSpec {
    final metadata = audioMetadataLabel;
    return metadata.isEmpty ? formatLabel : metadata;
  }

  String get formatLabel => fileFormat.trim().toUpperCase();

  // Container extensions such as M4A and WAV do not identify their codec.
  bool get hasLosslessFormat => const {
    'FLAC', 'ALAC', 'APE', 'PCM', 'DSD', 'DSF', 'DFF',
  }.contains(formatLabel);

  String get formatWithAudioSpec => [
    formatLabel,
    audioMetadataLabel,
  ].where((part) => part.isNotEmpty).join(' • ');

  String get audioMetadataLabel {
    final parts = <String>[];
    if (bitrate != null && bitrate! > 0) {
      parts.add('${(bitrate! / 1000).round()} kbps');
    }
    if (sampleRate != null && sampleRate! > 0) {
      parts.add('${(sampleRate! / 1000).toStringAsFixed(1)} kHz');
    }
    return parts.join(' / ');
  }

  @override
  List<Object?> get props => [
        id,
        title,
        artist,
        album,
        albumId,
        durationMs,
        path,
        fileSize,
        fileFormat,
        bitrate,
        sampleRate,
        albumArtUri,
      ];
}
