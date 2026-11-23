import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sound_center/database/drift/database.dart';

class Lyrics {
  final int id;
  final String title;
  final String artist;
  final String album;
  final double duration;
  final bool instrumental;
  final bool hasWordSync;
  final String? plainLyrics;
  final String? syncedLyrics;
  final List<LyricLine> syncedLyricsList;
  final List<LyricLine> plainLyricsList;
  final String? lyricsFile;

  Lyrics({
    required this.id,
    required this.title,
    required this.artist,
    required this.album,
    required this.duration,
    required this.instrumental,
    required this.hasWordSync,
    required this.syncedLyricsList,
    required this.plainLyricsList,
    this.plainLyrics,
    this.syncedLyrics,
    this.lyricsFile,
  });

  factory Lyrics.fromJson(Map<String, dynamic> json) {
    List<LyricLine> parseLrc(String? lrc) {
      if (lrc == null || lrc.isEmpty) return [];
      try {
        final regex = RegExp(r'\[(\d{2}):(\d{2})(?:\.(\d{1,3}))?\]');
        final result = <LyricLine>[];
        for (final line in lrc.split('\n')) {
          final matches = regex.allMatches(line).toList();
          if (matches.isEmpty) continue;
          final text = line.replaceAll(regex, '').trim();
          if (text.isEmpty) continue;
          for (final m in matches) {
            result.add(
              LyricLine(
                Duration(
                  minutes: int.parse(m.group(1)!),
                  seconds: int.parse(m.group(2)!),
                  milliseconds: int.parse((m.group(3) ?? '0').padRight(3, '0')),
                ),
                text,
              ),
            );
          }
        }
        result.sort((a, b) => a.time.compareTo(b.time));
        return result;
      } catch (e) {
        debugPrint("parseLrc error: $e");
        return [];
      }
    }

    return Lyrics(
      id: (json['id'] as num?)?.toInt() ?? -1,
      title: json['trackName'] ?? json['name'] ?? '',
      artist: json['artistName'] ?? '',
      album: json['albumName'] ?? '',
      duration: (json['duration'] as num?)?.toDouble() ?? 0,
      instrumental: json['instrumental'] as bool? ?? false,
      hasWordSync: json['hasWordSync'] as bool? ?? false,
      plainLyrics: json['plainLyrics'] as String?,
      syncedLyrics: json['syncedLyrics'] as String?,
      lyricsFile: json['lyricsfile'] as String?,
      syncedLyricsList: parseLrc(json['syncedLyrics'] as String?),
      plainLyricsList:
          (json['plainLyrics'] as String?)
              ?.split('\n')
              .where((l) => l.trim().isNotEmpty)
              .map((l) => LyricLine(Duration.zero, l.trim()))
              .toList() ??
          [],
    );
  }

  LyricsTableCompanion toDrift(int audioId) {
    return LyricsTableCompanion(
      audioId: Value(audioId),
      lyrics: Value(
        jsonEncode({
          'id': id,
          'title': title,
          'artist': artist,
          'album': album,
          'duration': duration,
          'instrumental': instrumental,
          'hasWordSync': hasWordSync,
          'plainLyrics': plainLyrics,
          'syncedLyrics': syncedLyrics,
          'lyricsFile': lyricsFile,
        }),
      ),
    );
  }

  factory Lyrics.fromDrift(LyricsTableData data) {
    return Lyrics.fromJson(jsonDecode(data.lyrics) as Map<String, dynamic>);
  }
}

class LyricLine {
  final Duration time;
  final String text;

  const LyricLine(this.time, this.text);
}
