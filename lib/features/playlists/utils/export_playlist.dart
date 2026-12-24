import 'dart:io';

import 'package:flutter/material.dart';
import 'package:maxler_player/core/database/app_database.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

Future<void> exportPlaylist(
  BuildContext context, {
  required int id,
  required String title,
  required List<PlaylistSong> songs,
}) async {
  final messenger = ScaffoldMessenger.of(context);
  final messages = context.currentLocalizations;
  final renderBox = context.findRenderObject() as RenderBox?;
  final origin = renderBox == null || !renderBox.hasSize
      ? null
      : renderBox.localToGlobal(Offset.zero) & renderBox.size;
  try {
    final documents = await getApplicationDocumentsDirectory();
    final directory = Directory.fromUri(
      documents.uri.resolve('playlist_exports/'),
    );
    await directory.create(recursive: true);
    final safeName = title.trim().replaceAll(
      RegExp(r'[<>:"/\|?*\x00-\x1F]'),
      '_',
    );
    final file = File.fromUri(
      directory.uri.resolve(
        Uri.encodeComponent(
          '${safeName.isEmpty ? 'playlist' : safeName}-$id.m3u8',
        ),
      ),
    );
    final contents = StringBuffer('#EXTM3U\n');
    for (final song in songs) {
      final path = song.path;
      if (path == null || path.isEmpty || path.contains(RegExp(r'[\r\n]'))) {
        continue;
      }
      final label = '${song.artist ?? ''} - ${song.title}'.replaceAll(
        RegExp(r'[\r\n]'),
        ' ',
      );
      contents.writeln('#EXTINF:-1,$label');
      contents.writeln(path);
    }
    await file.writeAsString(contents.toString(), flush: true);
    if (!context.mounted) return;
    await SharePlus.instance.share(
      ShareParams(files: [XFile(file.path)], sharePositionOrigin: origin),
    );
  } catch (_) {
    if (messenger.mounted) {
      messenger.showSnackBar(
        SnackBar(content: Text(messages.playlistExportFailed)),
      );
    }
  }
}
