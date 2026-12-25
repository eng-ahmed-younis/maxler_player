import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';

class NowPlayingVolumeBar extends StatefulWidget {
  final double volume;
  final ValueChanged<double>? onVolumeChanged;

  const NowPlayingVolumeBar({
    super.key,
    this.volume = 1.0,
    this.onVolumeChanged,
  });

  @override
  State<NowPlayingVolumeBar> createState() => _NowPlayingVolumeBarState();
}

class _NowPlayingVolumeBarState extends State<NowPlayingVolumeBar> {
  double _lastNonZeroVolume = 0.8;

  IconData _getVolumeIcon(double vol) {
    if (vol <= 0.001) return Icons.volume_off_rounded;
    if (vol < 0.5) return Icons.volume_down_rounded;
    return Icons.volume_up_rounded;
  }

  void _toggleMute() {
    if (widget.volume > 0.001) {
      _lastNonZeroVolume = widget.volume;
      widget.onVolumeChanged?.call(0.0);
    } else {
      widget.onVolumeChanged?.call(_lastNonZeroVolume);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final l10n = context.currentLocalizations;
    final current = widget.volume.clamp(0.0, 1.0);
    final percentage = NumberFormat.percentPattern(l10n.localeName)
        .format(current);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          IconButton(
            tooltip: current > 0.001 ? l10n.playerMute : l10n.playerUnmute,
            onPressed: widget.onVolumeChanged == null ? null : _toggleMute,
            icon: Icon(_getVolumeIcon(current), color: colors.textSecondary),
          ),
          Expanded(
            child: Slider(
              value: current,
              label: percentage,
              semanticFormatterCallback: (value) =>
                  NumberFormat.percentPattern(l10n.localeName).format(value),
              activeColor: colors.primaryGold,
              onChanged: widget.onVolumeChanged == null
                  ? null
                  : (value) {
                      if (value > 0.001) _lastNonZeroVolume = value;
                      widget.onVolumeChanged!(value);
                    },
            ),
          ),
          Text(percentage, style: Theme.of(context).textTheme.labelMedium),
        ],
      ),
    );
  }
}
