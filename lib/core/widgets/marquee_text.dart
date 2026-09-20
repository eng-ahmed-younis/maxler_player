import 'dart:async';
import 'package:flutter/material.dart';

/// Smooth Marquee Scrolling Widget for displaying single-line text that automatically scrolls when overflowing
class MarqueeText extends StatefulWidget {
  final String text;
  final TextStyle style;
  final bool isPlaying;
  final double velocity;
  final Duration pauseDuration;

  const MarqueeText({
    super.key,
    required this.text,
    required this.style,
    this.isPlaying = true,
    this.velocity = 30.0,
    this.pauseDuration = const Duration(seconds: 2),
  });

  @override
  State<MarqueeText> createState() => _MarqueeTextState();
}

class _MarqueeTextState extends State<MarqueeText> {
  late ScrollController _scrollController;
  Timer? _timer;
  bool _isPaused = false;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && widget.isPlaying) {
        _startScrolling();
      }
    });
  }

  @override
  void didUpdateWidget(MarqueeText oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.text != oldWidget.text || widget.isPlaying != oldWidget.isPlaying) {
      if (widget.isPlaying) {
        _startScrolling();
      } else {
        _stopScrolling();
      }
    }
  }

  void _startScrolling() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(milliseconds: 40), (_) {
      if (!mounted || _isPaused || !_scrollController.hasClients) return;

      final maxScroll = _scrollController.position.maxScrollExtent;
      if (maxScroll <= 0) return;

      final currentScroll = _scrollController.offset;
      if (currentScroll >= maxScroll) {
        _isPaused = true;
        _timer?.cancel();
        Timer(widget.pauseDuration, () {
          if (mounted && _scrollController.hasClients) {
            _scrollController.jumpTo(0.0);
            _isPaused = false;
            _startScrolling();
          }
        });
      } else {
        _scrollController.jumpTo(currentScroll + (widget.velocity / 25.0));
      }
    });
  }

  void _stopScrolling() {
    _timer?.cancel();
    if (_scrollController.hasClients) {
      _scrollController.jumpTo(0.0);
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      controller: _scrollController,
      scrollDirection: Axis.horizontal,
      physics: const NeverScrollableScrollPhysics(),
      child: Text(
        widget.text,
        style: widget.style,
        maxLines: 1,
      ),
    );
  }
}
