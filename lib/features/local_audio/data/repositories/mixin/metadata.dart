import 'dart:io';

import 'package:audio_metadata_reader/audio_metadata_reader.dart';
import 'package:audio_metadata_reader/src/parsers/containers/riff.dart';
import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sound_center/features/local_audio/data/repositories/mixin/metadata/acoust_id.dart';
import 'package:sound_center/features/local_audio/data/repositories/mixin/metadata/channel.dart';
import 'package:sound_center/features/local_audio/data/repositories/mixin/metadata/finger_print.dart';
import 'package:sound_center/features/local_audio/domain/entities/audio.dart';

mixin MetadataOperations {
  Future<AudioEntity?> getMetadata(
    AudioEntity audio,
    Function(int) onStepChanged,
  ) async {
    onStepChanged.call(0);
    final fingerprintData = await FingerprintService.generateFingerprint(audio);
    final acoustId = AcoustId();

    try {
      final metadata = await acoustId.lookupMetadata(
        fingerprint: fingerprintData.fingerprint,
        duration: fingerprintData.duration,
        onStepChanged: onStepChanged,
      );
      if (metadata == null) return null;
      return audio.copyWith(
        title: metadata.title,
        artist: metadata.artists.isNotEmpty
            ? metadata.artists.join(', ')
            : metadata.albumArtist,
        album: metadata.album,
        year: metadata.releaseYear,
        trackNum: metadata.trackNumber,
        genres: metadata.genres.isNotEmpty
            ? metadata.genres
            : metadata.albumGenres,
        genre:
            metadata.genre ??
            metadata.genres.firstOrNull ??
            metadata.albumGenres.firstOrNull,
        cover: metadata.coverBytes,
      );
    } catch (e) {
      rethrow;
    } finally {
      acoustId.dispose();
      fingerprintData.chromaprint.dispose();
    }
  }

  Future<AudioEntity?> getItunesMetadata(
    AudioEntity audio, {
    String? title,
    String? artist,
    String? album,
  }) async {
    final acoustId = AcoustId();
    try {
      final metadata = await acoustId.lookupItunesMetadata(
        title ?? audio.title,
        artist ?? audio.artist,
        album ?? audio.album,
      );
      if (metadata == null) return null;
      return audio.copyWith(
        title: metadata.title,
        artist: metadata.artists.isNotEmpty
            ? metadata.artists.join(',')
            : metadata.albumArtist,
        album: metadata.album,
        year: metadata.releaseYear,
        trackNum: metadata.trackNumber,
        genres: metadata.genres.isNotEmpty
            ? metadata.genres
            : metadata.albumGenres,
        genre:
            metadata.genre ??
            metadata.genres.firstOrNull ??
            metadata.albumGenres.firstOrNull,
        cover: metadata.coverBytes,
      );
    } catch (e) {
      rethrow;
    } finally {
      acoustId.dispose();
    }
  }

  Future<Uint8List?> getCover({
    required String? title,
    required String? artist,
    required String? album,
  }) async {
    final acoustId = AcoustId();
    return await acoustId.loadItunesCoverArt(title, artist, album);
  }

  Future<void> saveMetadata({
    required AudioEntity audio,
    Uint8List? coverBytes,
  }) async {
    final uri = audio.uri;

    if (uri == null || uri.isEmpty) {
      throw Exception('Audio content URI is unavailable');
    }

    final original = File(audio.path);

    if (!await original.exists()) {
      throw Exception('Audio file does not exist');
    }

    // Linux
    if (Platform.isLinux) {
      await compute(_generateTagInBackground, {
        'filePath': original.path,
        'title': audio.title,
        'artist': audio.artist,
        'album': audio.album,
        'genres': audio.genres,
        'year': audio.year,
        'trackNum': audio.trackNum,
        'coverBytes': coverBytes,
      });

      return;
    }

    // Android
    final tempDir = await getTemporaryDirectory();
    final extension = p.extension(audio.path);

    final tempFile = File(
      p.join(tempDir.path, 'metadata_${audio.id}$extension'),
    );

    try {
      await original.copy(tempFile.path);

      await compute(_generateTagInBackground, {
        'filePath': tempFile.path,
        'title': audio.title,
        'artist': audio.artist,
        'album': audio.album,
        'genres': audio.genres,
        'year': audio.year,
        'trackNum': audio.trackNum,
        'coverBytes': coverBytes,
      });

      if (!await tempFile.exists() || await tempFile.length() == 0) {
        throw Exception('Metadata output file is invalid');
      }

      final editedBytes = await tempFile.readAsBytes();
      final writer = ScopedStorageWriter();

      final preGranted = await writer.requestWriteAccess(uri);

      if (!preGranted) {
        throw Exception('Write permission denied');
      }

      final success = await writer.writeBytes(uri, editedBytes);

      if (!success) {
        throw Exception('Failed to save metadata or permission denied');
      }
    } finally {
      if (await tempFile.exists()) {
        await tempFile.delete();
      }
    }
  }
}

void _generateTagInBackground(Map<String, dynamic> params) {
  final file = File(params['filePath'] as String);

  final reader = file.openSync();

  final bool hasExistingTag;

  try {
    hasExistingTag =
        ApeParser.canUserParser(reader) ||
        MP3Parser.hasID3v1Tag(reader) ||
        MP3Parser.hasID3v2Tag(reader) ||
        RiffParser.canUserParser(reader) ||
        MP4Parser.canUserParser(reader) ||
        FlacParser.canUserParser(reader);
  } finally {
    reader.closeSync();
  }

  if (!hasExistingTag || Platform.isLinux) {
    Id3v4Writer().write(
      file,
      Mp3Metadata()
        ..songName = params['title']
        ..originalArtist = params['artist']
        ..album = params['album'],
    );
  }

  updateMetadata(file, (metadata) {
    metadata.setTitle(params['title']);
    metadata.setArtist(params['artist']);
    metadata.setAlbum(params['album']);

    final genres = params['genres'];

    if (genres != null) {
      metadata.setGenres(List<String>.from(genres));
    }

    final year = int.tryParse(params['year']);

    if (year != null) {
      metadata.setYear(DateTime(year));
    }

    metadata.setTrackNumber(params['trackNum']);

    final coverBytes = params['coverBytes'] as Uint8List?;

    if (coverBytes != null) {
      metadata.setPictures([
        Picture(coverBytes, 'image/jpeg', PictureType.coverFront),
      ]);
    }
  });
}
