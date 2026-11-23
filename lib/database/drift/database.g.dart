// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $PlaylistTableTable extends PlaylistTable
    with TableInfo<$PlaylistTableTable, PlaylistTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlaylistTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _orderMeta = const VerificationMeta('order');
  @override
  late final GeneratedColumn<int> order = GeneratedColumn<int>(
    'order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, createdAt, title, order];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'playlist_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<PlaylistTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('order')) {
      context.handle(
        _orderMeta,
        order.isAcceptableOrUnknown(data['order']!, _orderMeta),
      );
    } else if (isInserting) {
      context.missing(_orderMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PlaylistTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PlaylistTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      order: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}order'],
      )!,
    );
  }

  @override
  $PlaylistTableTable createAlias(String alias) {
    return $PlaylistTableTable(attachedDatabase, alias);
  }
}

class PlaylistTableData extends DataClass
    implements Insertable<PlaylistTableData> {
  final int id;
  final DateTime createdAt;
  final String title;
  final int order;
  const PlaylistTableData({
    required this.id,
    required this.createdAt,
    required this.title,
    required this.order,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['title'] = Variable<String>(title);
    map['order'] = Variable<int>(order);
    return map;
  }

  PlaylistTableCompanion toCompanion(bool nullToAbsent) {
    return PlaylistTableCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      title: Value(title),
      order: Value(order),
    );
  }

  factory PlaylistTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PlaylistTableData(
      id: serializer.fromJson<int>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      title: serializer.fromJson<String>(json['title']),
      order: serializer.fromJson<int>(json['order']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'title': serializer.toJson<String>(title),
      'order': serializer.toJson<int>(order),
    };
  }

  PlaylistTableData copyWith({
    int? id,
    DateTime? createdAt,
    String? title,
    int? order,
  }) => PlaylistTableData(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    title: title ?? this.title,
    order: order ?? this.order,
  );
  PlaylistTableData copyWithCompanion(PlaylistTableCompanion data) {
    return PlaylistTableData(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      title: data.title.present ? data.title.value : this.title,
      order: data.order.present ? data.order.value : this.order,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PlaylistTableData(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('title: $title, ')
          ..write('order: $order')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, createdAt, title, order);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlaylistTableData &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.title == this.title &&
          other.order == this.order);
}

class PlaylistTableCompanion extends UpdateCompanion<PlaylistTableData> {
  final Value<int> id;
  final Value<DateTime> createdAt;
  final Value<String> title;
  final Value<int> order;
  const PlaylistTableCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.title = const Value.absent(),
    this.order = const Value.absent(),
  });
  PlaylistTableCompanion.insert({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    required String title,
    required int order,
  }) : title = Value(title),
       order = Value(order);
  static Insertable<PlaylistTableData> custom({
    Expression<int>? id,
    Expression<DateTime>? createdAt,
    Expression<String>? title,
    Expression<int>? order,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (title != null) 'title': title,
      if (order != null) 'order': order,
    });
  }

  PlaylistTableCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? createdAt,
    Value<String>? title,
    Value<int>? order,
  }) {
    return PlaylistTableCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      title: title ?? this.title,
      order: order ?? this.order,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (order.present) {
      map['order'] = Variable<int>(order.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlaylistTableCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('title: $title, ')
          ..write('order: $order')
          ..write(')'))
        .toString();
  }
}

class $PlaylistItemTableTable extends PlaylistItemTable
    with TableInfo<$PlaylistItemTableTable, PlaylistItemTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlaylistItemTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _playlistIdMeta = const VerificationMeta(
    'playlistId',
  );
  @override
  late final GeneratedColumn<int> playlistId = GeneratedColumn<int>(
    'playlist_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES playlist_table (id)',
    ),
  );
  static const VerificationMeta _audioIdMeta = const VerificationMeta(
    'audioId',
  );
  @override
  late final GeneratedColumn<int> audioId = GeneratedColumn<int>(
    'audio_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _orderMeta = const VerificationMeta('order');
  @override
  late final GeneratedColumn<int> order = GeneratedColumn<int>(
    'order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    playlistId,
    audioId,
    order,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'playlist_item_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<PlaylistItemTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('playlist_id')) {
      context.handle(
        _playlistIdMeta,
        playlistId.isAcceptableOrUnknown(data['playlist_id']!, _playlistIdMeta),
      );
    } else if (isInserting) {
      context.missing(_playlistIdMeta);
    }
    if (data.containsKey('audio_id')) {
      context.handle(
        _audioIdMeta,
        audioId.isAcceptableOrUnknown(data['audio_id']!, _audioIdMeta),
      );
    } else if (isInserting) {
      context.missing(_audioIdMeta);
    }
    if (data.containsKey('order')) {
      context.handle(
        _orderMeta,
        order.isAcceptableOrUnknown(data['order']!, _orderMeta),
      );
    } else if (isInserting) {
      context.missing(_orderMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PlaylistItemTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PlaylistItemTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      playlistId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}playlist_id'],
      )!,
      audioId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}audio_id'],
      )!,
      order: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}order'],
      )!,
    );
  }

  @override
  $PlaylistItemTableTable createAlias(String alias) {
    return $PlaylistItemTableTable(attachedDatabase, alias);
  }
}

class PlaylistItemTableData extends DataClass
    implements Insertable<PlaylistItemTableData> {
  final int id;
  final DateTime createdAt;
  final int playlistId;
  final int audioId;
  final int order;
  const PlaylistItemTableData({
    required this.id,
    required this.createdAt,
    required this.playlistId,
    required this.audioId,
    required this.order,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['playlist_id'] = Variable<int>(playlistId);
    map['audio_id'] = Variable<int>(audioId);
    map['order'] = Variable<int>(order);
    return map;
  }

  PlaylistItemTableCompanion toCompanion(bool nullToAbsent) {
    return PlaylistItemTableCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      playlistId: Value(playlistId),
      audioId: Value(audioId),
      order: Value(order),
    );
  }

  factory PlaylistItemTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PlaylistItemTableData(
      id: serializer.fromJson<int>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      playlistId: serializer.fromJson<int>(json['playlistId']),
      audioId: serializer.fromJson<int>(json['audioId']),
      order: serializer.fromJson<int>(json['order']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'playlistId': serializer.toJson<int>(playlistId),
      'audioId': serializer.toJson<int>(audioId),
      'order': serializer.toJson<int>(order),
    };
  }

  PlaylistItemTableData copyWith({
    int? id,
    DateTime? createdAt,
    int? playlistId,
    int? audioId,
    int? order,
  }) => PlaylistItemTableData(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    playlistId: playlistId ?? this.playlistId,
    audioId: audioId ?? this.audioId,
    order: order ?? this.order,
  );
  PlaylistItemTableData copyWithCompanion(PlaylistItemTableCompanion data) {
    return PlaylistItemTableData(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      playlistId: data.playlistId.present
          ? data.playlistId.value
          : this.playlistId,
      audioId: data.audioId.present ? data.audioId.value : this.audioId,
      order: data.order.present ? data.order.value : this.order,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PlaylistItemTableData(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('playlistId: $playlistId, ')
          ..write('audioId: $audioId, ')
          ..write('order: $order')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, createdAt, playlistId, audioId, order);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlaylistItemTableData &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.playlistId == this.playlistId &&
          other.audioId == this.audioId &&
          other.order == this.order);
}

class PlaylistItemTableCompanion
    extends UpdateCompanion<PlaylistItemTableData> {
  final Value<int> id;
  final Value<DateTime> createdAt;
  final Value<int> playlistId;
  final Value<int> audioId;
  final Value<int> order;
  const PlaylistItemTableCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.playlistId = const Value.absent(),
    this.audioId = const Value.absent(),
    this.order = const Value.absent(),
  });
  PlaylistItemTableCompanion.insert({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    required int playlistId,
    required int audioId,
    required int order,
  }) : playlistId = Value(playlistId),
       audioId = Value(audioId),
       order = Value(order);
  static Insertable<PlaylistItemTableData> custom({
    Expression<int>? id,
    Expression<DateTime>? createdAt,
    Expression<int>? playlistId,
    Expression<int>? audioId,
    Expression<int>? order,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (playlistId != null) 'playlist_id': playlistId,
      if (audioId != null) 'audio_id': audioId,
      if (order != null) 'order': order,
    });
  }

  PlaylistItemTableCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? createdAt,
    Value<int>? playlistId,
    Value<int>? audioId,
    Value<int>? order,
  }) {
    return PlaylistItemTableCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      playlistId: playlistId ?? this.playlistId,
      audioId: audioId ?? this.audioId,
      order: order ?? this.order,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (playlistId.present) {
      map['playlist_id'] = Variable<int>(playlistId.value);
    }
    if (audioId.present) {
      map['audio_id'] = Variable<int>(audioId.value);
    }
    if (order.present) {
      map['order'] = Variable<int>(order.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlaylistItemTableCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('playlistId: $playlistId, ')
          ..write('audioId: $audioId, ')
          ..write('order: $order')
          ..write(')'))
        .toString();
  }
}

class $SubscriptionTableTable extends SubscriptionTable
    with TableInfo<$SubscriptionTableTable, SubscriptionTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SubscriptionTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _podcastIdMeta = const VerificationMeta(
    'podcastId',
  );
  @override
  late final GeneratedColumn<String> podcastId = GeneratedColumn<String>(
    'podcast_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _authorMeta = const VerificationMeta('author');
  @override
  late final GeneratedColumn<String> author = GeneratedColumn<String>(
    'author',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _artworkUrlMeta = const VerificationMeta(
    'artworkUrl',
  );
  @override
  late final GeneratedColumn<String> artworkUrl = GeneratedColumn<String>(
    'artwork_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _feedUrlMeta = const VerificationMeta(
    'feedUrl',
  );
  @override
  late final GeneratedColumn<String> feedUrl = GeneratedColumn<String>(
    'feed_url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalEpisodesMeta = const VerificationMeta(
    'totalEpisodes',
  );
  @override
  late final GeneratedColumn<int> totalEpisodes = GeneratedColumn<int>(
    'total_episodes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _subscribedAtMeta = const VerificationMeta(
    'subscribedAt',
  );
  @override
  late final GeneratedColumn<DateTime> subscribedAt = GeneratedColumn<DateTime>(
    'subscribed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _haveNewEpisodeMeta = const VerificationMeta(
    'haveNewEpisode',
  );
  @override
  late final GeneratedColumn<bool> haveNewEpisode = GeneratedColumn<bool>(
    'have_new_episode',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("have_new_episode" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _updateTimeMeta = const VerificationMeta(
    'updateTime',
  );
  @override
  late final GeneratedColumn<DateTime> updateTime = GeneratedColumn<DateTime>(
    'update_time',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _lastListenAtMeta = const VerificationMeta(
    'lastListenAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastListenAt = GeneratedColumn<DateTime>(
    'last_listen_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    podcastId,
    title,
    author,
    artworkUrl,
    feedUrl,
    totalEpisodes,
    subscribedAt,
    haveNewEpisode,
    updateTime,
    lastListenAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'subscription_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<SubscriptionTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('podcast_id')) {
      context.handle(
        _podcastIdMeta,
        podcastId.isAcceptableOrUnknown(data['podcast_id']!, _podcastIdMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('author')) {
      context.handle(
        _authorMeta,
        author.isAcceptableOrUnknown(data['author']!, _authorMeta),
      );
    }
    if (data.containsKey('artwork_url')) {
      context.handle(
        _artworkUrlMeta,
        artworkUrl.isAcceptableOrUnknown(data['artwork_url']!, _artworkUrlMeta),
      );
    }
    if (data.containsKey('feed_url')) {
      context.handle(
        _feedUrlMeta,
        feedUrl.isAcceptableOrUnknown(data['feed_url']!, _feedUrlMeta),
      );
    } else if (isInserting) {
      context.missing(_feedUrlMeta);
    }
    if (data.containsKey('total_episodes')) {
      context.handle(
        _totalEpisodesMeta,
        totalEpisodes.isAcceptableOrUnknown(
          data['total_episodes']!,
          _totalEpisodesMeta,
        ),
      );
    }
    if (data.containsKey('subscribed_at')) {
      context.handle(
        _subscribedAtMeta,
        subscribedAt.isAcceptableOrUnknown(
          data['subscribed_at']!,
          _subscribedAtMeta,
        ),
      );
    }
    if (data.containsKey('have_new_episode')) {
      context.handle(
        _haveNewEpisodeMeta,
        haveNewEpisode.isAcceptableOrUnknown(
          data['have_new_episode']!,
          _haveNewEpisodeMeta,
        ),
      );
    }
    if (data.containsKey('update_time')) {
      context.handle(
        _updateTimeMeta,
        updateTime.isAcceptableOrUnknown(data['update_time']!, _updateTimeMeta),
      );
    }
    if (data.containsKey('last_listen_at')) {
      context.handle(
        _lastListenAtMeta,
        lastListenAt.isAcceptableOrUnknown(
          data['last_listen_at']!,
          _lastListenAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SubscriptionTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SubscriptionTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      podcastId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}podcast_id'],
      ),
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      author: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}author'],
      ),
      artworkUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}artwork_url'],
      ),
      feedUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}feed_url'],
      )!,
      totalEpisodes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_episodes'],
      )!,
      subscribedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}subscribed_at'],
      )!,
      haveNewEpisode: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}have_new_episode'],
      )!,
      updateTime: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}update_time'],
      )!,
      lastListenAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_listen_at'],
      )!,
    );
  }

  @override
  $SubscriptionTableTable createAlias(String alias) {
    return $SubscriptionTableTable(attachedDatabase, alias);
  }
}

