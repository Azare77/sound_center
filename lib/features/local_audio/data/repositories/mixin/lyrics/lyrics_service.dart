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
    String key = '$title-$artist-$album-$duration';
    if (_lyrics.containsKey(key) && !force) return _lyrics[key];

    try {
      final uri = Uri.parse('$_baseUrl/get').replace(
        queryParameters: {
          'track_name': title,
          'artist_name': artist,
          if (album != null && album.isNotEmpty) 'album_name': album,
          if (duration != null && duration > 0) 'duration': duration.toString(),
        },
      );

      final response = await http.get(uri, headers: _headers);

      if (response.statusCode == 404) {
        _lyrics[key] = null;
        return null;
      }

      if (response.statusCode != 200) {
        debugPrint('Lyrics request failed: ${response.statusCode}');
        return null;
      }
      final result = Lyrics.fromJson(
        jsonDecode(utf8.decode(response.bodyBytes)),
      );
      _lyrics[key] = result;
      return result;
    } catch (_) {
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
