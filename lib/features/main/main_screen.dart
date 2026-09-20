import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maxler_player/core/theme/system/app_system_bar_style.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/features/home/screens/bloc/home_bloc.dart';
import 'package:maxler_player/features/home/screens/home_screen.dart';
import 'package:maxler_player/features/main/widgets/main_bottom_nav_bar.dart';
import 'package:maxler_player/features/main/widgets/main_mini_player.dart';
import 'package:maxler_player/features/main/widgets/main_top_bar.dart';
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

  String _getTopBarTitle(BuildContext context) {
    switch (_selectedNavIndex) {
      case 0:
        return context.l10n.homeTitle;
      case 1:
        return context.l10n.navMusic;
      case 2:
        return context.l10n.navVideos;
      case 3:
        return context.l10n.navPlaylists;
      case 4:
        return context.l10n.navSettings;
      default:
        return context.l10n.homeTitle;
    }
  }

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppSystemBarStyle.dark,
      child: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          final activeTrack = state.activePlayingTrack;

          return Scaffold(
            backgroundColor: appColors.surface,
            body: SafeArea(
              bottom: false,
              child: Column(
                children: [
                  // Top Bar container managing dynamic header title
                  MainTopBar(
                    title: _getTopBarTitle(context),
                    onSearchPressed: () {
                      // Handle global search
                    },
                    onFilterPressed: () {
                      // Toggle between empty first-run & populated states
                      context
                          .read<HomeBloc>()
                          .add(const HomeEvent.toggleDisplayMode());
                    },
                    onProfilePressed: () {
                      // Handle profile action
                    },
                  ),

                  // Indexed Stack displaying active tab page body
                  Expanded(
                    child: IndexedStack(
                      index: _selectedNavIndex,
                      children: [
                        // Tab 0: Home Dashboard Body
                        const HomeScreen(),

                        // Tab 1: Music Library
                        MusicScreen(
                          onPlayTrack: () {
                            context
                                .read<HomeBloc>()
                                .add(const HomeEvent.scanDeviceStorage());
                          },
                        ),

                        // Tab 2: Videos Deck
                        const VideosScreen(),

                        // Tab 3: Playlists & Queue
                        const PlaylistsScreen(),

                        // Tab 4: Settings & DSP Engine
                        const SettingsScreen(),
                      ],
                    ),
                  ),

                  // Floating Mini Player Bar with Real Play/Pause Control
                  MainMiniPlayer(
                    hasActiveTrack: activeTrack != null,
                    isPlaying: state.isAudioPlaying,
                    title: activeTrack?.title ?? 'Aura Nova',
                    artist: activeTrack?.artist ?? 'Aura Nova',
                    format: activeTrack?.fileFormat.toUpperCase() ?? 'FLAC',
                    audioSpec: activeTrack?.formattedAudioSpec ?? '24-bit / 96kHz',
                    onTap: () {
                      // Open full player view
                    },
                    onPlayPausePressed: () {
                      context
                          .read<HomeBloc>()
                          .add(const HomeEvent.togglePlayPause());
                    },
                    onSelectTrackPressed: () {
                      context
                          .read<HomeBloc>()
                          .add(const HomeEvent.scanDeviceStorage());
                    },
                  ),
                ],
              ),
            ),

            // Bottom Navigation Bar
            bottomNavigationBar: MainBottomNavBar(
              selectedIndex: _selectedNavIndex,
              onDestinationSelected: (index) {
                setState(() {
                  _selectedNavIndex = index;
                });
              },
            ),
          );
        },
      ),
    );
  }
}
