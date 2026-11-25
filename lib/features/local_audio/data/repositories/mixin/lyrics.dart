import 'package:sound_center/database/drift/database.dart';
import 'package:sound_center/features/local_audio/data/repositories/mixin/lyrics/lyrics_service.dart';
import 'package:sound_center/features/local_audio/domain/entities/audio.dart';
import 'package:sound_center/features/local_audio/domain/entities/lyrics.dart';

mixin LyricsOperations {
  final AppDatabase database = AppDatabase();
  final LyricsService _service = LyricsService();

  Future<Lyrics?> getLyrics(AudioEntity audio, bool force) async {
    final lyrics = await _service.getLyrics(
      audio.title,
      audio.artist,
      audio.album,
      audio.duration ~/ 1000,
      force,
    );
    if (lyrics != null) await saveLyric(audioId: audio.id, lyrics: lyrics);
    return lyrics;
  }

  Future<bool> saveLyric({required int audioId, required Lyrics lyrics}) async {
    await database
        .into(database.lyricsTable)
        .insertOnConflictUpdate(lyrics.toDrift(audioId));
    return true;
  }

  Future<Lyrics?> getCachedLyrics(int audioId) async {
    final row = await (database.select(
      database.lyricsTable,
    )..where((t) => t.audioId.equals(audioId))).getSingleOrNull();

    final lyrics = row == null ? null : Lyrics.fromDrift(row);
    return lyrics;
  }

  Future<void> deleteCachedLyrics(int audioId) async {
    await (database.delete(
      database.lyricsTable,
    )..where((t) => t.audioId.equals(audioId))).go();
  }

  Future<void> cleanupLyrics(List<AudioEntity> audios) async {
    final existingAudioIds = audios.map((audio) => audio.id).toSet();

    await database.transaction(() async {
      if (existingAudioIds.isEmpty) {
        await database.delete(database.lyricsTable).go();
        return;
      }

      await (database.delete(
        database.lyricsTable,
      )..where((t) => t.audioId.isNotIn(existingAudioIds))).go();
    });
  }
}