class SubscriptionTableData extends DataClass
    implements Insertable<SubscriptionTableData> {
  final int id;
  final DateTime createdAt;
  final String? podcastId;
  final String title;
  final String? author;
  final String? artworkUrl;
  final String feedUrl;
  final int totalEpisodes;
  final DateTime subscribedAt;
  final bool haveNewEpisode;
  final DateTime updateTime;
  final DateTime lastListenAt;
  const SubscriptionTableData({
    required this.id,
    required this.createdAt,
    this.podcastId,
    required this.title,
    this.author,
    this.artworkUrl,
    required this.feedUrl,
    required this.totalEpisodes,
    required this.subscribedAt,
    required this.haveNewEpisode,
    required this.updateTime,
    required this.lastListenAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || podcastId != null) {
      map['podcast_id'] = Variable<String>(podcastId);
    }
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || author != null) {
      map['author'] = Variable<String>(author);
    }
    if (!nullToAbsent || artworkUrl != null) {
      map['artwork_url'] = Variable<String>(artworkUrl);
    }
    map['feed_url'] = Variable<String>(feedUrl);
    map['total_episodes'] = Variable<int>(totalEpisodes);
    map['subscribed_at'] = Variable<DateTime>(subscribedAt);
    map['have_new_episode'] = Variable<bool>(haveNewEpisode);
    map['update_time'] = Variable<DateTime>(updateTime);
    map['last_listen_at'] = Variable<DateTime>(lastListenAt);
    return map;
  }

  SubscriptionTableCompanion toCompanion(bool nullToAbsent) {
    return SubscriptionTableCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      podcastId: podcastId == null && nullToAbsent
          ? const Value.absent()
          : Value(podcastId),
      title: Value(title),
      author: author == null && nullToAbsent
          ? const Value.absent()
          : Value(author),
      artworkUrl: artworkUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(artworkUrl),
      feedUrl: Value(feedUrl),
      totalEpisodes: Value(totalEpisodes),
      subscribedAt: Value(subscribedAt),
      haveNewEpisode: Value(haveNewEpisode),
      updateTime: Value(updateTime),
      lastListenAt: Value(lastListenAt),
    );
  }

  factory SubscriptionTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SubscriptionTableData(
      id: serializer.fromJson<int>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      podcastId: serializer.fromJson<String?>(json['podcastId']),
      title: serializer.fromJson<String>(json['title']),
      author: serializer.fromJson<String?>(json['author']),
      artworkUrl: serializer.fromJson<String?>(json['artworkUrl']),
      feedUrl: serializer.fromJson<String>(json['feedUrl']),
      totalEpisodes: serializer.fromJson<int>(json['totalEpisodes']),
      subscribedAt: serializer.fromJson<DateTime>(json['subscribedAt']),
      haveNewEpisode: serializer.fromJson<bool>(json['haveNewEpisode']),
      updateTime: serializer.fromJson<DateTime>(json['updateTime']),
      lastListenAt: serializer.fromJson<DateTime>(json['lastListenAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'podcastId': serializer.toJson<String?>(podcastId),
      'title': serializer.toJson<String>(title),
      'author': serializer.toJson<String?>(author),
      'artworkUrl': serializer.toJson<String?>(artworkUrl),
      'feedUrl': serializer.toJson<String>(feedUrl),
      'totalEpisodes': serializer.toJson<int>(totalEpisodes),
      'subscribedAt': serializer.toJson<DateTime>(subscribedAt),
      'haveNewEpisode': serializer.toJson<bool>(haveNewEpisode),
      'updateTime': serializer.toJson<DateTime>(updateTime),
      'lastListenAt': serializer.toJson<DateTime>(lastListenAt),
    };
  }

  SubscriptionTableData copyWith({
    int? id,
    DateTime? createdAt,
    Value<String?> podcastId = const Value.absent(),
    String? title,
    Value<String?> author = const Value.absent(),
    Value<String?> artworkUrl = const Value.absent(),
    String? feedUrl,
    int? totalEpisodes,
    DateTime? subscribedAt,
    bool? haveNewEpisode,
    DateTime? updateTime,
    DateTime? lastListenAt,
  }) => SubscriptionTableData(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    podcastId: podcastId.present ? podcastId.value : this.podcastId,
    title: title ?? this.title,
    author: author.present ? author.value : this.author,
    artworkUrl: artworkUrl.present ? artworkUrl.value : this.artworkUrl,
    feedUrl: feedUrl ?? this.feedUrl,
    totalEpisodes: totalEpisodes ?? this.totalEpisodes,
    subscribedAt: subscribedAt ?? this.subscribedAt,
    haveNewEpisode: haveNewEpisode ?? this.haveNewEpisode,
    updateTime: updateTime ?? this.updateTime,
    lastListenAt: lastListenAt ?? this.lastListenAt,
  );
  SubscriptionTableData copyWithCompanion(SubscriptionTableCompanion data) {
    return SubscriptionTableData(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      podcastId: data.podcastId.present ? data.podcastId.value : this.podcastId,
      title: data.title.present ? data.title.value : this.title,
      author: data.author.present ? data.author.value : this.author,
      artworkUrl: data.artworkUrl.present
          ? data.artworkUrl.value
          : this.artworkUrl,
      feedUrl: data.feedUrl.present ? data.feedUrl.value : this.feedUrl,
      totalEpisodes: data.totalEpisodes.present
          ? data.totalEpisodes.value
          : this.totalEpisodes,
      subscribedAt: data.subscribedAt.present
          ? data.subscribedAt.value
          : this.subscribedAt,
      haveNewEpisode: data.haveNewEpisode.present
          ? data.haveNewEpisode.value
          : this.haveNewEpisode,
      updateTime: data.updateTime.present
          ? data.updateTime.value
          : this.updateTime,
      lastListenAt: data.lastListenAt.present
          ? data.lastListenAt.value
          : this.lastListenAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SubscriptionTableData(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('podcastId: $podcastId, ')
          ..write('title: $title, ')
          ..write('author: $author, ')
          ..write('artworkUrl: $artworkUrl, ')
          ..write('feedUrl: $feedUrl, ')
          ..write('totalEpisodes: $totalEpisodes, ')
          ..write('subscribedAt: $subscribedAt, ')
          ..write('haveNewEpisode: $haveNewEpisode, ')
          ..write('updateTime: $updateTime, ')
          ..write('lastListenAt: $lastListenAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    podcastId,
    title,
    author,
    artworkUrl,
    feedUrl,
    totalEpisodes,
    subscribedAt,
    haveNewEpisode,
    updateTime,
    lastListenAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SubscriptionTableData &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.podcastId == this.podcastId &&
          other.title == this.title &&
          other.author == this.author &&
          other.artworkUrl == this.artworkUrl &&
          other.feedUrl == this.feedUrl &&
          other.totalEpisodes == this.totalEpisodes &&
          other.subscribedAt == this.subscribedAt &&
          other.haveNewEpisode == this.haveNewEpisode &&
          other.updateTime == this.updateTime &&
          other.lastListenAt == this.lastListenAt);
}

class SubscriptionTableCompanion
    extends UpdateCompanion<SubscriptionTableData> {
  final Value<int> id;
  final Value<DateTime> createdAt;
  final Value<String?> podcastId;
  final Value<String> title;
  final Value<String?> author;
  final Value<String?> artworkUrl;
  final Value<String> feedUrl;
  final Value<int> totalEpisodes;
  final Value<DateTime> subscribedAt;
  final Value<bool> haveNewEpisode;
  final Value<DateTime> updateTime;
  final Value<DateTime> lastListenAt;
  const SubscriptionTableCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.podcastId = const Value.absent(),
    this.title = const Value.absent(),
    this.author = const Value.absent(),
    this.artworkUrl = const Value.absent(),
    this.feedUrl = const Value.absent(),
    this.totalEpisodes = const Value.absent(),
    this.subscribedAt = const Value.absent(),
    this.haveNewEpisode = const Value.absent(),
    this.updateTime = const Value.absent(),
    this.lastListenAt = const Value.absent(),
  });
  SubscriptionTableCompanion.insert({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.podcastId = const Value.absent(),
    required String title,
    this.author = const Value.absent(),
    this.artworkUrl = const Value.absent(),
    required String feedUrl,
    this.totalEpisodes = const Value.absent(),
    this.subscribedAt = const Value.absent(),
    this.haveNewEpisode = const Value.absent(),
    this.updateTime = const Value.absent(),
    this.lastListenAt = const Value.absent(),
  }) : title = Value(title),
       feedUrl = Value(feedUrl);
  static Insertable<SubscriptionTableData> custom({
    Expression<int>? id,
    Expression<DateTime>? createdAt,
    Expression<String>? podcastId,
    Expression<String>? title,
    Expression<String>? author,
    Expression<String>? artworkUrl,
    Expression<String>? feedUrl,
    Expression<int>? totalEpisodes,
    Expression<DateTime>? subscribedAt,
    Expression<bool>? haveNewEpisode,
    Expression<DateTime>? updateTime,
    Expression<DateTime>? lastListenAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (podcastId != null) 'podcast_id': podcastId,
      if (title != null) 'title': title,
      if (author != null) 'author': author,
      if (artworkUrl != null) 'artwork_url': artworkUrl,
      if (feedUrl != null) 'feed_url': feedUrl,
      if (totalEpisodes != null) 'total_episodes': totalEpisodes,
      if (subscribedAt != null) 'subscribed_at': subscribedAt,
      if (haveNewEpisode != null) 'have_new_episode': haveNewEpisode,
      if (updateTime != null) 'update_time': updateTime,
      if (lastListenAt != null) 'last_listen_at': lastListenAt,
    });
  }

  SubscriptionTableCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? createdAt,
    Value<String?>? podcastId,
    Value<String>? title,
    Value<String?>? author,
    Value<String?>? artworkUrl,
    Value<String>? feedUrl,
    Value<int>? totalEpisodes,
    Value<DateTime>? subscribedAt,
    Value<bool>? haveNewEpisode,
    Value<DateTime>? updateTime,
    Value<DateTime>? lastListenAt,
  }) {
    return SubscriptionTableCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      podcastId: podcastId ?? this.podcastId,
      title: title ?? this.title,
      author: author ?? this.author,
      artworkUrl: artworkUrl ?? this.artworkUrl,
      feedUrl: feedUrl ?? this.feedUrl,
      totalEpisodes: totalEpisodes ?? this.totalEpisodes,
      subscribedAt: subscribedAt ?? this.subscribedAt,
      haveNewEpisode: haveNewEpisode ?? this.haveNewEpisode,
      updateTime: updateTime ?? this.updateTime,
      lastListenAt: lastListenAt ?? this.lastListenAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (podcastId.present) {
      map['podcast_id'] = Variable<String>(podcastId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (author.present) {
      map['author'] = Variable<String>(author.value);
    }
    if (artworkUrl.present) {
      map['artwork_url'] = Variable<String>(artworkUrl.value);
    }
    if (feedUrl.present) {
      map['feed_url'] = Variable<String>(feedUrl.value);
    }
    if (totalEpisodes.present) {
      map['total_episodes'] = Variable<int>(totalEpisodes.value);
    }
    if (subscribedAt.present) {
      map['subscribed_at'] = Variable<DateTime>(subscribedAt.value);
    }
    if (haveNewEpisode.present) {
      map['have_new_episode'] = Variable<bool>(haveNewEpisode.value);
    }
    if (updateTime.present) {
      map['update_time'] = Variable<DateTime>(updateTime.value);
    }
    if (lastListenAt.present) {
      map['last_listen_at'] = Variable<DateTime>(lastListenAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SubscriptionTableCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('podcastId: $podcastId, ')
          ..write('title: $title, ')
          ..write('author: $author, ')
          ..write('artworkUrl: $artworkUrl, ')
          ..write('feedUrl: $feedUrl, ')
          ..write('totalEpisodes: $totalEpisodes, ')
          ..write('subscribedAt: $subscribedAt, ')
          ..write('haveNewEpisode: $haveNewEpisode, ')
          ..write('updateTime: $updateTime, ')
          ..write('lastListenAt: $lastListenAt')
          ..write(')'))
        .toString();
  }
}

class $DownloadTableTable extends DownloadTable
    with TableInfo<$DownloadTableTable, DownloadTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DownloadTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _guidMeta = const VerificationMeta('guid');
  @override
  late final GeneratedColumn<String> guid = GeneratedColumn<String>(
    'guid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _authorMeta = const VerificationMeta('author');
  @override
  late final GeneratedColumn<String> author = GeneratedColumn<String>(
    'author',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _imageUrlMeta = const VerificationMeta(
    'imageUrl',
  );
  @override
  late final GeneratedColumn<String> imageUrl = GeneratedColumn<String>(
    'image_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _contentUrlMeta = const VerificationMeta(
    'contentUrl',
  );
  @override
  late final GeneratedColumn<String> contentUrl = GeneratedColumn<String>(
    'content_url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lengthMeta = const VerificationMeta('length');
  @override
  late final GeneratedColumn<int> length = GeneratedColumn<int>(
    'length',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _durationMeta = const VerificationMeta(
    'duration',
  );
  @override
  late final GeneratedColumn<int> duration = GeneratedColumn<int>(
    'duration',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    guid,
    title,
    description,
    author,
    imageUrl,
    contentUrl,
    length,
    duration,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'download_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<DownloadTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('guid')) {
      context.handle(
        _guidMeta,
        guid.isAcceptableOrUnknown(data['guid']!, _guidMeta),
      );
    } else if (isInserting) {
      context.missing(_guidMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('author')) {
      context.handle(
        _authorMeta,
        author.isAcceptableOrUnknown(data['author']!, _authorMeta),
      );
    }
    if (data.containsKey('image_url')) {
      context.handle(
        _imageUrlMeta,
        imageUrl.isAcceptableOrUnknown(data['image_url']!, _imageUrlMeta),
      );
    }
    if (data.containsKey('content_url')) {
      context.handle(
        _contentUrlMeta,
        contentUrl.isAcceptableOrUnknown(data['content_url']!, _contentUrlMeta),
      );
    } else if (isInserting) {
      context.missing(_contentUrlMeta);
    }
    if (data.containsKey('length')) {
      context.handle(
        _lengthMeta,
        length.isAcceptableOrUnknown(data['length']!, _lengthMeta),
      );
    } else if (isInserting) {
      context.missing(_lengthMeta);
    }
    if (data.containsKey('duration')) {
      context.handle(
        _durationMeta,
        duration.isAcceptableOrUnknown(data['duration']!, _durationMeta),
      );
    } else if (isInserting) {
      context.missing(_durationMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DownloadTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DownloadTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      guid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}guid'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      author: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}author'],
      ),
      imageUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_url'],
      ),
      contentUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content_url'],
      )!,
      length: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}length'],
      )!,
      duration: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration'],
      )!,
    );
  }

  @override
  $DownloadTableTable createAlias(String alias) {
    return $DownloadTableTable(attachedDatabase, alias);
  }
}

