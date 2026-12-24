import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:maxler_player/core/service/audio/api/audio_player_service.dart';
import 'package:maxler_player/core/service/di/service_locator.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/service/navigation/app_routes.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/features/player/now_playing_screen.dart';

class ExternalAudioScreen extends StatefulWidget {
  const ExternalAudioScreen({super.key, required this.track});

  final LocalAudioTrack track;

  @override
  State<ExternalAudioScreen> createState() => _ExternalAudioScreenState();
}

class _ExternalAudioScreenState extends State<ExternalAudioScreen> {
  late Future<void> _playback;

  @override
  void initState() {
    super.initState();
    _playback = _playTrack();
  }

  Future<void> _playTrack() =>
      serviceLocator<AudioPlayerService>().playTrack(widget.track);

  void _close() {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.splash);
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<void>(
      future: _playback,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.done &&
            !snapshot.hasError) {
          return NowPlayingScreen(onClose: _close);
        }
        final l10n = context.currentLocalizations;
        return Scaffold(
          appBar: AppBar(
            leading: BackButton(onPressed: _close),
            title: Text(widget.track.title),
          ),
          body: Center(
            child: snapshot.connectionState != ConnectionState.done
                ? const CircularProgressIndicator()
                : Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(l10n.unableToPlayAudio),
                      TextButton(
                        onPressed: () =>
                            setState(() => _playback = _playTrack()),
                        child: Text(l10n.retry),
                      ),
                    ],
                  ),
          ),
        );
      },
    );
  }
}
