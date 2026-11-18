import 'package:flutter/material.dart';

class PulsingGlowContainer extends StatefulWidget {
  final Widget child;
  final Color glowColor;
  final double maxBlurRadius;
  final BorderRadius borderRadius;
  final Duration duration;

  const PulsingGlowContainer({
    super.key,
    required this.child,
    required this.glowColor,
    this.maxBlurRadius = 14.0,
    required this.borderRadius,
    this.duration = const Duration(milliseconds: 1600),
  });

  @override
  State<PulsingGlowContainer> createState() => _PulsingGlowContainerState();
}

class _PulsingGlowContainerState extends State<PulsingGlowContainer>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    )..repeat(reverse: true);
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
        return Container(
          decoration: BoxDecoration(
            borderRadius: widget.borderRadius,
            boxShadow: [
              BoxShadow(
                color: widget.glowColor.withValues(alpha: 0.12 + (val * 0.28)),
                blurRadius: 4.0 + (val * widget.maxBlurRadius),
                spreadRadius: val * 1.5,
              ),
            ],
          ),
          child: widget.child,
        );
      },
    );
  }
}