class DownloadTableData extends DataClass
    implements Insertable<DownloadTableData> {
  final int id;
  final DateTime createdAt;
  final String guid;
  final String title;
  final String description;
  final String? author;
  final String? imageUrl;
  final String contentUrl;
  final int length;
  final int duration;
  const DownloadTableData({
    required this.id,
    required this.createdAt,
    required this.guid,
    required this.title,
    required this.description,
    this.author,
    this.imageUrl,
    required this.contentUrl,
    required this.length,
    required this.duration,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['guid'] = Variable<String>(guid);
    map['title'] = Variable<String>(title);
    map['description'] = Variable<String>(description);
    if (!nullToAbsent || author != null) {
      map['author'] = Variable<String>(author);
    }
    if (!nullToAbsent || imageUrl != null) {
      map['image_url'] = Variable<String>(imageUrl);
    }
    map['content_url'] = Variable<String>(contentUrl);
    map['length'] = Variable<int>(length);
    map['duration'] = Variable<int>(duration);
    return map;
  }

  DownloadTableCompanion toCompanion(bool nullToAbsent) {
    return DownloadTableCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      guid: Value(guid),
      title: Value(title),
      description: Value(description),
      author: author == null && nullToAbsent
          ? const Value.absent()
          : Value(author),
      imageUrl: imageUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(imageUrl),
      contentUrl: Value(contentUrl),
      length: Value(length),
      duration: Value(duration),
    );
  }

  factory DownloadTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DownloadTableData(
      id: serializer.fromJson<int>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      guid: serializer.fromJson<String>(json['guid']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String>(json['description']),
      author: serializer.fromJson<String?>(json['author']),
      imageUrl: serializer.fromJson<String?>(json['imageUrl']),
      contentUrl: serializer.fromJson<String>(json['contentUrl']),
      length: serializer.fromJson<int>(json['length']),
      duration: serializer.fromJson<int>(json['duration']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'guid': serializer.toJson<String>(guid),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String>(description),
      'author': serializer.toJson<String?>(author),
      'imageUrl': serializer.toJson<String?>(imageUrl),
      'contentUrl': serializer.toJson<String>(contentUrl),
      'length': serializer.toJson<int>(length),
      'duration': serializer.toJson<int>(duration),
    };
  }

  DownloadTableData copyWith({
    int? id,
    DateTime? createdAt,
    String? guid,
    String? title,
    String? description,
    Value<String?> author = const Value.absent(),
    Value<String?> imageUrl = const Value.absent(),
    String? contentUrl,
    int? length,
    int? duration,
  }) => DownloadTableData(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    guid: guid ?? this.guid,
    title: title ?? this.title,
    description: description ?? this.description,
    author: author.present ? author.value : this.author,
    imageUrl: imageUrl.present ? imageUrl.value : this.imageUrl,
    contentUrl: contentUrl ?? this.contentUrl,
    length: length ?? this.length,
    duration: duration ?? this.duration,
  );
  DownloadTableData copyWithCompanion(DownloadTableCompanion data) {
    return DownloadTableData(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      guid: data.guid.present ? data.guid.value : this.guid,
      title: data.title.present ? data.title.value : this.title,
      description: data.description.present
          ? data.description.value
          : this.description,
      author: data.author.present ? data.author.value : this.author,
      imageUrl: data.imageUrl.present ? data.imageUrl.value : this.imageUrl,
      contentUrl: data.contentUrl.present
          ? data.contentUrl.value
          : this.contentUrl,
      length: data.length.present ? data.length.value : this.length,
      duration: data.duration.present ? data.duration.value : this.duration,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DownloadTableData(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('guid: $guid, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('author: $author, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('contentUrl: $contentUrl, ')
          ..write('length: $length, ')
          ..write('duration: $duration')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    guid,
    title,
    description,
    author,
    imageUrl,
    contentUrl,
    length,
    duration,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DownloadTableData &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.guid == this.guid &&
          other.title == this.title &&
          other.description == this.description &&
          other.author == this.author &&
          other.imageUrl == this.imageUrl &&
          other.contentUrl == this.contentUrl &&
          other.length == this.length &&
          other.duration == this.duration);
}

class DownloadTableCompanion extends UpdateCompanion<DownloadTableData> {
  final Value<int> id;
  final Value<DateTime> createdAt;
  final Value<String> guid;
  final Value<String> title;
  final Value<String> description;
  final Value<String?> author;
  final Value<String?> imageUrl;
  final Value<String> contentUrl;
  final Value<int> length;
  final Value<int> duration;
  const DownloadTableCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.guid = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.author = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.contentUrl = const Value.absent(),
    this.length = const Value.absent(),
    this.duration = const Value.absent(),
  });
  DownloadTableCompanion.insert({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    required String guid,
    required String title,
    required String description,
    this.author = const Value.absent(),
    this.imageUrl = const Value.absent(),
    required String contentUrl,
    required int length,
    required int duration,
  }) : guid = Value(guid),
       title = Value(title),
       description = Value(description),
       contentUrl = Value(contentUrl),
       length = Value(length),
       duration = Value(duration);
  static Insertable<DownloadTableData> custom({
    Expression<int>? id,
    Expression<DateTime>? createdAt,
    Expression<String>? guid,
    Expression<String>? title,
    Expression<String>? description,
    Expression<String>? author,
    Expression<String>? imageUrl,
    Expression<String>? contentUrl,
    Expression<int>? length,
    Expression<int>? duration,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (guid != null) 'guid': guid,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (author != null) 'author': author,
      if (imageUrl != null) 'image_url': imageUrl,
      if (contentUrl != null) 'content_url': contentUrl,
      if (length != null) 'length': length,
      if (duration != null) 'duration': duration,
    });
  }

  DownloadTableCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? createdAt,
    Value<String>? guid,
    Value<String>? title,
    Value<String>? description,
    Value<String?>? author,
    Value<String?>? imageUrl,
    Value<String>? contentUrl,
    Value<int>? length,
    Value<int>? duration,
  }) {
    return DownloadTableCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      guid: guid ?? this.guid,
      title: title ?? this.title,
      description: description ?? this.description,
      author: author ?? this.author,
      imageUrl: imageUrl ?? this.imageUrl,
      contentUrl: contentUrl ?? this.contentUrl,
      length: length ?? this.length,
      duration: duration ?? this.duration,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (guid.present) {
      map['guid'] = Variable<String>(guid.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (author.present) {
      map['author'] = Variable<String>(author.value);
    }
    if (imageUrl.present) {
      map['image_url'] = Variable<String>(imageUrl.value);
    }
    if (contentUrl.present) {
      map['content_url'] = Variable<String>(contentUrl.value);
    }
    if (length.present) {
      map['length'] = Variable<int>(length.value);
    }
    if (duration.present) {
      map['duration'] = Variable<int>(duration.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DownloadTableCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('guid: $guid, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('author: $author, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('contentUrl: $contentUrl, ')
          ..write('length: $length, ')
          ..write('duration: $duration')
          ..write(')'))
        .toString();
  }
}

class $StreamSubscriptionTableTable extends StreamSubscriptionTable
    with TableInfo<$StreamSubscriptionTableTable, StreamSubscriptionTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StreamSubscriptionTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _urlMeta = const VerificationMeta('url');
  @override
  late final GeneratedColumn<String> url = GeneratedColumn<String>(
    'url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startAtMeta = const VerificationMeta(
    'startAt',
  );
  @override
  late final GeneratedColumn<DateTime> startAt = GeneratedColumn<DateTime>(
    'start_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _isOnlineMeta = const VerificationMeta(
    'isOnline',
  );
  @override
  late final GeneratedColumn<bool> isOnline = GeneratedColumn<bool>(
    'is_online',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_online" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _coverMeta = const VerificationMeta('cover');
  @override
  late final GeneratedColumn<String> cover = GeneratedColumn<String>(
    'cover',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _uuidMeta = const VerificationMeta('uuid');
  @override
  late final GeneratedColumn<String> uuid = GeneratedColumn<String>(
    'uuid',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    title,
    url,
    startAt,
    isOnline,
    cover,
    uuid,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'stream_subscription_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<StreamSubscriptionTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('url')) {
      context.handle(
        _urlMeta,
        url.isAcceptableOrUnknown(data['url']!, _urlMeta),
      );
    } else if (isInserting) {
      context.missing(_urlMeta);
    }
    if (data.containsKey('start_at')) {
      context.handle(
        _startAtMeta,
        startAt.isAcceptableOrUnknown(data['start_at']!, _startAtMeta),
      );
    }
    if (data.containsKey('is_online')) {
      context.handle(
        _isOnlineMeta,
        isOnline.isAcceptableOrUnknown(data['is_online']!, _isOnlineMeta),
      );
    }
    if (data.containsKey('cover')) {
      context.handle(
        _coverMeta,
        cover.isAcceptableOrUnknown(data['cover']!, _coverMeta),
      );
    }
    if (data.containsKey('uuid')) {
      context.handle(
        _uuidMeta,
        uuid.isAcceptableOrUnknown(data['uuid']!, _uuidMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StreamSubscriptionTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StreamSubscriptionTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      url: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}url'],
      )!,
      startAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_at'],
      )!,
      isOnline: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_online'],
      )!,
      cover: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cover'],
      ),
      uuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uuid'],
      ),
    );
  }

  @override
  $StreamSubscriptionTableTable createAlias(String alias) {
    return $StreamSubscriptionTableTable(attachedDatabase, alias);
  }
}

