import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maxler_player/core/service/navigation/app_routes.dart';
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
import 'package:go_router/go_router.dart';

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
      value: AppSystemBarStyle.styleFor(context),
      child: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        behavior: HitTestBehavior.translucent,
        child: Scaffold(
          backgroundColor: appColors.surface,
          body: SafeArea(
            bottom: false,
            child: Column(
              children: [
                // Top Bar container managing dynamic header title across all tabs
                MainTopBar(
                  title: _getTopBarTitle(context),
                  onProfilePressed: () {
                    context.push(AppRoutes.profile);
                  },
                  onQuickActionsPressed: () {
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

                      // Tab 2: Videos Deck
                      const VideosScreen(),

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
                      previous.activePlayingTrack != current.activePlayingTrack ||
                      previous.isAudioPlaying != current.isAudioPlaying ||
                      previous.isFirstRunEmpty != current.isFirstRunEmpty,
                  builder: (context, state) {
                    final activeTrack = state.activePlayingTrack;

                    return MainMiniPlayer(
                      hasActiveTrack: activeTrack != null,
                      isPlaying: state.isAudioPlaying,
                      title: activeTrack?.title ?? 'Aura Nova',
                      artist: activeTrack?.artist ?? 'Aura Nova',
                      format: activeTrack?.fileFormat.toUpperCase() ?? 'FLAC',
                      audioSpec:
                          activeTrack?.formattedAudioSpec ?? '24-bit / 96kHz',
                      onTap: () {
                        context.push(AppRoutes.player);
                      },
                      onPlayPausePressed: () {
                        context
                            .read<HomeBloc>()
                            .add(const HomeEvent.togglePlayPause());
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
