import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:maxler_player/core/service/media/impl/local_audio_service_impl.dart';
import 'package:mocktail/mocktail.dart';
import 'package:on_audio_query/on_audio_query.dart';

class MockOnAudioQuery extends Mock implements OnAudioQuery {}

void main() {
  test('Concurrent callers share a scan and rescan replaces it', () async {
    final query = MockOnAudioQuery();
    final service = LocalAudioServiceImpl(query);
    final original = Completer<List<SongModel>>();
    final refreshed = Completer<List<SongModel>>();
    var scanCount = 0;

    when(query.permissionsStatus).thenAnswer((_) async => true);
    when(
      () => query.querySongs(
        sortType: SongSortType.DATE_ADDED,
        orderType: OrderType.DESC_OR_GREATER,
        uriType: UriType.EXTERNAL,
        ignoreCase: true,
      ),
    ).thenAnswer((_) => ++scanCount == 1 ? original.future : refreshed.future);

    final homeTracks = service.getAudioTracks();
    final historyTracks = service.getAudioTracks();
    await Future<void>.delayed(Duration.zero);
    expect(scanCount, 1);

    service.clearCache();
    final newTracks = service.getAudioTracks();
    await Future<void>.delayed(Duration.zero);
    expect(scanCount, 2);

    refreshed.complete([_song(2)]);
    expect((await newTracks).single.id, 2);
    original.complete([_song(1)]);
    expect((await homeTracks).single.id, 1);
    expect((await historyTracks).single.id, 1);
    expect((await service.getAudioTracks()).single.id, 2);
    expect(scanCount, 2);
  });
}

SongModel _song(int id) => SongModel({
  '_id': id,
  '_data': '/test-media/$id.mp3',
  '_size': 1,
  'title': 'Track $id',
  'file_extension': 'mp3',
});
