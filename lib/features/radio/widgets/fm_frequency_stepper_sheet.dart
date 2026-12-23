import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:maxler_player/core/service/di/service_locator.dart';
import 'package:maxler_player/core/theme/app_theme_colors.dart';
import 'package:maxler_player/core/ui_models/radio/radio_station.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/features/radio/bloc/fm_radio_bloc.dart';
import 'package:maxler_player/features/radio/bloc/fm_radio_event.dart';

class FmFrequencyStepperSheet extends StatefulWidget {
  final RadioStation? stationToEdit;

  const FmFrequencyStepperSheet({super.key, this.stationToEdit});

  static Future<void> show(BuildContext context, {RadioStation? stationToEdit}) async {
    return showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: FmFrequencyStepperSheet(stationToEdit: stationToEdit),
      ),
    );
  }

  @override
  State<FmFrequencyStepperSheet> createState() => _FmFrequencyStepperSheetState();
}

class _FmFrequencyStepperSheetState extends State<FmFrequencyStepperSheet> {
  // Frequency in MHz, from 87.5 to 108.0, step 0.1
  late double _frequencyMhz;
  late final TextEditingController _nameController;
  bool _isUserEditedName = false;

  static const _presetFrequencies = [88.7, 90.9, 95.4, 100.6, 105.3, 108.0];

