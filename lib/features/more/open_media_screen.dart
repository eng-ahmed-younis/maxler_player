import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:maxler_player/core/service/navigation/external_media.dart';
import 'package:maxler_player/core/service/navigation/external_media_channel.dart';
import 'package:maxler_player/core/theme/system/app_system_bar_style.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/core/widgets/app_back_button.dart';

enum _FileError { unsupported, unavailable }

class OpenMediaScreen extends StatefulWidget {
  const OpenMediaScreen({super.key});

  @override
  State<OpenMediaScreen> createState() => _OpenMediaScreenState();
}

class _OpenMediaScreenState extends State<OpenMediaScreen> {
  bool _isPicking = false;
  _FileError? _error;

  Future<void> _browse() async {
    if (_isPicking) return;
    setState(() {
      _isPicking = true;
      _error = null;
    });

    ExternalMedia? media;
    try {
      final contract = await ExternalMediaChannel.load();
      if (!mounted) return;
      final payload = await MethodChannel(contract.name)
          .invokeMapMethod<String, Object?>(contract.pickLocalMedia);
      if (!mounted || payload == null) return;

      final source = payload['uri'];
      final uri = source is String ? Uri.tryParse(source) : null;
      media = uri != null && (uri.isScheme('content') || uri.isScheme('file'))
          ? ExternalMedia.fromIntent(
              source: uri.toString(),
              mimeType: payload['type'] as String?,
              providerType: payload['providerType'] as String?,
              name: payload['name'] as String?,
              size: payload['size'] as int?,
            )
          : null;
      if (media == null || media.type == ExternalMediaType.unknown) {
        setState(() => _error = _FileError.unsupported);
        return;
      }
    } on Exception {
      if (mounted) setState(() => _error = _FileError.unavailable);
      return;
    } finally {
      if (mounted) setState(() => _isPicking = false);
    }
    if (!mounted) return;
    await context.push<void>(
      media.location(DateTime.now().microsecondsSinceEpoch),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.currentLocalizations;
    final colors = context.appColors;
    final typography = Theme.of(context).textTheme;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppSystemBarStyle.styleFor(context),
      child: Scaffold(
        backgroundColor: colors.background,
        appBar: AppBar(
          leading: AppBackButton(onPressed: () => context.pop()),
          title: Text(l10n.openLocalMediaTitle),
        ),
        body: DecoratedBox(
          decoration: BoxDecoration(gradient: colors.pageGradient),
          child: SizedBox.expand(
            child: SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 480),
                    child: Container(
                      decoration: BoxDecoration(
                        color: colors.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(28),
                        border: Border.all(color: colors.outlineVariant),
                      ),
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const _FileArtwork(),
                          const SizedBox(height: 20),
                          Text(
                            l10n.openLocalMediaHeading,
                            textAlign: TextAlign.center,
                            style: typography.headlineSmall,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            l10n.openLocalMediaDescription,
                            textAlign: TextAlign.center,
                            style: typography.bodyMedium?.copyWith(
                              color: colors.textSecondary,
                            ),
                          ),
                          const SizedBox(height: 20),
                          Wrap(
                            alignment: WrapAlignment.center,
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              Chip(
                                avatar: const Icon(
                                  Icons.headphones_rounded,
                                  size: 17,
                                ),
                                label: Text(l10n.navMusic),
                              ),
                              Chip(
                                avatar: const Icon(
                                  Icons.movie_outlined,
                                  size: 17,
                                ),
                                label: Text(l10n.navVideos),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          FilledButton.icon(
                            onPressed: _isPicking ? null : _browse,
                            style: FilledButton.styleFrom(
                              minimumSize: const Size.fromHeight(54),
                            ),
                            icon: _isPicking
                                ? const SizedBox.square(
                                    dimension: 18,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  )
                                : const Icon(Icons.folder_open_rounded),
                            label: Text(
                              _isPicking
                                  ? l10n.openLocalMediaWaiting
                                  : l10n.openLocalMediaBrowse,
                            ),
                          ),
                          if (_error != null) ...[
                            const SizedBox(height: 12),
                            Semantics(
                              liveRegion: true,
                              child: Text(
                                _error == _FileError.unsupported
                                    ? l10n.openLocalMediaUnsupported
                                    : l10n.openLocalMediaUnavailable,
                                textAlign: TextAlign.center,
                                style: typography.bodyMedium?.copyWith(
                                  color: Theme.of(context).colorScheme.error,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _FileArtwork extends StatelessWidget {
  const _FileArtwork();

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return ExcludeSemantics(
      child: Center(
        child: Container(
          width: 112,
          height: 92,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: LinearGradient(
              begin: AlignmentDirectional.topStart,
              end: AlignmentDirectional.bottomEnd,
              colors: [colors.surfaceContainerHigh, colors.surfaceContainer],
            ),
            border: Border.all(color: colors.outlineVariant),
          ),
          alignment: Alignment.center,
          child: Icon(
            Icons.folder_copy_outlined,
            size: 42,
            color: colors.primaryGold,
          ),
        ),
      ),
    );
  }
}
