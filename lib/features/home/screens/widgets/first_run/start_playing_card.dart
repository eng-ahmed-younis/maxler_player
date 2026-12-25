import 'package:flutter/material.dart';
import 'package:maxler_player/core/constants/storage_keys.dart';
import 'package:maxler_player/core/service/di/service_locator.dart';
import 'package:maxler_player/core/service/permission/api/permission_manager.dart';
import 'package:maxler_player/core/service/storage/storage_service.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';

class StartPlayingCard extends StatefulWidget {
  const StartPlayingCard({
    super.key,
    required this.onOpenFile,
    required this.onRescan,
    required this.scanFailed,
  });

  final VoidCallback onOpenFile;
  final VoidCallback onRescan;
  final bool scanFailed;

  @override
  State<StartPlayingCard> createState() => _StartPlayingCardState();
}

class _StartPlayingCardState extends State<StartPlayingCard> {
  late final PermissionManager _permissions =
      serviceLocator<PermissionManager>();
  late final AppLifecycleListener _lifecycle;
  bool? _hasAccess;
  bool _checkingAccess = false;
  bool _showSettingsAction = false;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onResume: _refreshAccess);
    _refreshAccess();
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  Future<void> _refreshAccess() async {
    if (_checkingAccess) return;
    _checkingAccess = true;
    final previouslyDenied = _hasAccess == false;
    try {
      final granted = await _permissions.hasMediaPermissions();
      if (!mounted) return;
      setState(() => _hasAccess = granted);
      if (granted && previouslyDenied) await _rescanAfterGrant();
    } on Exception {
      if (mounted) setState(() => _hasAccess = null);
    } finally {
      if (mounted) setState(() => _checkingAccess = false);
    }
  }

  Future<void> _requestAccess() async {
    if (_checkingAccess) return;
    setState(() => _checkingAccess = true);
    try {
      if (_showSettingsAction) {
        await _permissions.openAppSettings();
        return;
      }
      final granted = await _permissions.requestMediaPermissions();
      if (!mounted) return;
      setState(() {
        _hasAccess = granted;
        _showSettingsAction = !granted;
      });
      if (granted) await _rescanAfterGrant();
    } on Exception {
      if (mounted) setState(() => _showSettingsAction = true);
    } finally {
      if (mounted) setState(() => _checkingAccess = false);
    }
  }

  Future<void> _rescanAfterGrant() async {
    try {
      await serviceLocator<StorageService>().setBool(
        LocalStorageKeys.permissionsKey,
        true,
      );
    } on Exception {
      // The current library can still be scanned if this preference fails.
    }
    if (mounted) widget.onRescan();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.currentLocalizations;
    final colors = context.appColors;
    final text = Theme.of(context).textTheme;
    final accessDenied = _hasAccess == false;
    final description = accessDenied
        ? l10n.homeLibraryAccessNeeded
        : widget.scanFailed
        ? l10n.homeLibraryScanFailed
        : l10n.homeLibraryEmpty;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Card(
        color: colors.surfaceContainerLow,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.folder_open_rounded, color: colors.primaryGold),
              const SizedBox(height: 10),
              Text(l10n.homeStartPlaying, style: text.titleLarge),
              const SizedBox(height: 6),
              Text(description, style: text.bodyMedium),
              const SizedBox(height: 14),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  FilledButton.icon(
                    onPressed: widget.onOpenFile,
                    icon: const Icon(Icons.folder_open_outlined),
                    label: Text(l10n.openLocalMediaTitle),
                  ),
                  TextButton(
                    onPressed: _checkingAccess
                        ? null
                        : accessDenied
                        ? _requestAccess
                        : widget.onRescan,
                    child: Text(
                      accessDenied
                          ? (_showSettingsAction
                                ? l10n.permissionInfoHighlight
                                : l10n.permissionTitle)
                          : l10n.rescanStorage,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
