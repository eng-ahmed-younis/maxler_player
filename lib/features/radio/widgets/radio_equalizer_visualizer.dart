import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RadioEqualizerVisualizer extends StatefulWidget {
  const RadioEqualizerVisualizer({super.key, required this.isPlaying});

  final bool isPlaying;

  @override
  State<RadioEqualizerVisualizer> createState() =>
      _RadioEqualizerVisualizerState();
}

class _RadioEqualizerVisualizerState extends State<RadioEqualizerVisualizer>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    if (widget.isPlaying) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void didUpdateWidget(covariant RadioEqualizerVisualizer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isPlaying) {
      if (!_controller.isAnimating) _controller.repeat(reverse: true);
    } else {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;

    final baseHeights = [10, 22, 14, 30, 42, 26, 16, 34, 46, 28, 20, 36, 18, 12];

    return SizedBox(
      height: 52.h,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: List.generate(baseHeights.length, (index) {
              final multiplier = widget.isPlaying
                  ? 0.4 +
                      0.6 *
                          sin((_controller.value * 2 * pi) + (index * 0.45))
                  : 0.25;
              final height = (baseHeights[index] * multiplier).h;

              return Container(
                width: 3.5.w,
                height: height.clamp(4.h, 48.h),
                margin: EdgeInsets.symmetric(horizontal: 3.w),
                decoration: BoxDecoration(
                  color: color.withValues(
                    alpha: widget.isPlaying ? 0.85 : 0.35,
                  ),
                  borderRadius: BorderRadius.circular(2.r),
                ),
              );
            }),
          );
        },
      ),
    );
  }
}