class StreamSubscriptionTableData extends DataClass
    implements Insertable<StreamSubscriptionTableData> {
  final int id;
  final DateTime createdAt;
  final String title;
  final String url;
  final DateTime startAt;
  final bool isOnline;
  final String? cover;
  final String? uuid;
  const StreamSubscriptionTableData({
    required this.id,
    required this.createdAt,
    required this.title,
    required this.url,
    required this.startAt,
    required this.isOnline,
    this.cover,
    this.uuid,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['title'] = Variable<String>(title);
    map['url'] = Variable<String>(url);
    map['start_at'] = Variable<DateTime>(startAt);
    map['is_online'] = Variable<bool>(isOnline);
    if (!nullToAbsent || cover != null) {
      map['cover'] = Variable<String>(cover);
    }
    if (!nullToAbsent || uuid != null) {
      map['uuid'] = Variable<String>(uuid);
    }
    return map;
  }

  StreamSubscriptionTableCompanion toCompanion(bool nullToAbsent) {
    return StreamSubscriptionTableCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      title: Value(title),
      url: Value(url),
      startAt: Value(startAt),
      isOnline: Value(isOnline),
      cover: cover == null && nullToAbsent
          ? const Value.absent()
          : Value(cover),
      uuid: uuid == null && nullToAbsent ? const Value.absent() : Value(uuid),
    );
  }

  factory StreamSubscriptionTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StreamSubscriptionTableData(
      id: serializer.fromJson<int>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      title: serializer.fromJson<String>(json['title']),
      url: serializer.fromJson<String>(json['url']),
      startAt: serializer.fromJson<DateTime>(json['startAt']),
      isOnline: serializer.fromJson<bool>(json['isOnline']),
      cover: serializer.fromJson<String?>(json['cover']),
      uuid: serializer.fromJson<String?>(json['uuid']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'title': serializer.toJson<String>(title),
      'url': serializer.toJson<String>(url),
      'startAt': serializer.toJson<DateTime>(startAt),
      'isOnline': serializer.toJson<bool>(isOnline),
      'cover': serializer.toJson<String?>(cover),
      'uuid': serializer.toJson<String?>(uuid),
    };
  }

  StreamSubscriptionTableData copyWith({
    int? id,
    DateTime? createdAt,
    String? title,
    String? url,
    DateTime? startAt,
    bool? isOnline,
    Value<String?> cover = const Value.absent(),
    Value<String?> uuid = const Value.absent(),
  }) => StreamSubscriptionTableData(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    title: title ?? this.title,
    url: url ?? this.url,
    startAt: startAt ?? this.startAt,
    isOnline: isOnline ?? this.isOnline,
    cover: cover.present ? cover.value : this.cover,
    uuid: uuid.present ? uuid.value : this.uuid,
  );
  StreamSubscriptionTableData copyWithCompanion(
    StreamSubscriptionTableCompanion data,
  ) {
    return StreamSubscriptionTableData(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      title: data.title.present ? data.title.value : this.title,
      url: data.url.present ? data.url.value : this.url,
      startAt: data.startAt.present ? data.startAt.value : this.startAt,
      isOnline: data.isOnline.present ? data.isOnline.value : this.isOnline,
      cover: data.cover.present ? data.cover.value : this.cover,
      uuid: data.uuid.present ? data.uuid.value : this.uuid,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StreamSubscriptionTableData(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('title: $title, ')
          ..write('url: $url, ')
          ..write('startAt: $startAt, ')
          ..write('isOnline: $isOnline, ')
          ..write('cover: $cover, ')
          ..write('uuid: $uuid')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, createdAt, title, url, startAt, isOnline, cover, uuid);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StreamSubscriptionTableData &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.title == this.title &&
          other.url == this.url &&
          other.startAt == this.startAt &&
          other.isOnline == this.isOnline &&
          other.cover == this.cover &&
          other.uuid == this.uuid);
}

class StreamSubscriptionTableCompanion
    extends UpdateCompanion<StreamSubscriptionTableData> {
  final Value<int> id;
  final Value<DateTime> createdAt;
  final Value<String> title;
  final Value<String> url;
  final Value<DateTime> startAt;
  final Value<bool> isOnline;
  final Value<String?> cover;
  final Value<String?> uuid;
  const StreamSubscriptionTableCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.title = const Value.absent(),
    this.url = const Value.absent(),
    this.startAt = const Value.absent(),
    this.isOnline = const Value.absent(),
    this.cover = const Value.absent(),
    this.uuid = const Value.absent(),
  });
  StreamSubscriptionTableCompanion.insert({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    required String title,
    required String url,
    this.startAt = const Value.absent(),
    this.isOnline = const Value.absent(),
    this.cover = const Value.absent(),
    this.uuid = const Value.absent(),
  }) : title = Value(title),
       url = Value(url);
  static Insertable<StreamSubscriptionTableData> custom({
    Expression<int>? id,
    Expression<DateTime>? createdAt,
    Expression<String>? title,
    Expression<String>? url,
    Expression<DateTime>? startAt,
    Expression<bool>? isOnline,
    Expression<String>? cover,
    Expression<String>? uuid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (title != null) 'title': title,
      if (url != null) 'url': url,
      if (startAt != null) 'start_at': startAt,
      if (isOnline != null) 'is_online': isOnline,
      if (cover != null) 'cover': cover,
      if (uuid != null) 'uuid': uuid,
    });
  }

  StreamSubscriptionTableCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? createdAt,
    Value<String>? title,
    Value<String>? url,
    Value<DateTime>? startAt,
    Value<bool>? isOnline,
    Value<String?>? cover,
    Value<String?>? uuid,
  }) {
    return StreamSubscriptionTableCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      title: title ?? this.title,
      url: url ?? this.url,
      startAt: startAt ?? this.startAt,
      isOnline: isOnline ?? this.isOnline,
      cover: cover ?? this.cover,
      uuid: uuid ?? this.uuid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (url.present) {
      map['url'] = Variable<String>(url.value);
    }
    if (startAt.present) {
      map['start_at'] = Variable<DateTime>(startAt.value);
    }
    if (isOnline.present) {
      map['is_online'] = Variable<bool>(isOnline.value);
    }
    if (cover.present) {
      map['cover'] = Variable<String>(cover.value);
    }
    if (uuid.present) {
      map['uuid'] = Variable<String>(uuid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StreamSubscriptionTableCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('title: $title, ')
          ..write('url: $url, ')
          ..write('startAt: $startAt, ')
          ..write('isOnline: $isOnline, ')
          ..write('cover: $cover, ')
          ..write('uuid: $uuid')
          ..write(')'))
        .toString();
  }
}

class $CloudHistoryTableTable extends CloudHistoryTable
    with TableInfo<$CloudHistoryTableTable, CloudHistoryTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CloudHistoryTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _trackIdMeta = const VerificationMeta(
    'trackId',
  );
  @override
  late final GeneratedColumn<int> trackId = GeneratedColumn<int>(
    'track_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _authorMeta = const VerificationMeta('author');
  @override
  late final GeneratedColumn<String> author = GeneratedColumn<String>(
    'author',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _uploadedAtMeta = const VerificationMeta(
    'uploadedAt',
  );
  @override
  late final GeneratedColumn<DateTime> uploadedAt = GeneratedColumn<DateTime>(
    'uploaded_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _artworkUrlMeta = const VerificationMeta(
    'artworkUrl',
  );
  @override
  late final GeneratedColumn<String> artworkUrl = GeneratedColumn<String>(
    'artwork_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _playbackCountMeta = const VerificationMeta(
    'playbackCount',
  );
  @override
  late final GeneratedColumn<int> playbackCount = GeneratedColumn<int>(
    'playback_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _durationMeta = const VerificationMeta(
    'duration',
  );
  @override
  late final GeneratedColumn<int> duration = GeneratedColumn<int>(
    'duration',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _shareLinkMeta = const VerificationMeta(
    'shareLink',
  );
  @override
  late final GeneratedColumn<String> shareLink = GeneratedColumn<String>(
    'share_link',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    trackId,
    title,
    author,
    uploadedAt,
    artworkUrl,
    playbackCount,
    duration,
    shareLink,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cloud_history_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<CloudHistoryTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('track_id')) {
      context.handle(
        _trackIdMeta,
        trackId.isAcceptableOrUnknown(data['track_id']!, _trackIdMeta),
      );
    } else if (isInserting) {
      context.missing(_trackIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('author')) {
      context.handle(
        _authorMeta,
        author.isAcceptableOrUnknown(data['author']!, _authorMeta),
      );
    } else if (isInserting) {
      context.missing(_authorMeta);
    }
    if (data.containsKey('uploaded_at')) {
      context.handle(
        _uploadedAtMeta,
        uploadedAt.isAcceptableOrUnknown(data['uploaded_at']!, _uploadedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_uploadedAtMeta);
    }
    if (data.containsKey('artwork_url')) {
      context.handle(
        _artworkUrlMeta,
        artworkUrl.isAcceptableOrUnknown(data['artwork_url']!, _artworkUrlMeta),
      );
    }
    if (data.containsKey('playback_count')) {
      context.handle(
        _playbackCountMeta,
        playbackCount.isAcceptableOrUnknown(
          data['playback_count']!,
          _playbackCountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_playbackCountMeta);
    }
    if (data.containsKey('duration')) {
      context.handle(
        _durationMeta,
        duration.isAcceptableOrUnknown(data['duration']!, _durationMeta),
      );
    } else if (isInserting) {
      context.missing(_durationMeta);
    }
    if (data.containsKey('share_link')) {
      context.handle(
        _shareLinkMeta,
        shareLink.isAcceptableOrUnknown(data['share_link']!, _shareLinkMeta),
      );
    } else if (isInserting) {
      context.missing(_shareLinkMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CloudHistoryTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CloudHistoryTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      trackId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}track_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      author: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}author'],
      )!,
      uploadedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}uploaded_at'],
      )!,
      artworkUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}artwork_url'],
      ),
      playbackCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}playback_count'],
      )!,
      duration: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration'],
      )!,
      shareLink: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}share_link'],
      )!,
    );
  }

  @override
  $CloudHistoryTableTable createAlias(String alias) {
    return $CloudHistoryTableTable(attachedDatabase, alias);
  }
}

