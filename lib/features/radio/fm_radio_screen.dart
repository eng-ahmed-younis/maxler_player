import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import 'package:maxler_player/core/constants/more/fm_radio_presets.dart';
import 'package:maxler_player/core/service/navigation/app_routes.dart';
import 'package:maxler_player/core/theme/system/app_system_bar_style.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/features/radio/bloc/fm_radio_bloc.dart';
import 'package:maxler_player/features/radio/bloc/fm_radio_event.dart';
import 'package:maxler_player/features/radio/bloc/fm_radio_state.dart';
import 'package:maxler_player/features/radio/widgets/fm_frequency_stepper_sheet.dart';
import 'package:maxler_player/features/radio/widgets/fm_hero_player_card.dart';
import 'package:maxler_player/features/radio/widgets/radio_app_bar.dart';
import 'package:maxler_player/features/radio/widgets/radio_search_bar.dart';
import 'package:maxler_player/features/radio/widgets/radio_station_card.dart';

class FmRadioScreen extends StatefulWidget {
  const FmRadioScreen({super.key});

  @override
  State<FmRadioScreen> createState() => _FmRadioScreenState();
}

class _FmRadioScreenState extends State<FmRadioScreen> {
  final _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final bloc = context.read<FmRadioBloc>();
    if (bloc.state.stations == null) {
      final l10n = context.currentLocalizations;
      final stations = FmRadioPresets.getCairoStations(l10n);
      bloc.add(
        FmRadioEvent.fetchStations(
          radioStations: stations,
        ),
      );
      if (stations.isNotEmpty) {
        bloc.add(RadioStationPressed(stations.first.id));
      }
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;
    final l10n = context.currentLocalizations;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppSystemBarStyle.styleFor(context),
      child: Scaffold(
        backgroundColor: appColors.background,
        appBar: RadioAppBar(
          title: l10n.fmRadioTitle,
          leadingIcon: Icons.arrow_back_rounded,
          onLeadingIconPressed: () {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go(AppRoutes.home);
            }
          },
          appColors: appColors,
        ),
        body: SafeArea(
          top: false,
          child: CustomScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            slivers: [
              SliverPadding(
                padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 16.h),
                sliver: SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const FmHeroPlayerCard(),
                      SizedBox(height: 16.h),
                      ElevatedButton.icon(
                        onPressed: () {
                          FmFrequencyStepperSheet.show(context);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: appColors.primaryGold,
                          foregroundColor: Colors.black,
                          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16.r),
                          ),
                          elevation: 4,
                        ),
                        icon: const Icon(Icons.add_rounded),
                        label: Text(
                          l10n.tuneCustomFrequency,
                          style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.w800),
                        ),
                      ),
                      SizedBox(height: 16.h),
                      RadioSearchBar(
                        controller: _searchController,
                        onChanged: (text) {
                          setState(() => _searchQuery = text);
                        },
                      ),
                      SizedBox(height: 16.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.auto_awesome_rounded,
                                color: appColors.primaryGold,
                                size: 16.sp,
                              ),
                              SizedBox(width: 6.w),
                              Text(
                                l10n.highResDigitalBroadcast,
                                style: TextStyle(
                                  color: appColors.textSecondary,
                                  fontSize: 11.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 10.w,
                                  vertical: 3.h,
                                ),
                                decoration: BoxDecoration(
                                  color: appColors.surfaceContainerLow,
                                  borderRadius: BorderRadius.circular(12.r),
                                  border: Border.all(
                                    color: appColors.primaryGold
                                        .withValues(alpha: 0.3),
                                  ),
                                ),
                                child: BlocBuilder<FmRadioBloc, FmRadioState>(
                                  buildWhen: (prev, curr) =>
                                      prev.stations != curr.stations,
                                  builder: (context, state) {
                                    final stations = state.stations ??
                                        FmRadioPresets.getCairoStations(l10n);
                                    return Text(
                                      l10n.stationsCount(stations.length.toString()),
                                      style: TextStyle(
                                        color: appColors.primaryGold,
                                        fontSize: 11.sp,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    );
                                  },
                                ),
                              ),
                              SizedBox(width: 8.w),
                              Text(
                                l10n.availableStations,
                                style: TextStyle(
                                  color: appColors.textPrimary,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              SliverPadding(
                padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 24.h),
                sliver: BlocBuilder<FmRadioBloc, FmRadioState>(
                  buildWhen: (prev, curr) => prev.stations != curr.stations,
                  builder: (context, state) {
                    final stations = state.stations ??
                        FmRadioPresets.getCairoStations(l10n);

                    final query = _searchQuery.trim().toLowerCase();
                    final frequencyQuery = query.replaceAll(',', '.');

                    final filteredStations = query.isEmpty
                        ? stations
                        : stations.where((station) {
                            return station.name
                                    .toLowerCase()
                                    .contains(query) ||
                                station.frequencyLabel
                                    .contains(frequencyQuery);
                          }).toList();

                    if (filteredStations.isEmpty) {
                      return SliverToBoxAdapter(
                        child: _buildEmptyState(context),
                      );
                    }

                    return SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final station = filteredStations[index];

                          return Padding(
                            padding: EdgeInsets.only(
                              bottom: index == filteredStations.length - 1
                                  ? 0
                                  : 10.h,
                            ),
                            child: RadioStationCard(
                              key: ValueKey(station.id),
                              station: station,
                            ),
                          );
                        },
                        childCount: filteredStations.length,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    final appColors = context.appColors;
    final l10n = context.currentLocalizations;

    return Container(
      padding: EdgeInsets.symmetric(vertical: 36.h, horizontal: 20.w),
      decoration: BoxDecoration(
        color: appColors.surfaceContainerLow.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: appColors.outline.withValues(alpha: 0.1),
        ),
      ),
      child: Column(
        children: [
          Icon(
            Icons.radio_outlined,
            size: 48.sp,
            color: appColors.textSecondary.withValues(alpha: 0.5),
          ),
          SizedBox(height: 12.h),
          Text(
            l10n.noStationsFound,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: appColors.textPrimary,
              fontSize: 15.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
