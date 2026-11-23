import 'package:sound_center/features/local_audio/data/repositories/mixin/lyrics.dart';
import 'package:sound_center/features/local_audio/data/repositories/mixin/metadata.dart';
import 'package:sound_center/features/local_audio/data/repositories/mixin/playlsit.dart';
import 'package:sound_center/features/local_audio/domain/repositories/audio_repository.dart';

abstract class AudioRepositoryImp
    with LyricsOperations, MetadataOperations, PlaylistOperations
    implements AudioRepository {}
