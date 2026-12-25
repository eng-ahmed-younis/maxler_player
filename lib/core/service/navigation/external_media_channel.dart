import 'dart:convert';

import 'package:flutter/services.dart';

class ExternalMediaChannel {
  const ExternalMediaChannel._({
    required this.name,
    required this.getInitialMedia,
    required this.onMediaOpened,
    required this.pickLocalMedia,
  });

  static const assetPath = 'assets/config/external_media_channel.json';

  final String name;
  final String getInitialMedia;
  final String onMediaOpened;
  final String pickLocalMedia;

  static Future<ExternalMediaChannel> load() async {
    final config = jsonDecode(
      await rootBundle.loadString(assetPath),
    ) as Map<String, dynamic>;

    return ExternalMediaChannel._(
      name: config['name'] as String,
      getInitialMedia: config['getInitialMedia'] as String,
      onMediaOpened: config['onMediaOpened'] as String,
      pickLocalMedia: config['pickLocalMedia'] as String,
    );
  }
}
