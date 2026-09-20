import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Reusable Animated Equalizer Soundwave Bars for indicating playing state in audio lists
class AnimatedEqualizerBars extends StatefulWidget {
  final bool isPlaying;
  final Color color;
  final double height;
  final int barCount;
  final double barWidth;
  final double spacing;

  const AnimatedEqualizerBars({
    super.key,
    required this.isPlaying,
    required this.color,
    this.height = 16.0,
    this.barCount = 4,
    this.barWidth = 2.5,
    this.spacing = 2.0,
  });

  @override
  State<AnimatedEqualizerBars> createState() => _AnimatedEqualizerBarsState();
}

class _AnimatedEqualizerBarsState extends State<AnimatedEqualizerBars>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
    );
    if (widget.isPlaying) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void didUpdateWidget(AnimatedEqualizerBars oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isPlaying != oldWidget.isPlaying) {
      if (widget.isPlaying) {
        _controller.repeat(reverse: true);
      } else {
        _controller.stop();
        _controller.animateTo(0.2);
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final val = _controller.value;
        return SizedBox(
          height: widget.height,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: List.generate(widget.barCount, (index) {
              final phaseShift = (index * 0.75) * pi;
              final factor = 0.25 + 0.75 * sin(val * pi * 1.5 + phaseShift).abs();
              return Padding(
                padding: EdgeInsets.only(
                  right: index == widget.barCount - 1 ? 0 : widget.spacing.w,
                ),
                child: _buildBar(factor),
              );
            }),
          ),
        );
      },
    );
  }

  Widget _buildBar(double factor) {
    final clampedFactor = factor.clamp(0.2, 1.0);
    return Container(
      width: widget.barWidth.w,
      height: widget.height * clampedFactor,
      decoration: BoxDecoration(
        color: widget.isPlaying ? widget.color : widget.color.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(2.r),
      ),
    );
  }
}
