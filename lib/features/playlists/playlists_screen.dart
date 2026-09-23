import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:maxler_player/core/helpers/helpers.dart';
import 'package:maxler_player/core/service/navigation/app_routes.dart';
import 'package:maxler_player/features/playlists/bloc/playlists_bloc.dart';
import 'package:maxler_player/features/playlists/bloc/playlists_event.dart';
import 'package:maxler_player/features/playlists/bloc/playlists_state.dart';
import 'package:maxler_player/features/playlists/widgets/widgets.dart';

class PlaylistsScreen extends StatelessWidget {
  const PlaylistsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PlaylistsBloc, PlaylistsState>(
      builder: (context, state) {
        final playlistsBloc = context.read<PlaylistsBloc>();

        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Smart Crates Section (✨ Smart Crates | ON-DEVICE)
              SmartCratesSection(
                onCrateTap: (crateId) {
                  if (crateId == 'favorites') {
                    context.push(AppRoutes.favorites);
                  } else if (crateId == 'most_played') {
                    context.push(AppRoutes.mostPlayed);
                  } else if (crateId == 'recently_added') {
                    context.push(AppRoutes.recentlyAdded);
                  } else if (crateId == 'hi_res') {
                    context.push(AppRoutes.hiRes);
                  }
                },
              ),
              verticalSpacing(24),

              // Local Metadata Backup Card
              PlaylistsBackupCard(
                onBackupTap: () {
                  playlistsBloc.add(const PlaylistsEvent.backupMetadata());
                },
              ),
              verticalSpacing(24),
            ],
          ),
        );
      },
    );
  }
}
