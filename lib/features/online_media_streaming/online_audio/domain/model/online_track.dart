import 'package:equatable/equatable.dart';

class OnlineTrack extends Equatable {
  final String id;
  final String title;
  final String artistName;
  final String? artistId;
  final String? artistHandle;
  final String? genre;
  final int durationMs;
  final String? artworkUrl;
  final String? description;
  final int playCount;
  final int favoriteCount;
  final String streamUrl;

  const OnlineTrack({
    required this.id,
    required this.title,
    required this.artistName,
    this.artistId,
    this.artistHandle,
    this.genre,
    required this.durationMs,
    this.artworkUrl,
    this.description,
    this.playCount = 0,
    this.favoriteCount = 0,
    required this.streamUrl,
  });

  @override
  List<Object?> get props => [
        id,
        title,
        artistName,
        artistId,
        artistHandle,
        genre,
        durationMs,
        artworkUrl,
        description,
        playCount,
        favoriteCount,
        streamUrl,
      ];
}
