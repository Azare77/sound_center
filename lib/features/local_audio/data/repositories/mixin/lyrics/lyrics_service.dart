import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import 'package:sound_center/core/constants/constants.dart';
import 'package:sound_center/features/local_audio/domain/entities/lyrics.dart';

class LyricsService {
  static final LyricsService _instance = LyricsService._internal();

  factory LyricsService() => _instance;

  LyricsService._internal();

  static const String _baseUrl = 'https://lrclib.net/api';

  static const Map<String, String> _headers = {
    'User-Agent':
        'SoundCenter/$VERSION_NAME (https://github.com/your-username/sound-center)',
  };
  final Map<String, Lyrics?> _lyrics = {};

  /// Search lyrics by track information
  Future<List<Lyrics>> search({
    required String title,
    String? artist,
    String? album,
  }) async {
    final uri = Uri.parse('$_baseUrl/search').replace(
      queryParameters: {
        'track_name': title,
        if (artist != null && artist.isNotEmpty) 'artist_name': artist,
        if (album != null && album.isNotEmpty) 'album_name': album,
      },
    );

    final response = await http.get(uri, headers: _headers);

    if (response.statusCode != 200) {
      throw Exception('Lyrics search failed: ${response.statusCode}');
    }

    final List data = jsonDecode(utf8.decode(response.bodyBytes));

    return data.map((e) => Lyrics.fromJson(e)).toList();
  }

  /// Get best matching lyrics

  Future<Lyrics?> getLyrics(
    String title,
    String artist,
    String? album,
    int? duration,
    bool force,
  ) async {
    final key = '$title-$artist-$album-$duration';

    if (_lyrics.containsKey(key) && !force) {
      return _lyrics[key];
    }

    Future<Lyrics?> fetch(int? seconds) async {
      final uri = Uri.parse('$_baseUrl/get').replace(
        queryParameters: {
          'track_name': title,
          'artist_name': artist,
          if (album != null && album.isNotEmpty) 'album_name': album,
          if (seconds != null && seconds > 0) 'duration': seconds.toString(),
        },
      );

      final response = await http.get(uri, headers: _headers);

      if (response.statusCode == 404) return null;

      if (response.statusCode != 200) {
        debugPrint('Lyrics request failed: ${response.statusCode}');
        return null;
      }

      return Lyrics.fromJson(jsonDecode(utf8.decode(response.bodyBytes)));
    }

    // TODO: remove this margin after fix by LRCLIB
    try {
      var result = await fetch(duration);

      if (result == null && duration != null && duration > 0) {
        result = await fetch(duration + 1);
      }
      if (result == null && duration != null && duration > 1) {
        result = await fetch(duration - 1);
      }
      _lyrics[key] = result;
      return result;
    } catch (e) {
      debugPrint('Lyrics request error: $e');
      return null;
    }
  }

  /// Get lyrics by ID
  Future<Lyrics> getById(int id) async {
    final response = await http.get(
      Uri.parse('$_baseUrl/get/$id'),
      headers: _headers,
    );

    if (response.statusCode != 200) {
      throw Exception('Lyrics request failed: ${response.statusCode}');
    }

    return Lyrics.fromJson(jsonDecode(utf8.decode(response.bodyBytes)));
  }
}
