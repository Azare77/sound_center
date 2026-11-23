import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

// ignore: depend_on_referenced_packages
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sound_center/core/constants/constants.dart';

import 'cloud/cloud_history.dart';
import 'local/favorite.dart';
import 'local/lyrics.dart';
import 'local/playlist.dart';
import 'podcast/download.dart';
import 'podcast/subscription.dart';
import 'stream/stream_subscription.dart';

part 'database.g.dart';

@DriftDatabase(
  tables: [
    PlaylistTable,
    PlaylistItemTable,
    SubscriptionTable,
    DownloadTable,
    StreamSubscriptionTable,
    CloudHistoryTable,
    FavoriteTable,
    LyricsTable,
  ],
)
class AppDatabase extends _$AppDatabase {
  static final AppDatabase _instance = AppDatabase._internal();

  factory AppDatabase() => _instance;

  AppDatabase._internal() : super(_openConnectionSync());

  @override
  int get schemaVersion => 6;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator m) async {
      await m.createAll();
    },
    onUpgrade: (Migrator m, int from, int to) async {
      if (from < 2) {
        await m.createTable(streamSubscriptionTable);
      }
      if (from < 3) {
        await m.addColumn(
          streamSubscriptionTable,
          streamSubscriptionTable.cover,
        );
        await m.addColumn(
          streamSubscriptionTable,
          streamSubscriptionTable.uuid,
        );
        await customStatement('''
        CREATE UNIQUE INDEX stream_subscription_uuid_unique
        ON stream_subscription_table(uuid)
        WHERE uuid IS NOT NULL;
      ''');
      }
      if (from < 4) {
        await m.createTable(cloudHistoryTable);
      }
      if (from < 5) {
        final count = await playlistTable.count().getSingle();
        if (count == 0) {
          await m.drop(playlistTable);
        }
        await m.createTable(favoriteTable);
        await m.createTable(playlistTable);
        await m.createTable(playlistItemTable);
      }
      if (from < 6) {
        await m.createTable(lyricsTable);
      }
    },
  );

  static QueryExecutor _openConnectionSync() {
    // Call the synchronous method to get the database path
    final dbPath = getDatabasePath();
    return driftDatabase(
      name: 'audio_db',
      native: DriftNativeOptions(databaseDirectory: () async => dbPath),
    );
  }

  static Future<String> getDatabasePath() async {
    if (Platform.isLinux) {
      // Get the home directory for Linux
      final homeDir = Directory(Platform.environment['HOME']!);
      // Create the .config/app_name directory
      final configDir = Directory(p.join(homeDir.path, APP_DB_FOLDER_LINUX));
      if (!await configDir.exists()) {
        await configDir.create(recursive: true);
      }
      // Return the path for the database file
      return p.join(configDir.path);
    } else {
      // For other platforms, use the application documents directory
      final documentsDir = await getApplicationDocumentsDirectory();
      return documentsDir.path;
    }
  }
}