  @override
  void initState() {
    super.initState();
    if (widget.stationToEdit != null) {
      _frequencyMhz = widget.stationToEdit!.frequencyKhz / 1000;
      _nameController = TextEditingController(text: widget.stationToEdit!.name);
      _isUserEditedName = true;
    } else {
      _frequencyMhz = 92.5;
      _nameController = TextEditingController(text: 'FM 92.5');
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _updateFrequency(double newFreq) {
    if (newFreq < 87.5 || newFreq > 108.0) return;
    setState(() {
      _frequencyMhz = double.parse(newFreq.toStringAsFixed(1));
      if (!_isUserEditedName) {
        _nameController.text = 'FM ${_frequencyMhz.toStringAsFixed(1)}';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final l10n = context.currentLocalizations;
    final isEditing = widget.stationToEdit != null;

    return Container(
      padding: EdgeInsets.fromLTRB(24.w, 14.h, 24.w, 24.h + MediaQuery.paddingOf(context).bottom),
      decoration: BoxDecoration(
        color: appColors.surfaceContainerLow,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
        border: Border.all(
          color: appColors.primaryGold.withValues(alpha: 0.35),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.35),
            blurRadius: 28,
            spreadRadius: 4,
          ),
        ],
      ),
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Top Drag handle
            Center(
              child: Container(
                width: 40.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: appColors.outline.withValues(alpha: 0.4),
                  borderRadius: BorderRadius.circular(2.r),
                ),
              ),
            ),
            SizedBox(height: 16.h),

            // Header Row (Title & Signal Badge)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  isEditing ? l10n.editCustomStation : l10n.tuneCustomFrequency,
                  style: TextStyle(
                    color: appColors.textPrimary,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.3,
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: appColors.primaryGold.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(16.r),
                    border: Border.all(
                      color: appColors.primaryGold.withValues(alpha: 0.35),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.radio_rounded,
                        color: appColors.primaryGold,
                        size: 14.sp,
                      ),
                      SizedBox(width: 5.w),
                      Text(
                        l10n.fmTunerTitle,
                        style: TextStyle(
                          color: appColors.primaryGold,
                          fontSize: 10.5.sp,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.8,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 18.h),

            // Main Analog Dial Display Container
            Container(
              padding: EdgeInsets.fromLTRB(16.w, 18.h, 16.w, 12.h),
              decoration: BoxDecoration(
                color: appColors.surfaceContainer,
                borderRadius: BorderRadius.circular(22.r),
                border: Border.all(
                  color: appColors.primaryGold.withValues(alpha: 0.45),
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: appColors.primaryGold.withValues(alpha: 0.08),
                    blurRadius: 16,
                    spreadRadius: 1,
                  ),
                ],
              ),
              child: Column(
                children: [
                  // Digital Frequency Value
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        _frequencyMhz.toStringAsFixed(1),
                        style: TextStyle(
                          color: appColors.primaryGold,
                          fontSize: 38.sp,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1.5,
                        ),
                      ),
                      SizedBox(width: 6.w),
                      Text(
                        'MHz',
                        style: TextStyle(
                          color: appColors.textSecondary,
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 14.h),

                  // Custom Painter Analog Frequency Ruler
                  SizedBox(
                    height: 48.h,
                    width: double.infinity,
                    child: CustomPaint(
                      painter: _TuningRulerPainter(
                        currentFrequency: _frequencyMhz,
                        colors: appColors,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16.h),

            // Presets Quick-Jump Chips Row
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  Text(
                    l10n.radioPresetsLabel,
                    style: TextStyle(
                      color: appColors.textSecondary,
                      fontSize: 11.5.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(width: 8.w),
                  for (final freq in _presetFrequencies) ...[
                    GestureDetector(
                      onTap: () => _updateFrequency(freq),
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
                        decoration: BoxDecoration(
                          color: _frequencyMhz == freq
                              ? appColors.primaryGold
                              : appColors.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(
                            color: appColors.primaryGold.withValues(
                              alpha: _frequencyMhz == freq ? 1 : 0.25,
                            ),
                          ),
                        ),
                        child: Text(
                          '$freq',
                          style: TextStyle(
                            color: _frequencyMhz == freq
                                ? Colors.black
                                : appColors.textPrimary,
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 6.w),
                  ],
                ],
              ),
            ),
            SizedBox(height: 16.h),

            // Interactive Stepper Buttons & Slider Row
            Row(
              children: [
                // Decrement Button - 0.1 MHz
                InkWell(
                  onTap: () => _updateFrequency(_frequencyMhz - 0.1),
                  borderRadius: BorderRadius.circular(14.r),
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
                    decoration: BoxDecoration(
                      color: appColors.surfaceContainer,
                      borderRadius: BorderRadius.circular(14.r),
                      border: Border.all(
                        color: appColors.outline.withValues(alpha: 0.25),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.remove_rounded, color: appColors.primaryGold, size: 18.sp),
                        SizedBox(width: 2.w),
                        Text(
                          '0.1',
                          style: TextStyle(
                            color: appColors.primaryGold,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: 8.w),

                // Frequency Slider
                Expanded(
                  child: SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      activeTrackColor: appColors.primaryGold,
                      inactiveTrackColor: appColors.outline.withValues(alpha: 0.25),
                      thumbColor: appColors.primaryGold,
                      overlayColor: appColors.primaryGold.withValues(alpha: 0.2),
                      thumbShape: RoundSliderThumbShape(enabledThumbRadius: 9.r),
                      trackHeight: 4.h,
                    ),
                    child: Slider(
                      value: _frequencyMhz,
                      min: 87.5,
                      max: 108.0,
                      divisions: 205, // (108.0 - 87.5) / 0.1 = 205 steps
                      onChanged: (val) => _updateFrequency(val),
                    ),
                  ),
                ),
                SizedBox(width: 8.w),

                // Increment Button + 0.1 MHz
                InkWell(
                  onTap: () => _updateFrequency(_frequencyMhz + 0.1),
                  borderRadius: BorderRadius.circular(14.r),
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
                    decoration: BoxDecoration(
                      color: appColors.surfaceContainer,
                      borderRadius: BorderRadius.circular(14.r),
                      border: Border.all(
                        color: appColors.outline.withValues(alpha: 0.25),
                      ),
                    ),
                    child: Row(
                      children: [
                        Text(
                          '0.1',
                          style: TextStyle(
                            color: appColors.primaryGold,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        SizedBox(width: 2.w),
                        Icon(Icons.add_rounded, color: appColors.primaryGold, size: 18.sp),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 18.h),

            // Station Name Input Field
            TextField(
              controller: _nameController,
              style: TextStyle(color: appColors.textPrimary, fontSize: 14.sp),
              onChanged: (text) {
                _isUserEditedName = text.trim().isNotEmpty &&
                    text.trim() != 'FM ${_frequencyMhz.toStringAsFixed(1)}';
              },
              decoration: InputDecoration(
                labelText: l10n.stationName,
                labelStyle: TextStyle(color: appColors.textSecondary),
                prefixIcon: Icon(Icons.radio_rounded, color: appColors.primaryGold, size: 20.sp),
                filled: true,
                fillColor: appColors.surfaceContainer,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16.r),
                  borderSide: BorderSide(color: appColors.outline.withValues(alpha: 0.25)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16.r),
                  borderSide: BorderSide(color: appColors.outline.withValues(alpha: 0.25)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16.r),
                  borderSide: BorderSide(color: appColors.primaryGold, width: 1.5),
                ),
              ),
            ),
            SizedBox(height: 22.h),

            // Save & Tune Action Button
            ElevatedButton.icon(
              onPressed: () {
                final freqKhz = (_frequencyMhz * 1000).round();
                final defaultName = 'FM ${_frequencyMhz.toStringAsFixed(1)}';
                final name = _nameController.text.trim().isEmpty
                    ? defaultName
                    : _nameController.text.trim();

                final navigator = Navigator.of(context);
                final messenger = ScaffoldMessenger.of(context);

                if (isEditing) {
                  serviceLocator<FmRadioBloc>().add(
                    EditCustomStation(
                      stationId: widget.stationToEdit!.id,
                      newName: name,
                      newFrequencyKhz: freqKhz,
                    ),
                  );
                  final snackBarText = l10n.updatedStationMsg(name);
                  navigator.pop();
                  messenger.showSnackBar(
                    SnackBar(
                      content: Text(snackBarText),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                } else {
                  serviceLocator<FmRadioBloc>().add(
                    AddCustomStation(
                      name: name,
                      frequencyKhz: freqKhz,
                    ),
                  );
                  final snackBarText = l10n.tunedToStation(
                    name,
                    _frequencyMhz.toStringAsFixed(1),
                  );
                  navigator.pop();
                  messenger.showSnackBar(
                    SnackBar(
                      content: Text(snackBarText),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: appColors.primaryGold,
                foregroundColor: Colors.black,
                padding: EdgeInsets.symmetric(vertical: 14.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.r),
                ),
                elevation: 4,
                shadowColor: appColors.primaryGold.withValues(alpha: 0.35),
              ),
              icon: Icon(isEditing ? Icons.edit_rounded : Icons.tune_rounded, size: 20.sp),
              label: Text(
                isEditing ? l10n.updateStation : l10n.saveAndTune,
                style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w800),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Custom Painter for Analog Frequency Ruler
class _TuningRulerPainter extends CustomPainter {
  final double currentFrequency;
  final AppThemeColors colors;

  _TuningRulerPainter({required this.currentFrequency, required this.colors});

  @override
  void paint(Canvas canvas, Size size) {
    final paintLine = Paint()
      ..color = colors.textSecondary.withValues(alpha: 0.35)
      ..strokeWidth = 1.0;

    final paintMajorLine = Paint()
      ..color = colors.primaryGold
      ..strokeWidth = 1.8;

    final center = size.width / 2;

    for (int i = -25; i <= 25; i++) {
      final mhz = currentFrequency + (i * 0.1);
      if (mhz < 87.5 || mhz > 108.0) continue;

      final dx = center + (i * 12.0); // 12px per 0.1 MHz step
      if (dx < 0 || dx > size.width) continue;

      final isMajor = (mhz * 10).round() % 10 == 0;
      final isMid = (mhz * 10).round() % 5 == 0;

      final lineLength = isMajor ? size.height * 0.55 : (isMid ? size.height * 0.35 : size.height * 0.22);
      final p = isMajor ? paintMajorLine : paintLine;

      canvas.drawLine(Offset(dx, size.height), Offset(dx, size.height - lineLength), p);

      if (isMajor) {
        final textSpan = TextSpan(
          text: mhz.toStringAsFixed(0),
          style: TextStyle(
            color: colors.primaryGold,
            fontSize: 10.sp,
            fontWeight: FontWeight.bold,
          ),
        );
        final textPainter = TextPainter(
          text: textSpan,
          textDirection: TextDirection.ltr,
        )..layout();
        textPainter.paint(canvas, Offset(dx - textPainter.width / 2, size.height - lineLength - 14));
      }
    }

    // Center Needle Indicator
    final needlePaint = Paint()
      ..color = colors.primaryGold
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(Offset(center, 0), Offset(center, size.height), needlePaint);
    canvas.drawCircle(Offset(center, 4), 3.5, Paint()..color = colors.primaryGold);
  }

  @override
  bool shouldRepaint(covariant _TuningRulerPainter oldDelegate) {
    return oldDelegate.currentFrequency != currentFrequency;
  }
}
