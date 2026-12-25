import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:maxler_player/core/service/navigation/external_media.dart';
import 'package:maxler_player/core/theme/system/app_system_bar_style.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/core/widgets/app_back_button.dart';
import 'package:url_launcher/url_launcher.dart';

class PlayMediaLinkScreen extends StatefulWidget {
  const PlayMediaLinkScreen({super.key});

  @override
  State<PlayMediaLinkScreen> createState() => _PlayMediaLinkScreenState();
}

class _PlayMediaLinkScreenState extends State<PlayMediaLinkScreen> {
  final _form = GlobalKey<FormState>();
  final _link = TextEditingController();
  ExternalMediaType _mode = ExternalMediaType.unknown;
  bool _opening = false;

  @override
  void dispose() {
    _link.dispose();
    super.dispose();
  }

  Future<void> _paste() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    final text = data?.text?.trim();
    if (!mounted || text == null || text.isEmpty) return;
    _link.text = text;
    _link.selection = TextSelection.collapsed(offset: text.length);
    setState(() {});
  }

  ExternalMedia? _parse(String? input) {
    final source = input?.trim() ?? '';
    if (RegExp(r'[\s\x00-\x1f]').hasMatch(source)) return null;
    final uri = Uri.tryParse(source);
    if (uri == null ||
        (!uri.isScheme('https') && !uri.isScheme('http')) ||
        uri.host.isEmpty ||
        uri.userInfo.isNotEmpty) {
      return null;
    }

    return _mode == ExternalMediaType.unknown
        ? ExternalMedia.fromIntent(source: source)
        : ExternalMedia(type: _mode, uri: uri, originalSource: source);
  }

  String? _validate(String? input) {
    final l10n = context.currentLocalizations;
    final media = _parse(input);
    if (media == null) return l10n.mediaLinkInvalid;
    if (_isYouTube(media.uri)) return null;
    if (media.type == ExternalMediaType.unknown)
      return l10n.mediaLinkChooseType;
    return null;
  }

  bool _isYouTube(Uri uri) {
    final host = uri.host.toLowerCase().replaceFirst(RegExp(r'\.$'), '');
    return const [
      'youtube.com',
      'youtu.be',
      'youtube-nocookie.com',
    ].any((domain) => host == domain || host.endsWith('.$domain'));
  }

  Future<void> _play() async {
    if (_opening || !_form.currentState!.validate()) return;
    final media = _parse(_link.text)!;
    FocusScope.of(context).unfocus();
    setState(() => _opening = true);
    try {
      if (_isYouTube(media.uri)) {
        var opened = false;
        try {
          opened = await launchUrl(
            media.uri.replace(scheme: 'https'),
            mode: LaunchMode.externalApplication,
          );
        } on PlatformException {
          // Report a failed handoff without leaving the form.
        }
        if (!opened && mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                context.currentLocalizations.mediaLinkYouTubeFailed,
              ),
            ),
          );
        }
        return;
      }
      await context.push<void>(
        media.location(DateTime.now().microsecondsSinceEpoch),
      );
    } finally {
      if (mounted) setState(() => _opening = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.currentLocalizations;
    final colors = context.appColors;
    final media = _parse(_link.text);
    final youtube = media != null && _isYouTube(media.uri);
    final modes = {
      ExternalMediaType.unknown: l10n.mediaLinkAuto,
      ExternalMediaType.audio: l10n.mediaLinkAudio,
      ExternalMediaType.video: l10n.videoLabel,
    };

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppSystemBarStyle.styleFor(context),
      child: Scaffold(
        backgroundColor: colors.background,
        appBar: AppBar(
          leading: const AppBackButton(),
          title: Text(l10n.mediaLinkTitle),
        ),
        body: DecoratedBox(
          decoration: BoxDecoration(gradient: colors.pageGradient),
          child: SizedBox.expand(
            child: SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 480),
                    child: Card(
                      color: colors.surfaceContainerLow,
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Form(
                          key: _form,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Align(
                                alignment: AlignmentDirectional.centerStart,
                                child: Icon(
                                  Icons.link_rounded,
                                  size: 32,
                                  color: colors.primaryGold,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Text(l10n.mediaLinkDescription),
                              const SizedBox(height: 20),
                              TextFormField(
                                controller: _link,
                                onChanged: (_) => setState(() {}),
                                keyboardType: TextInputType.url,
                                textDirection: TextDirection.ltr,
                                textInputAction: TextInputAction.go,
                                autocorrect: false,
                                enableSuggestions: false,
                                onFieldSubmitted: (_) => _play(),
                                validator: _validate,
                                decoration: InputDecoration(
                                  labelText: l10n.mediaLinkField,
                                  suffixIcon: IconButton(
                                    tooltip: l10n.mediaLinkPaste,
                                    icon: const Icon(
                                      Icons.content_paste_rounded,
                                    ),
                                    onPressed: _paste,
                                  ),
                                  errorMaxLines: 3,
                                ),
                              ),
                              const SizedBox(height: 16),
                              if (!youtube)
                                Wrap(
                                  spacing: 8,
                                  runSpacing: 8,
                                  children: [
                                    for (final option in modes.entries)
                                      ChoiceChip(
                                        label: Text(option.value),
                                        selected: _mode == option.key,
                                        onSelected: (selected) {
                                          if (selected) {
                                            setState(() => _mode = option.key);
                                          }
                                        },
                                      ),
                                  ],
                                ),
                              const SizedBox(height: 16),
                              FilledButton.icon(
                                onPressed: _opening ? null : _play,
                                icon: Icon(
                                  youtube
                                      ? Icons.open_in_new
                                      : Icons.play_arrow_rounded,
                                ),
                                label: Text(
                                  youtube
                                      ? l10n.mediaLinkOpenYouTube
                                      : l10n.playUrlAction,
                                ),
                              ),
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
        ),
      ),
    );
  }
}