class CloudHistoryTableData extends DataClass
    implements Insertable<CloudHistoryTableData> {
  final int id;
  final DateTime createdAt;
  final int trackId;
  final String title;
  final String author;
  final DateTime uploadedAt;
  final String? artworkUrl;
  final int playbackCount;
  final int duration;
  final String shareLink;
  const CloudHistoryTableData({
    required this.id,
    required this.createdAt,
    required this.trackId,
    required this.title,
    required this.author,
    required this.uploadedAt,
    this.artworkUrl,
    required this.playbackCount,
    required this.duration,
    required this.shareLink,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['track_id'] = Variable<int>(trackId);
    map['title'] = Variable<String>(title);
    map['author'] = Variable<String>(author);
    map['uploaded_at'] = Variable<DateTime>(uploadedAt);
    if (!nullToAbsent || artworkUrl != null) {
      map['artwork_url'] = Variable<String>(artworkUrl);
    }
    map['playback_count'] = Variable<int>(playbackCount);
    map['duration'] = Variable<int>(duration);
    map['share_link'] = Variable<String>(shareLink);
    return map;
  }

  CloudHistoryTableCompanion toCompanion(bool nullToAbsent) {
    return CloudHistoryTableCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      trackId: Value(trackId),
      title: Value(title),
      author: Value(author),
      uploadedAt: Value(uploadedAt),
      artworkUrl: artworkUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(artworkUrl),
      playbackCount: Value(playbackCount),
      duration: Value(duration),
      shareLink: Value(shareLink),
    );
  }

  factory CloudHistoryTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CloudHistoryTableData(
      id: serializer.fromJson<int>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      trackId: serializer.fromJson<int>(json['trackId']),
      title: serializer.fromJson<String>(json['title']),
      author: serializer.fromJson<String>(json['author']),
      uploadedAt: serializer.fromJson<DateTime>(json['uploadedAt']),
      artworkUrl: serializer.fromJson<String?>(json['artworkUrl']),
      playbackCount: serializer.fromJson<int>(json['playbackCount']),
      duration: serializer.fromJson<int>(json['duration']),
      shareLink: serializer.fromJson<String>(json['shareLink']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'trackId': serializer.toJson<int>(trackId),
      'title': serializer.toJson<String>(title),
      'author': serializer.toJson<String>(author),
      'uploadedAt': serializer.toJson<DateTime>(uploadedAt),
      'artworkUrl': serializer.toJson<String?>(artworkUrl),
      'playbackCount': serializer.toJson<int>(playbackCount),
      'duration': serializer.toJson<int>(duration),
      'shareLink': serializer.toJson<String>(shareLink),
    };
  }

  CloudHistoryTableData copyWith({
    int? id,
    DateTime? createdAt,
    int? trackId,
    String? title,
    String? author,
    DateTime? uploadedAt,
    Value<String?> artworkUrl = const Value.absent(),
    int? playbackCount,
    int? duration,
    String? shareLink,
  }) => CloudHistoryTableData(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    trackId: trackId ?? this.trackId,
    title: title ?? this.title,
    author: author ?? this.author,
    uploadedAt: uploadedAt ?? this.uploadedAt,
    artworkUrl: artworkUrl.present ? artworkUrl.value : this.artworkUrl,
    playbackCount: playbackCount ?? this.playbackCount,
    duration: duration ?? this.duration,
    shareLink: shareLink ?? this.shareLink,
  );
  CloudHistoryTableData copyWithCompanion(CloudHistoryTableCompanion data) {
    return CloudHistoryTableData(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      trackId: data.trackId.present ? data.trackId.value : this.trackId,
      title: data.title.present ? data.title.value : this.title,
      author: data.author.present ? data.author.value : this.author,
      uploadedAt: data.uploadedAt.present
          ? data.uploadedAt.value
          : this.uploadedAt,
      artworkUrl: data.artworkUrl.present
          ? data.artworkUrl.value
          : this.artworkUrl,
      playbackCount: data.playbackCount.present
          ? data.playbackCount.value
          : this.playbackCount,
      duration: data.duration.present ? data.duration.value : this.duration,
      shareLink: data.shareLink.present ? data.shareLink.value : this.shareLink,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CloudHistoryTableData(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('trackId: $trackId, ')
          ..write('title: $title, ')
          ..write('author: $author, ')
          ..write('uploadedAt: $uploadedAt, ')
          ..write('artworkUrl: $artworkUrl, ')
          ..write('playbackCount: $playbackCount, ')
          ..write('duration: $duration, ')
          ..write('shareLink: $shareLink')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    trackId,
    title,
    author,
    uploadedAt,
    artworkUrl,
    playbackCount,
    duration,
    shareLink,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CloudHistoryTableData &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.trackId == this.trackId &&
          other.title == this.title &&
          other.author == this.author &&
          other.uploadedAt == this.uploadedAt &&
          other.artworkUrl == this.artworkUrl &&
          other.playbackCount == this.playbackCount &&
          other.duration == this.duration &&
          other.shareLink == this.shareLink);
}

class CloudHistoryTableCompanion
    extends UpdateCompanion<CloudHistoryTableData> {
  final Value<int> id;
  final Value<DateTime> createdAt;
  final Value<int> trackId;
  final Value<String> title;
  final Value<String> author;
  final Value<DateTime> uploadedAt;
  final Value<String?> artworkUrl;
  final Value<int> playbackCount;
  final Value<int> duration;
  final Value<String> shareLink;
  const CloudHistoryTableCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.trackId = const Value.absent(),
    this.title = const Value.absent(),
    this.author = const Value.absent(),
    this.uploadedAt = const Value.absent(),
    this.artworkUrl = const Value.absent(),
    this.playbackCount = const Value.absent(),
    this.duration = const Value.absent(),
    this.shareLink = const Value.absent(),
  });
  CloudHistoryTableCompanion.insert({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    required int trackId,
    required String title,
    required String author,
    required DateTime uploadedAt,
    this.artworkUrl = const Value.absent(),
    required int playbackCount,
    required int duration,
    required String shareLink,
  }) : trackId = Value(trackId),
       title = Value(title),
       author = Value(author),
       uploadedAt = Value(uploadedAt),
       playbackCount = Value(playbackCount),
       duration = Value(duration),
       shareLink = Value(shareLink);
  static Insertable<CloudHistoryTableData> custom({
    Expression<int>? id,
    Expression<DateTime>? createdAt,
    Expression<int>? trackId,
    Expression<String>? title,
    Expression<String>? author,
    Expression<DateTime>? uploadedAt,
    Expression<String>? artworkUrl,
    Expression<int>? playbackCount,
    Expression<int>? duration,
    Expression<String>? shareLink,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (trackId != null) 'track_id': trackId,
      if (title != null) 'title': title,
      if (author != null) 'author': author,
      if (uploadedAt != null) 'uploaded_at': uploadedAt,
      if (artworkUrl != null) 'artwork_url': artworkUrl,
      if (playbackCount != null) 'playback_count': playbackCount,
      if (duration != null) 'duration': duration,
      if (shareLink != null) 'share_link': shareLink,
    });
  }

  CloudHistoryTableCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? createdAt,
    Value<int>? trackId,
    Value<String>? title,
    Value<String>? author,
    Value<DateTime>? uploadedAt,
    Value<String?>? artworkUrl,
    Value<int>? playbackCount,
    Value<int>? duration,
    Value<String>? shareLink,
  }) {
    return CloudHistoryTableCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      trackId: trackId ?? this.trackId,
      title: title ?? this.title,
      author: author ?? this.author,
      uploadedAt: uploadedAt ?? this.uploadedAt,
      artworkUrl: artworkUrl ?? this.artworkUrl,
      playbackCount: playbackCount ?? this.playbackCount,
      duration: duration ?? this.duration,
      shareLink: shareLink ?? this.shareLink,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (trackId.present) {
      map['track_id'] = Variable<int>(trackId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (author.present) {
      map['author'] = Variable<String>(author.value);
    }
    if (uploadedAt.present) {
      map['uploaded_at'] = Variable<DateTime>(uploadedAt.value);
    }
    if (artworkUrl.present) {
      map['artwork_url'] = Variable<String>(artworkUrl.value);
    }
    if (playbackCount.present) {
      map['playback_count'] = Variable<int>(playbackCount.value);
    }
    if (duration.present) {
      map['duration'] = Variable<int>(duration.value);
    }
    if (shareLink.present) {
      map['share_link'] = Variable<String>(shareLink.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CloudHistoryTableCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('trackId: $trackId, ')
          ..write('title: $title, ')
          ..write('author: $author, ')
          ..write('uploadedAt: $uploadedAt, ')
          ..write('artworkUrl: $artworkUrl, ')
          ..write('playbackCount: $playbackCount, ')
          ..write('duration: $duration, ')
          ..write('shareLink: $shareLink')
          ..write(')'))
        .toString();
  }
}

class $FavoriteTableTable extends FavoriteTable
    with TableInfo<$FavoriteTableTable, FavoriteTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FavoriteTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _audioIdMeta = const VerificationMeta(
    'audioId',
  );
  @override
  late final GeneratedColumn<int> audioId = GeneratedColumn<int>(
    'audio_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  @override
  List<GeneratedColumn> get $columns => [id, createdAt, audioId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'favorite_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<FavoriteTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('audio_id')) {
      context.handle(
        _audioIdMeta,
        audioId.isAcceptableOrUnknown(data['audio_id']!, _audioIdMeta),
      );
    } else if (isInserting) {
      context.missing(_audioIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FavoriteTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FavoriteTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      audioId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}audio_id'],
      )!,
    );
  }

  @override
  $FavoriteTableTable createAlias(String alias) {
    return $FavoriteTableTable(attachedDatabase, alias);
  }
}

class FavoriteTableData extends DataClass
    implements Insertable<FavoriteTableData> {
  final int id;
  final DateTime createdAt;
  final int audioId;
  const FavoriteTableData({
    required this.id,
    required this.createdAt,
    required this.audioId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['audio_id'] = Variable<int>(audioId);
    return map;
  }

  FavoriteTableCompanion toCompanion(bool nullToAbsent) {
    return FavoriteTableCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      audioId: Value(audioId),
    );
  }

  factory FavoriteTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FavoriteTableData(
      id: serializer.fromJson<int>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      audioId: serializer.fromJson<int>(json['audioId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'audioId': serializer.toJson<int>(audioId),
    };
  }

  FavoriteTableData copyWith({int? id, DateTime? createdAt, int? audioId}) =>
      FavoriteTableData(
        id: id ?? this.id,
        createdAt: createdAt ?? this.createdAt,
        audioId: audioId ?? this.audioId,
      );
  FavoriteTableData copyWithCompanion(FavoriteTableCompanion data) {
    return FavoriteTableData(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      audioId: data.audioId.present ? data.audioId.value : this.audioId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FavoriteTableData(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('audioId: $audioId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, createdAt, audioId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FavoriteTableData &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.audioId == this.audioId);
}

class FavoriteTableCompanion extends UpdateCompanion<FavoriteTableData> {
  final Value<int> id;
  final Value<DateTime> createdAt;
  final Value<int> audioId;
  const FavoriteTableCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.audioId = const Value.absent(),
  });
  FavoriteTableCompanion.insert({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    required int audioId,
  }) : audioId = Value(audioId);
  static Insertable<FavoriteTableData> custom({
    Expression<int>? id,
    Expression<DateTime>? createdAt,
    Expression<int>? audioId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (audioId != null) 'audio_id': audioId,
    });
  }

  FavoriteTableCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? createdAt,
    Value<int>? audioId,
  }) {
    return FavoriteTableCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      audioId: audioId ?? this.audioId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (audioId.present) {
      map['audio_id'] = Variable<int>(audioId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FavoriteTableCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('audioId: $audioId')
          ..write(')'))
        .toString();
  }
}

class $LyricsTableTable extends LyricsTable
    with TableInfo<$LyricsTableTable, LyricsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LyricsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _audioIdMeta = const VerificationMeta(
    'audioId',
  );
  @override
  late final GeneratedColumn<int> audioId = GeneratedColumn<int>(
    'audio_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _lyricsMeta = const VerificationMeta('lyrics');
  @override
  late final GeneratedColumn<String> lyrics = GeneratedColumn<String>(
    'lyrics',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, createdAt, audioId, lyrics];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'lyrics_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<LyricsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('audio_id')) {
      context.handle(
        _audioIdMeta,
        audioId.isAcceptableOrUnknown(data['audio_id']!, _audioIdMeta),
      );
    } else if (isInserting) {
      context.missing(_audioIdMeta);
    }
    if (data.containsKey('lyrics')) {
      context.handle(
        _lyricsMeta,
        lyrics.isAcceptableOrUnknown(data['lyrics']!, _lyricsMeta),
      );
    } else if (isInserting) {
      context.missing(_lyricsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LyricsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LyricsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      audioId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}audio_id'],
      )!,
      lyrics: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lyrics'],
      )!,
    );
  }

  @override
  $LyricsTableTable createAlias(String alias) {
    return $LyricsTableTable(attachedDatabase, alias);
  }
}

class LyricsTableData extends DataClass implements Insertable<LyricsTableData> {
  final int id;
  final DateTime createdAt;
  final int audioId;
  final String lyrics;
  const LyricsTableData({
    required this.id,
    required this.createdAt,
    required this.audioId,
    required this.lyrics,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['audio_id'] = Variable<int>(audioId);
    map['lyrics'] = Variable<String>(lyrics);
    return map;
  }

  LyricsTableCompanion toCompanion(bool nullToAbsent) {
    return LyricsTableCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      audioId: Value(audioId),
      lyrics: Value(lyrics),
    );
  }

  factory LyricsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LyricsTableData(
      id: serializer.fromJson<int>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      audioId: serializer.fromJson<int>(json['audioId']),
      lyrics: serializer.fromJson<String>(json['lyrics']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'audioId': serializer.toJson<int>(audioId),
      'lyrics': serializer.toJson<String>(lyrics),
    };
  }

