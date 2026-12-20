abstract final class ApiEndpoints {
  static const String audiusBaseUrl = 'https://api.audius.co/v1';

  // Tracks
  static const String trendingTracks = '/tracks/trending';
  static const String searchTracks = '/tracks/search';
  static const String recommendedTracks = '/tracks/recommended';

  // Artists
  static const String topArtists = '/users/top';
  static const String trendingUsers = '/users/trending';
  static const String searchUsers = '/users/search';

  static String artistTracks(String artistId) => '/users/$artistId/tracks';

  // Playlists
  static const String trendingPlaylists = '/playlists/trending';

  static String playlistTracks(String playlistId) =>
      '/playlists/$playlistId/tracks';

  // Streaming
  static String streamTrack(String trackId) => '/tracks/$trackId/stream';
}
