import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:maxler_player/core/helpers/nav_title_helper.dart';
import 'package:maxler_player/core/service/navigation/app_routes.dart';
import 'package:maxler_player/core/theme/system/app_system_bar_style.dart';
import 'package:maxler_player/core/utils/default_values.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/features/home/screens/bloc/home_bloc.dart';
import 'package:maxler_player/features/home/screens/home_screen.dart';
import 'package:maxler_player/features/main/widgets/bottom_bar/main_bottom_nav_bar.dart';
import 'package:maxler_player/features/main/widgets/main_mini_player.dart';
import 'package:maxler_player/features/main/widgets/top_bar/main_top_bar.dart';
import 'package:maxler_player/features/music/music_screen.dart';
import 'package:maxler_player/features/playlists/playlists_screen.dart';
import 'package:maxler_player/features/settings/settings_screen.dart';
import 'package:maxler_player/features/videos/videos_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedNavIndex = 0;

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppSystemBarStyle.styleFor(context),
      child: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        behavior: HitTestBehavior.translucent,
        child: Scaffold(
          backgroundColor: appColors.background,
          body: DecoratedBox(
            decoration: BoxDecoration(gradient: appColors.pageGradient),
            child: SafeArea(
              bottom: false,
              child: Column(
                children: [
                  // Top Bar container managing dynamic header title across all tabs
                  MainTopBar(
                    title: NavTitleHelper.getTitleForIndex(
                      localizations: context.currentLocalizations,
                      index: _selectedNavIndex,
                    ),
                    onProfilePressed: () {
                      context.push(AppRoutes.profile);
                    },
                    onMorePressed: () {
                      context.push(AppRoutes.more);
                    },
                  ),

                  // IndexedStack keeping active tabs alive without unnecessary rebuilds
                  Expanded(
                    child: IndexedStack(
                      index: _selectedNavIndex,
                      children: [
                        // Tab 0: Home Dashboard Body
                        const HomeScreen(),

                        // Tab 1: Music Library
                        const MusicScreen(),

                        // IndexedStack keeps hidden tabs mounted. Wait until the
                        // Videos tab is selected before loading its thumbnails.
                        VideosScreen(isActive: _selectedNavIndex == 2),

                        // Tab 3: Playlists & Queue
                        const PlaylistsScreen(),

                        // Tab 4: Settings & DSP Engine
                        const SettingsScreen(),
                      ],
                    ),
                  ),

                  // Floating Mini Player Bar reactive strictly to playback state
                  BlocBuilder<HomeBloc, HomeState>(
                    buildWhen: (previous, current) =>
                        previous.activePlayingTrack !=
                            current.activePlayingTrack ||
                        previous.isAudioPlaying != current.isAudioPlaying ||
                        previous.isFirstRunEmpty != current.isFirstRunEmpty,
                    builder: (context, state) {
                      final activeTrack = state.activePlayingTrack;

                      return MainMiniPlayer(
                        hasActiveTrack: activeTrack != null,
                        isPlaying: state.isAudioPlaying,
                        activeTrack: activeTrack,
                        title:
                            activeTrack?.displayTitle(context) ??
                            DefaultValues.getDefaultQuranTrack(context)
                                .displayTitle(context),
                        artist:
                            activeTrack?.displayArtist(context) ??
                            DefaultValues.getDefaultQuranTrack(context)
                                .displayArtist(context),
                        format: activeTrack?.formatLabel ?? '',
                        audioSpec: activeTrack?.audioMetadataLabel ?? '',
                        onTap: () {
                          context.push(AppRoutes.player);
                        },
                        onPlayPausePressed: () {
                          context.read<HomeBloc>().add(
                            const HomeEvent.togglePlayPause(),
                          );
                        },
                        onSelectTrackPressed: () {
                          setState(() {
                            _selectedNavIndex = 1;
                          });
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
          bottomNavigationBar: MainBottomNavBar(
            selectedIndex: _selectedNavIndex,
            onDestinationSelected: (index) {
              setState(() {
                _selectedNavIndex = index;
              });
            },
          ),
        ),
      ),
    );
  }
}
