import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';

class NetworkSignalIcon extends StatefulWidget {
  final double? size;
  final bool showTooltip;

  const NetworkSignalIcon({
    super.key,
    this.size,
    this.showTooltip = true,
  });

  @override
  State<NetworkSignalIcon> createState() => _NetworkSignalIconState();
}

class _NetworkSignalIconState extends State<NetworkSignalIcon> {
  final Connectivity _connectivity = Connectivity();
  late StreamSubscription<List<ConnectivityResult>> _subscription;
  List<ConnectivityResult> _connectionResults = [ConnectivityResult.none];

  @override
  void initState() {
    super.initState();
    _initConnectivity();
    _subscription = _connectivity.onConnectivityChanged.listen((results) {
      if (mounted) {
        setState(() {
          _connectionResults = results;
        });
      }
    });
  }

  Future<void> _initConnectivity() async {
    try {
      final results = await _connectivity.checkConnectivity();
      if (mounted) {
        setState(() {
          _connectionResults = results;
        });
      }
    } catch (_) {}
  }

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }

  bool get _isWifi => _connectionResults.contains(ConnectivityResult.wifi);
  bool get _isMobile => _connectionResults.contains(ConnectivityResult.mobile);
  bool get _isEthernet => _connectionResults.contains(ConnectivityResult.ethernet);
  bool get _isOffline =>
      _connectionResults.contains(ConnectivityResult.none) ||
      _connectionResults.isEmpty;

  IconData get _iconData {
    if (_isWifi) return Icons.wifi_rounded;
    if (_isMobile) return Icons.signal_cellular_alt_rounded;
    if (_isEthernet) return Icons.lan_rounded;
    return Icons.wifi_off_rounded;
  }

  String get _statusText {
    if (_isWifi) return 'متصل عبر الواي فاي (Wi-Fi)';
    if (_isMobile) return 'متصل عبر بيانات الهاتف (Mobile Data)';
    if (_isEthernet) return 'متصل عبر كابل الشبكة (Ethernet)';
    return 'غير متصل بالإنترنت (Offline)';
  }

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final iconSize = widget.size ?? 22.sp;

    Color iconColor;
    if (_isOffline) {
      iconColor = appColors.errorState;
    } else {
      iconColor = appColors.primaryGold;
    }

    return Tooltip(
      message: _statusText,
      child: InkWell(
        onTap: () {
          ScaffoldMessenger.of(context).clearSnackBars();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Row(
                children: [
                  Icon(_iconData, color: iconColor, size: 20.sp),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: Text(
                      _statusText,
                      style: TextStyle(
                        color: appColors.textPrimary,
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              backgroundColor: appColors.surfaceContainerLow,
              behavior: SnackBarBehavior.floating,
              duration: const Duration(seconds: 2),
            ),
          );
        },
        borderRadius: BorderRadius.circular(20.r),
        child: Padding(
          padding: EdgeInsets.all(4.r),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: Icon(
              _iconData,
              key: ValueKey(_iconData),
              color: iconColor,
              size: iconSize,
            ),
          ),
        ),
      ),
    );
  }
}
