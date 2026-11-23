import 'package:sound_center/database/drift/database.dart';
import 'package:sound_center/features/local_audio/data/repositories/mixin/lyrics/lyrics_service.dart';
import 'package:sound_center/features/local_audio/domain/entities/audio.dart';
import 'package:sound_center/features/local_audio/domain/entities/lyrics.dart';

mixin LyricsOperations {
  final AppDatabase database = AppDatabase();
  final LyricsService _service = LyricsService();

  Future<Lyrics?> getLyrics({
    required AudioEntity audio,
    bool force = false,
  }) async {
    return await _service.getLyrics(
      audio.title,
      audio.artist,
      audio.album,
      audio.duration ~/ 1000,
      force,
    );
  }

  Future<bool> saveLyric({required int audioId, required Lyrics lyric}) async {
    return true;
  }

  Future<Lyrics?> getLyric(int audioId) async {
    return null;
  }

  Future<void> cleanupLyrics(List<AudioEntity> audios) async {}
}