  LyricsTableData copyWith({
    int? id,
    DateTime? createdAt,
    int? audioId,
    String? lyrics,
  }) => LyricsTableData(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    audioId: audioId ?? this.audioId,
    lyrics: lyrics ?? this.lyrics,
  );
  LyricsTableData copyWithCompanion(LyricsTableCompanion data) {
    return LyricsTableData(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      audioId: data.audioId.present ? data.audioId.value : this.audioId,
      lyrics: data.lyrics.present ? data.lyrics.value : this.lyrics,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LyricsTableData(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('audioId: $audioId, ')
          ..write('lyrics: $lyrics')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, createdAt, audioId, lyrics);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LyricsTableData &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.audioId == this.audioId &&
          other.lyrics == this.lyrics);
}

class LyricsTableCompanion extends UpdateCompanion<LyricsTableData> {
  final Value<int> id;
  final Value<DateTime> createdAt;
  final Value<int> audioId;
  final Value<String> lyrics;
  const LyricsTableCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.audioId = const Value.absent(),
    this.lyrics = const Value.absent(),
  });
  LyricsTableCompanion.insert({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    required int audioId,
    required String lyrics,
  }) : audioId = Value(audioId),
       lyrics = Value(lyrics);
  static Insertable<LyricsTableData> custom({
    Expression<int>? id,
    Expression<DateTime>? createdAt,
    Expression<int>? audioId,
    Expression<String>? lyrics,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (audioId != null) 'audio_id': audioId,
      if (lyrics != null) 'lyrics': lyrics,
    });
  }

  LyricsTableCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? createdAt,
    Value<int>? audioId,
    Value<String>? lyrics,
  }) {
    return LyricsTableCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      audioId: audioId ?? this.audioId,
      lyrics: lyrics ?? this.lyrics,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (audioId.present) {
      map['audio_id'] = Variable<int>(audioId.value);
    }
    if (lyrics.present) {
      map['lyrics'] = Variable<String>(lyrics.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LyricsTableCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('audioId: $audioId, ')
          ..write('lyrics: $lyrics')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $PlaylistTableTable playlistTable = $PlaylistTableTable(this);
  late final $PlaylistItemTableTable playlistItemTable =
      $PlaylistItemTableTable(this);
  late final $SubscriptionTableTable subscriptionTable =
      $SubscriptionTableTable(this);
  late final $DownloadTableTable downloadTable = $DownloadTableTable(this);
  late final $StreamSubscriptionTableTable streamSubscriptionTable =
      $StreamSubscriptionTableTable(this);
  late final $CloudHistoryTableTable cloudHistoryTable =
      $CloudHistoryTableTable(this);
  late final $FavoriteTableTable favoriteTable = $FavoriteTableTable(this);
  late final $LyricsTableTable lyricsTable = $LyricsTableTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    playlistTable,
    playlistItemTable,
    subscriptionTable,
    downloadTable,
    streamSubscriptionTable,
    cloudHistoryTable,
    favoriteTable,
    lyricsTable,
  ];
}

typedef $$PlaylistTableTableCreateCompanionBuilder =
    PlaylistTableCompanion Function({
      Value<int> id,
      Value<DateTime> createdAt,
      required String title,
      required int order,
    });
typedef $$PlaylistTableTableUpdateCompanionBuilder =
    PlaylistTableCompanion Function({
      Value<int> id,
      Value<DateTime> createdAt,
      Value<String> title,
      Value<int> order,
    });

final class $$PlaylistTableTableReferences
    extends
        BaseReferences<_$AppDatabase, $PlaylistTableTable, PlaylistTableData> {
  $$PlaylistTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<
    $PlaylistItemTableTable,
    List<PlaylistItemTableData>
  >
  _playlistItemTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.playlistItemTable,
        aliasName: 'playlist_table__id__playlist_item_table__playlist_id',
      );

  $$PlaylistItemTableTableProcessedTableManager get playlistItemTableRefs {
    final manager = $$PlaylistItemTableTableTableManager(
      $_db,
      $_db.playlistItemTable,
    ).filter((f) => f.playlistId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _playlistItemTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PlaylistTableTableFilterComposer
    extends Composer<_$AppDatabase, $PlaylistTableTable> {
  $$PlaylistTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get order => $composableBuilder(
    column: $table.order,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> playlistItemTableRefs(
    Expression<bool> Function($$PlaylistItemTableTableFilterComposer f) f,
  ) {
    final $$PlaylistItemTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.playlistItemTable,
      getReferencedColumn: (t) => t.playlistId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlaylistItemTableTableFilterComposer(
            $db: $db,
            $table: $db.playlistItemTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PlaylistTableTableOrderingComposer
    extends Composer<_$AppDatabase, $PlaylistTableTable> {
  $$PlaylistTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get order => $composableBuilder(
    column: $table.order,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PlaylistTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $PlaylistTableTable> {
  $$PlaylistTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<int> get order =>
      $composableBuilder(column: $table.order, builder: (column) => column);

  Expression<T> playlistItemTableRefs<T extends Object>(
    Expression<T> Function($$PlaylistItemTableTableAnnotationComposer a) f,
  ) {
    final $$PlaylistItemTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.playlistItemTable,
          getReferencedColumn: (t) => t.playlistId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PlaylistItemTableTableAnnotationComposer(
                $db: $db,
                $table: $db.playlistItemTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$PlaylistTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PlaylistTableTable,
          PlaylistTableData,
          $$PlaylistTableTableFilterComposer,
          $$PlaylistTableTableOrderingComposer,
          $$PlaylistTableTableAnnotationComposer,
          $$PlaylistTableTableCreateCompanionBuilder,
          $$PlaylistTableTableUpdateCompanionBuilder,
          (PlaylistTableData, $$PlaylistTableTableReferences),
          PlaylistTableData,
          PrefetchHooks Function({bool playlistItemTableRefs})
        > {
  $$PlaylistTableTableTableManager(_$AppDatabase db, $PlaylistTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlaylistTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PlaylistTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlaylistTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<int> order = const Value.absent(),
              }) => PlaylistTableCompanion(
                id: id,
                createdAt: createdAt,
                title: title,
                order: order,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                required String title,
                required int order,
              }) => PlaylistTableCompanion.insert(
                id: id,
                createdAt: createdAt,
                title: title,
                order: order,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PlaylistTableTable, PlaylistTableData>(table),
                  $$PlaylistTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({playlistItemTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (playlistItemTableRefs) db.playlistItemTable,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (playlistItemTableRefs)
                    await $_getPrefetchedDataByColumns<
                      PlaylistTableData,
                      $PlaylistTableTable,
                      PlaylistItemTableData,
                      $PlaylistItemTableTable
                    >(
                      currentTable: table,
                      referencedTable: $$PlaylistTableTableReferences
                          ._playlistItemTableRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$PlaylistTableTableReferences(
                            db,
                            table,
                            p0,
                          ).playlistItemTableRefs,
                      currentColumn: 'id',
                      referencedColumn: 'playlist_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$PlaylistTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PlaylistTableTable,
      PlaylistTableData,
      $$PlaylistTableTableFilterComposer,
      $$PlaylistTableTableOrderingComposer,
      $$PlaylistTableTableAnnotationComposer,
      $$PlaylistTableTableCreateCompanionBuilder,
      $$PlaylistTableTableUpdateCompanionBuilder,
      (PlaylistTableData, $$PlaylistTableTableReferences),
      PlaylistTableData,
      PrefetchHooks Function({bool playlistItemTableRefs})
    >;
typedef $$PlaylistItemTableTableCreateCompanionBuilder =
    PlaylistItemTableCompanion Function({
      Value<int> id,
      Value<DateTime> createdAt,
      required int playlistId,
      required int audioId,
      required int order,
    });
typedef $$PlaylistItemTableTableUpdateCompanionBuilder =
    PlaylistItemTableCompanion Function({
      Value<int> id,
      Value<DateTime> createdAt,
      Value<int> playlistId,
      Value<int> audioId,
      Value<int> order,
    });

final class $$PlaylistItemTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $PlaylistItemTableTable,
          PlaylistItemTableData
        > {
  $$PlaylistItemTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PlaylistTableTable _playlistIdTable(_$AppDatabase db) => db
      .playlistTable
      .createAlias('playlist_item_table__playlist_id__playlist_table__id');

  $$PlaylistTableTableProcessedTableManager get playlistId {
    final $_column = $_itemColumn<int>('playlist_id')!;

    final manager = $$PlaylistTableTableTableManager(
      $_db,
      $_db.playlistTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_playlistIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PlaylistItemTableTableFilterComposer
    extends Composer<_$AppDatabase, $PlaylistItemTableTable> {
  $$PlaylistItemTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get audioId => $composableBuilder(
    column: $table.audioId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get order => $composableBuilder(
    column: $table.order,
    builder: (column) => ColumnFilters(column),
  );

  $$PlaylistTableTableFilterComposer get playlistId {
    final $$PlaylistTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.playlistId,
      referencedTable: $db.playlistTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlaylistTableTableFilterComposer(
            $db: $db,
            $table: $db.playlistTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PlaylistItemTableTableOrderingComposer
    extends Composer<_$AppDatabase, $PlaylistItemTableTable> {
  $$PlaylistItemTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get audioId => $composableBuilder(
    column: $table.audioId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get order => $composableBuilder(
    column: $table.order,
    builder: (column) => ColumnOrderings(column),
  );

  $$PlaylistTableTableOrderingComposer get playlistId {
    final $$PlaylistTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.playlistId,
      referencedTable: $db.playlistTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlaylistTableTableOrderingComposer(
            $db: $db,
            $table: $db.playlistTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PlaylistItemTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $PlaylistItemTableTable> {
  $$PlaylistItemTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get audioId =>
      $composableBuilder(column: $table.audioId, builder: (column) => column);

  GeneratedColumn<int> get order =>
      $composableBuilder(column: $table.order, builder: (column) => column);

  $$PlaylistTableTableAnnotationComposer get playlistId {
    final $$PlaylistTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.playlistId,
      referencedTable: $db.playlistTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlaylistTableTableAnnotationComposer(
            $db: $db,
            $table: $db.playlistTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PlaylistItemTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PlaylistItemTableTable,
          PlaylistItemTableData,
          $$PlaylistItemTableTableFilterComposer,
          $$PlaylistItemTableTableOrderingComposer,
          $$PlaylistItemTableTableAnnotationComposer,
          $$PlaylistItemTableTableCreateCompanionBuilder,
          $$PlaylistItemTableTableUpdateCompanionBuilder,
          (PlaylistItemTableData, $$PlaylistItemTableTableReferences),
          PlaylistItemTableData,
          PrefetchHooks Function({bool playlistId})
        > {
  $$PlaylistItemTableTableTableManager(
    _$AppDatabase db,
    $PlaylistItemTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlaylistItemTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PlaylistItemTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlaylistItemTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> playlistId = const Value.absent(),
                Value<int> audioId = const Value.absent(),
                Value<int> order = const Value.absent(),
              }) => PlaylistItemTableCompanion(
                id: id,
                createdAt: createdAt,
                playlistId: playlistId,
                audioId: audioId,
                order: order,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                required int playlistId,
                required int audioId,
                required int order,
              }) => PlaylistItemTableCompanion.insert(
                id: id,
                createdAt: createdAt,
                playlistId: playlistId,
                audioId: audioId,
                order: order,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PlaylistItemTableTable, PlaylistItemTableData>(
                    table,
                  ),
                  $$PlaylistItemTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({playlistId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (playlistId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.playlistId,
                                referencedTable:
                                    $$PlaylistItemTableTableReferences
                                        ._playlistIdTable(db),
                                referencedColumn:
                                    $$PlaylistItemTableTableReferences
                                        ._playlistIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PlaylistItemTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PlaylistItemTableTable,
      PlaylistItemTableData,
      $$PlaylistItemTableTableFilterComposer,
      $$PlaylistItemTableTableOrderingComposer,
      $$PlaylistItemTableTableAnnotationComposer,
      $$PlaylistItemTableTableCreateCompanionBuilder,
      $$PlaylistItemTableTableUpdateCompanionBuilder,
      (PlaylistItemTableData, $$PlaylistItemTableTableReferences),
      PlaylistItemTableData,
      PrefetchHooks Function({bool playlistId})
    >;
typedef $$SubscriptionTableTableCreateCompanionBuilder =
    SubscriptionTableCompanion Function({
      Value<int> id,
      Value<DateTime> createdAt,
      Value<String?> podcastId,
      required String title,
      Value<String?> author,
      Value<String?> artworkUrl,
      required String feedUrl,
      Value<int> totalEpisodes,
      Value<DateTime> subscribedAt,
      Value<bool> haveNewEpisode,
      Value<DateTime> updateTime,
      Value<DateTime> lastListenAt,
    });
typedef $$SubscriptionTableTableUpdateCompanionBuilder =
    SubscriptionTableCompanion Function({
      Value<int> id,
      Value<DateTime> createdAt,
      Value<String?> podcastId,
      Value<String> title,
      Value<String?> author,
      Value<String?> artworkUrl,
      Value<String> feedUrl,
      Value<int> totalEpisodes,
      Value<DateTime> subscribedAt,
      Value<bool> haveNewEpisode,
      Value<DateTime> updateTime,
      Value<DateTime> lastListenAt,
    });

class $$SubscriptionTableTableFilterComposer
    extends Composer<_$AppDatabase, $SubscriptionTableTable> {
  $$SubscriptionTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get podcastId => $composableBuilder(
    column: $table.podcastId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get author => $composableBuilder(
    column: $table.author,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get artworkUrl => $composableBuilder(
    column: $table.artworkUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get feedUrl => $composableBuilder(
    column: $table.feedUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalEpisodes => $composableBuilder(
    column: $table.totalEpisodes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get subscribedAt => $composableBuilder(
    column: $table.subscribedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get haveNewEpisode => $composableBuilder(
    column: $table.haveNewEpisode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updateTime => $composableBuilder(
    column: $table.updateTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastListenAt => $composableBuilder(
    column: $table.lastListenAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SubscriptionTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SubscriptionTableTable> {
  $$SubscriptionTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get podcastId => $composableBuilder(
    column: $table.podcastId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get author => $composableBuilder(
    column: $table.author,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get artworkUrl => $composableBuilder(
    column: $table.artworkUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get feedUrl => $composableBuilder(
    column: $table.feedUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalEpisodes => $composableBuilder(
    column: $table.totalEpisodes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get subscribedAt => $composableBuilder(
    column: $table.subscribedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get haveNewEpisode => $composableBuilder(
    column: $table.haveNewEpisode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updateTime => $composableBuilder(
    column: $table.updateTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastListenAt => $composableBuilder(
    column: $table.lastListenAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SubscriptionTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SubscriptionTableTable> {
  $$SubscriptionTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get podcastId =>
      $composableBuilder(column: $table.podcastId, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get author =>
      $composableBuilder(column: $table.author, builder: (column) => column);

  GeneratedColumn<String> get artworkUrl => $composableBuilder(
    column: $table.artworkUrl,
    builder: (column) => column,
  );

  GeneratedColumn<String> get feedUrl =>
      $composableBuilder(column: $table.feedUrl, builder: (column) => column);

  GeneratedColumn<int> get totalEpisodes => $composableBuilder(
    column: $table.totalEpisodes,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get subscribedAt => $composableBuilder(
    column: $table.subscribedAt,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get haveNewEpisode => $composableBuilder(
    column: $table.haveNewEpisode,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updateTime => $composableBuilder(
    column: $table.updateTime,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastListenAt => $composableBuilder(
    column: $table.lastListenAt,
    builder: (column) => column,
  );
}

class $$SubscriptionTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SubscriptionTableTable,
          SubscriptionTableData,
          $$SubscriptionTableTableFilterComposer,
          $$SubscriptionTableTableOrderingComposer,
          $$SubscriptionTableTableAnnotationComposer,
          $$SubscriptionTableTableCreateCompanionBuilder,
          $$SubscriptionTableTableUpdateCompanionBuilder,
          (
            SubscriptionTableData,
            BaseReferences<
              _$AppDatabase,
              $SubscriptionTableTable,
              SubscriptionTableData
            >,
          ),
          SubscriptionTableData,
          PrefetchHooks Function()
        > {
  $$SubscriptionTableTableTableManager(
    _$AppDatabase db,
    $SubscriptionTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SubscriptionTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SubscriptionTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SubscriptionTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<String?> podcastId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> author = const Value.absent(),
                Value<String?> artworkUrl = const Value.absent(),
                Value<String> feedUrl = const Value.absent(),
                Value<int> totalEpisodes = const Value.absent(),
                Value<DateTime> subscribedAt = const Value.absent(),
                Value<bool> haveNewEpisode = const Value.absent(),
                Value<DateTime> updateTime = const Value.absent(),
                Value<DateTime> lastListenAt = const Value.absent(),
              }) => SubscriptionTableCompanion(
                id: id,
                createdAt: createdAt,
                podcastId: podcastId,
                title: title,
                author: author,
                artworkUrl: artworkUrl,
                feedUrl: feedUrl,
                totalEpisodes: totalEpisodes,
                subscribedAt: subscribedAt,
                haveNewEpisode: haveNewEpisode,
                updateTime: updateTime,
                lastListenAt: lastListenAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<String?> podcastId = const Value.absent(),
                required String title,
                Value<String?> author = const Value.absent(),
                Value<String?> artworkUrl = const Value.absent(),
                required String feedUrl,
                Value<int> totalEpisodes = const Value.absent(),
                Value<DateTime> subscribedAt = const Value.absent(),
                Value<bool> haveNewEpisode = const Value.absent(),
                Value<DateTime> updateTime = const Value.absent(),
                Value<DateTime> lastListenAt = const Value.absent(),
              }) => SubscriptionTableCompanion.insert(
                id: id,
                createdAt: createdAt,
                podcastId: podcastId,
                title: title,
                author: author,
                artworkUrl: artworkUrl,
                feedUrl: feedUrl,
                totalEpisodes: totalEpisodes,
                subscribedAt: subscribedAt,
                haveNewEpisode: haveNewEpisode,
                updateTime: updateTime,
                lastListenAt: lastListenAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SubscriptionTableTable, SubscriptionTableData>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $SubscriptionTableTable,
                    SubscriptionTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SubscriptionTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SubscriptionTableTable,
      SubscriptionTableData,
      $$SubscriptionTableTableFilterComposer,
      $$SubscriptionTableTableOrderingComposer,
      $$SubscriptionTableTableAnnotationComposer,
      $$SubscriptionTableTableCreateCompanionBuilder,
      $$SubscriptionTableTableUpdateCompanionBuilder,
      (
        SubscriptionTableData,
        BaseReferences<
          _$AppDatabase,
          $SubscriptionTableTable,
          SubscriptionTableData
        >,
      ),
      SubscriptionTableData,
      PrefetchHooks Function()
    >;
typedef $$DownloadTableTableCreateCompanionBuilder =
    DownloadTableCompanion Function({
      Value<int> id,
      Value<DateTime> createdAt,
      required String guid,
      required String title,
      required String description,
      Value<String?> author,
      Value<String?> imageUrl,
      required String contentUrl,
      required int length,
      required int duration,
    });
typedef $$DownloadTableTableUpdateCompanionBuilder =
    DownloadTableCompanion Function({
      Value<int> id,
      Value<DateTime> createdAt,
      Value<String> guid,
      Value<String> title,
      Value<String> description,
      Value<String?> author,
      Value<String?> imageUrl,
      Value<String> contentUrl,
      Value<int> length,
      Value<int> duration,
    });

class $$DownloadTableTableFilterComposer
    extends Composer<_$AppDatabase, $DownloadTableTable> {
  $$DownloadTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get guid => $composableBuilder(
    column: $table.guid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get author => $composableBuilder(
    column: $table.author,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contentUrl => $composableBuilder(
    column: $table.contentUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get length => $composableBuilder(
    column: $table.length,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get duration => $composableBuilder(
    column: $table.duration,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DownloadTableTableOrderingComposer
    extends Composer<_$AppDatabase, $DownloadTableTable> {
  $$DownloadTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get guid => $composableBuilder(
    column: $table.guid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get author => $composableBuilder(
    column: $table.author,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contentUrl => $composableBuilder(
    column: $table.contentUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get length => $composableBuilder(
    column: $table.length,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get duration => $composableBuilder(
    column: $table.duration,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DownloadTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $DownloadTableTable> {
  $$DownloadTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get guid =>
      $composableBuilder(column: $table.guid, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get author =>
      $composableBuilder(column: $table.author, builder: (column) => column);

  GeneratedColumn<String> get imageUrl =>
      $composableBuilder(column: $table.imageUrl, builder: (column) => column);

  GeneratedColumn<String> get contentUrl => $composableBuilder(
    column: $table.contentUrl,
    builder: (column) => column,
  );

  GeneratedColumn<int> get length =>
      $composableBuilder(column: $table.length, builder: (column) => column);

  GeneratedColumn<int> get duration =>
      $composableBuilder(column: $table.duration, builder: (column) => column);
}

class $$DownloadTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DownloadTableTable,
          DownloadTableData,
          $$DownloadTableTableFilterComposer,
          $$DownloadTableTableOrderingComposer,
          $$DownloadTableTableAnnotationComposer,
          $$DownloadTableTableCreateCompanionBuilder,
          $$DownloadTableTableUpdateCompanionBuilder,
          (
            DownloadTableData,
            BaseReferences<
              _$AppDatabase,
              $DownloadTableTable,
              DownloadTableData
            >,
          ),
          DownloadTableData,
          PrefetchHooks Function()
        > {
  $$DownloadTableTableTableManager(_$AppDatabase db, $DownloadTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DownloadTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DownloadTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DownloadTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<String> guid = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String?> author = const Value.absent(),
                Value<String?> imageUrl = const Value.absent(),
                Value<String> contentUrl = const Value.absent(),
                Value<int> length = const Value.absent(),
                Value<int> duration = const Value.absent(),
              }) => DownloadTableCompanion(
                id: id,
                createdAt: createdAt,
                guid: guid,
                title: title,
                description: description,
                author: author,
                imageUrl: imageUrl,
                contentUrl: contentUrl,
                length: length,
                duration: duration,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                required String guid,
                required String title,
                required String description,
                Value<String?> author = const Value.absent(),
                Value<String?> imageUrl = const Value.absent(),
                required String contentUrl,
                required int length,
                required int duration,
              }) => DownloadTableCompanion.insert(
                id: id,
                createdAt: createdAt,
                guid: guid,
                title: title,
                description: description,
                author: author,
                imageUrl: imageUrl,
                contentUrl: contentUrl,
                length: length,
                duration: duration,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DownloadTableTable, DownloadTableData>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $DownloadTableTable,
                    DownloadTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DownloadTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DownloadTableTable,
      DownloadTableData,
      $$DownloadTableTableFilterComposer,
      $$DownloadTableTableOrderingComposer,
      $$DownloadTableTableAnnotationComposer,
      $$DownloadTableTableCreateCompanionBuilder,
      $$DownloadTableTableUpdateCompanionBuilder,
      (
        DownloadTableData,
        BaseReferences<_$AppDatabase, $DownloadTableTable, DownloadTableData>,
      ),
      DownloadTableData,
      PrefetchHooks Function()
    >;
typedef $$StreamSubscriptionTableTableCreateCompanionBuilder =
    StreamSubscriptionTableCompanion Function({
      Value<int> id,
      Value<DateTime> createdAt,
      required String title,
      required String url,
      Value<DateTime> startAt,
      Value<bool> isOnline,
      Value<String?> cover,
      Value<String?> uuid,
    });
typedef $$StreamSubscriptionTableTableUpdateCompanionBuilder =
    StreamSubscriptionTableCompanion Function({
      Value<int> id,
      Value<DateTime> createdAt,
      Value<String> title,
      Value<String> url,
      Value<DateTime> startAt,
      Value<bool> isOnline,
      Value<String?> cover,
      Value<String?> uuid,
    });

class $$StreamSubscriptionTableTableFilterComposer
    extends Composer<_$AppDatabase, $StreamSubscriptionTableTable> {
  $$StreamSubscriptionTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startAt => $composableBuilder(
    column: $table.startAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isOnline => $composableBuilder(
    column: $table.isOnline,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cover => $composableBuilder(
    column: $table.cover,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnFilters(column),
  );
}

class $$StreamSubscriptionTableTableOrderingComposer
    extends Composer<_$AppDatabase, $StreamSubscriptionTableTable> {
  $$StreamSubscriptionTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startAt => $composableBuilder(
    column: $table.startAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isOnline => $composableBuilder(
    column: $table.isOnline,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cover => $composableBuilder(
    column: $table.cover,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$StreamSubscriptionTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $StreamSubscriptionTableTable> {
  $$StreamSubscriptionTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get url =>
      $composableBuilder(column: $table.url, builder: (column) => column);

  GeneratedColumn<DateTime> get startAt =>
      $composableBuilder(column: $table.startAt, builder: (column) => column);

  GeneratedColumn<bool> get isOnline =>
      $composableBuilder(column: $table.isOnline, builder: (column) => column);

  GeneratedColumn<String> get cover =>
      $composableBuilder(column: $table.cover, builder: (column) => column);

  GeneratedColumn<String> get uuid =>
      $composableBuilder(column: $table.uuid, builder: (column) => column);
}

class $$StreamSubscriptionTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StreamSubscriptionTableTable,
          StreamSubscriptionTableData,
          $$StreamSubscriptionTableTableFilterComposer,
          $$StreamSubscriptionTableTableOrderingComposer,
          $$StreamSubscriptionTableTableAnnotationComposer,
          $$StreamSubscriptionTableTableCreateCompanionBuilder,
          $$StreamSubscriptionTableTableUpdateCompanionBuilder,
          (
            StreamSubscriptionTableData,
            BaseReferences<
              _$AppDatabase,
              $StreamSubscriptionTableTable,
              StreamSubscriptionTableData
            >,
          ),
          StreamSubscriptionTableData,
          PrefetchHooks Function()
        > {
  $$StreamSubscriptionTableTableTableManager(
    _$AppDatabase db,
    $StreamSubscriptionTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StreamSubscriptionTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$StreamSubscriptionTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$StreamSubscriptionTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> url = const Value.absent(),
                Value<DateTime> startAt = const Value.absent(),
                Value<bool> isOnline = const Value.absent(),
                Value<String?> cover = const Value.absent(),
                Value<String?> uuid = const Value.absent(),
              }) => StreamSubscriptionTableCompanion(
                id: id,
                createdAt: createdAt,
                title: title,
                url: url,
                startAt: startAt,
                isOnline: isOnline,
                cover: cover,
                uuid: uuid,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                required String title,
                required String url,
                Value<DateTime> startAt = const Value.absent(),
                Value<bool> isOnline = const Value.absent(),
                Value<String?> cover = const Value.absent(),
                Value<String?> uuid = const Value.absent(),
              }) => StreamSubscriptionTableCompanion.insert(
                id: id,
                createdAt: createdAt,
                title: title,
                url: url,
                startAt: startAt,
                isOnline: isOnline,
                cover: cover,
                uuid: uuid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $StreamSubscriptionTableTable,
                    StreamSubscriptionTableData
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $StreamSubscriptionTableTable,
                    StreamSubscriptionTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$StreamSubscriptionTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StreamSubscriptionTableTable,
      StreamSubscriptionTableData,
      $$StreamSubscriptionTableTableFilterComposer,
      $$StreamSubscriptionTableTableOrderingComposer,
      $$StreamSubscriptionTableTableAnnotationComposer,
      $$StreamSubscriptionTableTableCreateCompanionBuilder,
      $$StreamSubscriptionTableTableUpdateCompanionBuilder,
      (
        StreamSubscriptionTableData,
        BaseReferences<
          _$AppDatabase,
          $StreamSubscriptionTableTable,
          StreamSubscriptionTableData
        >,
      ),
      StreamSubscriptionTableData,
      PrefetchHooks Function()
    >;
typedef $$CloudHistoryTableTableCreateCompanionBuilder =
    CloudHistoryTableCompanion Function({
      Value<int> id,
      Value<DateTime> createdAt,
      required int trackId,
      required String title,
      required String author,
      required DateTime uploadedAt,
      Value<String?> artworkUrl,
      required int playbackCount,
      required int duration,
      required String shareLink,
    });
typedef $$CloudHistoryTableTableUpdateCompanionBuilder =
    CloudHistoryTableCompanion Function({
      Value<int> id,
      Value<DateTime> createdAt,
      Value<int> trackId,
      Value<String> title,
      Value<String> author,
      Value<DateTime> uploadedAt,
      Value<String?> artworkUrl,
      Value<int> playbackCount,
      Value<int> duration,
      Value<String> shareLink,
    });

class $$CloudHistoryTableTableFilterComposer
    extends Composer<_$AppDatabase, $CloudHistoryTableTable> {
  $$CloudHistoryTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get trackId => $composableBuilder(
    column: $table.trackId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get author => $composableBuilder(
    column: $table.author,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get uploadedAt => $composableBuilder(
    column: $table.uploadedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get artworkUrl => $composableBuilder(
    column: $table.artworkUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get playbackCount => $composableBuilder(
    column: $table.playbackCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get duration => $composableBuilder(
    column: $table.duration,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get shareLink => $composableBuilder(
    column: $table.shareLink,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CloudHistoryTableTableOrderingComposer
    extends Composer<_$AppDatabase, $CloudHistoryTableTable> {
  $$CloudHistoryTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get trackId => $composableBuilder(
    column: $table.trackId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get author => $composableBuilder(
    column: $table.author,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get uploadedAt => $composableBuilder(
    column: $table.uploadedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get artworkUrl => $composableBuilder(
    column: $table.artworkUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get playbackCount => $composableBuilder(
    column: $table.playbackCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get duration => $composableBuilder(
    column: $table.duration,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get shareLink => $composableBuilder(
    column: $table.shareLink,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CloudHistoryTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $CloudHistoryTableTable> {
  $$CloudHistoryTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get trackId =>
      $composableBuilder(column: $table.trackId, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get author =>
      $composableBuilder(column: $table.author, builder: (column) => column);

  GeneratedColumn<DateTime> get uploadedAt => $composableBuilder(
    column: $table.uploadedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get artworkUrl => $composableBuilder(
    column: $table.artworkUrl,
    builder: (column) => column,
  );

  GeneratedColumn<int> get playbackCount => $composableBuilder(
    column: $table.playbackCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get duration =>
      $composableBuilder(column: $table.duration, builder: (column) => column);

  GeneratedColumn<String> get shareLink =>
      $composableBuilder(column: $table.shareLink, builder: (column) => column);
}

class $$CloudHistoryTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CloudHistoryTableTable,
          CloudHistoryTableData,
          $$CloudHistoryTableTableFilterComposer,
          $$CloudHistoryTableTableOrderingComposer,
          $$CloudHistoryTableTableAnnotationComposer,
          $$CloudHistoryTableTableCreateCompanionBuilder,
          $$CloudHistoryTableTableUpdateCompanionBuilder,
          (
            CloudHistoryTableData,
            BaseReferences<
              _$AppDatabase,
              $CloudHistoryTableTable,
              CloudHistoryTableData
            >,
          ),
          CloudHistoryTableData,
          PrefetchHooks Function()
        > {
  $$CloudHistoryTableTableTableManager(
    _$AppDatabase db,
    $CloudHistoryTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CloudHistoryTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CloudHistoryTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CloudHistoryTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> trackId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> author = const Value.absent(),
                Value<DateTime> uploadedAt = const Value.absent(),
                Value<String?> artworkUrl = const Value.absent(),
                Value<int> playbackCount = const Value.absent(),
                Value<int> duration = const Value.absent(),
                Value<String> shareLink = const Value.absent(),
              }) => CloudHistoryTableCompanion(
                id: id,
                createdAt: createdAt,
                trackId: trackId,
                title: title,
                author: author,
                uploadedAt: uploadedAt,
                artworkUrl: artworkUrl,
                playbackCount: playbackCount,
                duration: duration,
                shareLink: shareLink,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                required int trackId,
                required String title,
                required String author,
                required DateTime uploadedAt,
                Value<String?> artworkUrl = const Value.absent(),
                required int playbackCount,
                required int duration,
                required String shareLink,
              }) => CloudHistoryTableCompanion.insert(
                id: id,
                createdAt: createdAt,
                trackId: trackId,
                title: title,
                author: author,
                uploadedAt: uploadedAt,
                artworkUrl: artworkUrl,
                playbackCount: playbackCount,
                duration: duration,
                shareLink: shareLink,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CloudHistoryTableTable, CloudHistoryTableData>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $CloudHistoryTableTable,
                    CloudHistoryTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CloudHistoryTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CloudHistoryTableTable,
      CloudHistoryTableData,
      $$CloudHistoryTableTableFilterComposer,
      $$CloudHistoryTableTableOrderingComposer,
      $$CloudHistoryTableTableAnnotationComposer,
      $$CloudHistoryTableTableCreateCompanionBuilder,
      $$CloudHistoryTableTableUpdateCompanionBuilder,
      (
        CloudHistoryTableData,
        BaseReferences<
          _$AppDatabase,
          $CloudHistoryTableTable,
          CloudHistoryTableData
        >,
      ),
      CloudHistoryTableData,
      PrefetchHooks Function()
    >;
typedef $$FavoriteTableTableCreateCompanionBuilder =
    FavoriteTableCompanion Function({
      Value<int> id,
      Value<DateTime> createdAt,
      required int audioId,
    });
typedef $$FavoriteTableTableUpdateCompanionBuilder =
    FavoriteTableCompanion Function({
      Value<int> id,
      Value<DateTime> createdAt,
      Value<int> audioId,
    });

class $$FavoriteTableTableFilterComposer
    extends Composer<_$AppDatabase, $FavoriteTableTable> {
  $$FavoriteTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get audioId => $composableBuilder(
    column: $table.audioId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FavoriteTableTableOrderingComposer
    extends Composer<_$AppDatabase, $FavoriteTableTable> {
  $$FavoriteTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get audioId => $composableBuilder(
    column: $table.audioId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FavoriteTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $FavoriteTableTable> {
  $$FavoriteTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get audioId =>
      $composableBuilder(column: $table.audioId, builder: (column) => column);
}

class $$FavoriteTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FavoriteTableTable,
          FavoriteTableData,
          $$FavoriteTableTableFilterComposer,
          $$FavoriteTableTableOrderingComposer,
          $$FavoriteTableTableAnnotationComposer,
          $$FavoriteTableTableCreateCompanionBuilder,
          $$FavoriteTableTableUpdateCompanionBuilder,
          (
            FavoriteTableData,
            BaseReferences<
              _$AppDatabase,
              $FavoriteTableTable,
              FavoriteTableData
            >,
          ),
          FavoriteTableData,
          PrefetchHooks Function()
        > {
  $$FavoriteTableTableTableManager(_$AppDatabase db, $FavoriteTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FavoriteTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FavoriteTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FavoriteTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> audioId = const Value.absent(),
              }) => FavoriteTableCompanion(
                id: id,
                createdAt: createdAt,
                audioId: audioId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                required int audioId,
              }) => FavoriteTableCompanion.insert(
                id: id,
                createdAt: createdAt,
                audioId: audioId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FavoriteTableTable, FavoriteTableData>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $FavoriteTableTable,
                    FavoriteTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FavoriteTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FavoriteTableTable,
      FavoriteTableData,
      $$FavoriteTableTableFilterComposer,
      $$FavoriteTableTableOrderingComposer,
      $$FavoriteTableTableAnnotationComposer,
      $$FavoriteTableTableCreateCompanionBuilder,
      $$FavoriteTableTableUpdateCompanionBuilder,
      (
        FavoriteTableData,
        BaseReferences<_$AppDatabase, $FavoriteTableTable, FavoriteTableData>,
      ),
      FavoriteTableData,
      PrefetchHooks Function()
    >;
typedef $$LyricsTableTableCreateCompanionBuilder =
    LyricsTableCompanion Function({
      Value<int> id,
      Value<DateTime> createdAt,
      required int audioId,
      required String lyrics,
    });
typedef $$LyricsTableTableUpdateCompanionBuilder =
    LyricsTableCompanion Function({
      Value<int> id,
      Value<DateTime> createdAt,
      Value<int> audioId,
      Value<String> lyrics,
    });

class $$LyricsTableTableFilterComposer
    extends Composer<_$AppDatabase, $LyricsTableTable> {
  $$LyricsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get audioId => $composableBuilder(
    column: $table.audioId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lyrics => $composableBuilder(
    column: $table.lyrics,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LyricsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $LyricsTableTable> {
  $$LyricsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get audioId => $composableBuilder(
    column: $table.audioId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lyrics => $composableBuilder(
    column: $table.lyrics,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LyricsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $LyricsTableTable> {
  $$LyricsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get audioId =>
      $composableBuilder(column: $table.audioId, builder: (column) => column);

  GeneratedColumn<String> get lyrics =>
      $composableBuilder(column: $table.lyrics, builder: (column) => column);
}

class $$LyricsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LyricsTableTable,
          LyricsTableData,
          $$LyricsTableTableFilterComposer,
          $$LyricsTableTableOrderingComposer,
          $$LyricsTableTableAnnotationComposer,
          $$LyricsTableTableCreateCompanionBuilder,
          $$LyricsTableTableUpdateCompanionBuilder,
          (
            LyricsTableData,
            BaseReferences<_$AppDatabase, $LyricsTableTable, LyricsTableData>,
          ),
          LyricsTableData,
          PrefetchHooks Function()
        > {
  $$LyricsTableTableTableManager(_$AppDatabase db, $LyricsTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LyricsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LyricsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LyricsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> audioId = const Value.absent(),
                Value<String> lyrics = const Value.absent(),
              }) => LyricsTableCompanion(
                id: id,
                createdAt: createdAt,
                audioId: audioId,
                lyrics: lyrics,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                required int audioId,
                required String lyrics,
              }) => LyricsTableCompanion.insert(
                id: id,
                createdAt: createdAt,
                audioId: audioId,
                lyrics: lyrics,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LyricsTableTable, LyricsTableData>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $LyricsTableTable,
                    LyricsTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LyricsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LyricsTableTable,
      LyricsTableData,
      $$LyricsTableTableFilterComposer,
      $$LyricsTableTableOrderingComposer,
      $$LyricsTableTableAnnotationComposer,
      $$LyricsTableTableCreateCompanionBuilder,
      $$LyricsTableTableUpdateCompanionBuilder,
      (
        LyricsTableData,
        BaseReferences<_$AppDatabase, $LyricsTableTable, LyricsTableData>,
      ),
      LyricsTableData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$PlaylistTableTableTableManager get playlistTable =>
      $$PlaylistTableTableTableManager(_db, _db.playlistTable);
  $$PlaylistItemTableTableTableManager get playlistItemTable =>
      $$PlaylistItemTableTableTableManager(_db, _db.playlistItemTable);
  $$SubscriptionTableTableTableManager get subscriptionTable =>
      $$SubscriptionTableTableTableManager(_db, _db.subscriptionTable);
  $$DownloadTableTableTableManager get downloadTable =>
      $$DownloadTableTableTableManager(_db, _db.downloadTable);
  $$StreamSubscriptionTableTableTableManager get streamSubscriptionTable =>
      $$StreamSubscriptionTableTableTableManager(
        _db,
        _db.streamSubscriptionTable,
      );
  $$CloudHistoryTableTableTableManager get cloudHistoryTable =>
      $$CloudHistoryTableTableTableManager(_db, _db.cloudHistoryTable);
  $$FavoriteTableTableTableManager get favoriteTable =>
      $$FavoriteTableTableTableManager(_db, _db.favoriteTable);
  $$LyricsTableTableTableManager get lyricsTable =>
      $$LyricsTableTableTableManager(_db, _db.lyricsTable);
}
