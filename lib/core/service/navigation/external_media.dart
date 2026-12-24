import 'package:maxler_player/core/service/navigation/app_routes.dart';

enum ExternalMediaType { audio, video, unknown }

class ExternalMedia {
  const ExternalMedia({
    required this.type,
    required this.uri,
    this.name,
    this.size = 0,
    this.mimeType,
    String? originalSource,
  }) : _originalSource = originalSource;

  final ExternalMediaType type;
  final Uri uri;
  final String? _originalSource;
  String get source => _originalSource ?? uri.toString();
  final String? name;
  final int size;
  final String? mimeType;

  static const _audioExtensions = {
    'mp3',
    'm4a',
    'aac',
    'wav',
    'flac',
    'oga',
    'ogg',
    'opus',
    'amr',
    'mka',
    'wma',
    'aiff',
  };
  static const _videoExtensions = {
    'mp4',
    'm4v',
    'mkv',
    'avi',
    'mov',
    'webm',
    '3gp',
    'mpeg',
    'mpg',
    'ts',
  };

  static ExternalMedia? fromIntent({
    required String source,
    String? mimeType,
    String? providerType,
    String? name,
    int? size,
  }) {
    final uri = Uri.tryParse(source);
    if (uri == null) return null;
    if (uri.scheme == 'maxler' && uri.host == 'open') {
      final kind = switch (uri.path) {
        '/audio' => ExternalMediaType.audio,
        '/video' => ExternalMediaType.video,
        _ => null,
      };
      final media = uri.queryParameters['uri'];
      final mediaUri = media == null ? null : Uri.tryParse(media);
      if (kind == null || mediaUri == null || !_isHttp(mediaUri)) return null;
      return ExternalMedia(type: kind, uri: mediaUri, originalSource: media);
    }
    if (!_canPlay(uri)) return null;

    final extension = _extension(name ?? _lastSegment(uri));
    final kind =
        _kindFromMime(mimeType) ??
        _kindFromMime(providerType) ??
        (_audioExtensions.contains(extension)
            ? ExternalMediaType.audio
            : null) ??
        (_videoExtensions.contains(extension)
            ? ExternalMediaType.video
            : null) ??
        _kindFromMediaStore(uri);
    return ExternalMedia(
      type: kind ?? ExternalMediaType.unknown,
      uri: uri,
      originalSource: source,
      name: name,
      size: size ?? 0,
      mimeType: _kindFromMime(providerType) == kind ? providerType : mimeType,
    );
  }

  static ExternalMedia? fromRoute(Uri route, ExternalMediaType kind) {
    final source = route.queryParameters['uri'];
    final uri = source == null ? null : Uri.tryParse(source);
    if (uri == null || !_canPlay(uri)) return null;
    return ExternalMedia(
      type: kind,
      uri: uri,
      originalSource: source,
      name: route.queryParameters['name'],
      size: int.tryParse(route.queryParameters['size'] ?? '') ?? 0,
      mimeType: route.queryParameters['mime'],
    );
  }

  String location(int requestId) => Uri(
    path: switch (type) {
      ExternalMediaType.audio => AppRoutes.externalAudio,
      ExternalMediaType.video => AppRoutes.externalVideo,
      ExternalMediaType.unknown => AppRoutes.externalMediaError,
    },
    queryParameters: {
      'uri': source,
      'request': '$requestId',
      if (name != null) 'name': name,
      if (size > 0) 'size': '$size',
      if (mimeType != null) 'mime': mimeType,
    },
  ).toString();

  String titleOr(String fallback) {
    final label = name?.trim();
    if (label != null && label.isNotEmpty) return label;
    final segment = _lastSegment(uri);
    return segment.isEmpty || int.tryParse(segment) != null
        ? fallback
        : segment;
  }

  String get fileFormat => _extension(name ?? _lastSegment(uri));

  static String _lastSegment(Uri uri) =>
      uri.pathSegments.isEmpty ? '' : uri.pathSegments.last;

  static String _extension(String label) {
    final dot = label.lastIndexOf('.');
    return dot < 0 ? '' : label.substring(dot + 1).toLowerCase();
  }

  static bool _isHttp(Uri uri) =>
      (uri.scheme == 'http' || uri.scheme == 'https') && uri.host.isNotEmpty;

  static bool _canPlay(Uri uri) =>
      _isHttp(uri) ||
      (uri.scheme == 'content' && uri.host.isNotEmpty) ||
      (uri.scheme == 'file' && uri.path.startsWith('/'));

  static ExternalMediaType? _kindFromMime(String? value) {
    final mime = value?.toLowerCase() ?? '';
    if (mime.startsWith('audio/')) return ExternalMediaType.audio;
    if (mime.startsWith('video/')) return ExternalMediaType.video;
    return null;
  }

  static ExternalMediaType? _kindFromMediaStore(Uri uri) {
    if (uri.scheme != 'content' || uri.host != 'media') return null;
    final segments = uri.pathSegments;
    if (segments.length < 4 || segments[2] != 'media') return null;
    return switch (segments[1]) {
      'audio' => ExternalMediaType.audio,
      'video' => ExternalMediaType.video,
      _ => null,
    };
  }
}
