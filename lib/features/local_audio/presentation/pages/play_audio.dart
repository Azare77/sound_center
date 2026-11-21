import 'package:material_ui/material_ui.dart';
import 'package:sound_center/features/local_audio/data/repositories/local_player_rpository_imp.dart';
import 'package:sound_center/features/local_audio/presentation/widgets/player/background_image.dart';
import 'package:sound_center/features/local_audio/presentation/widgets/player/player_header.dart';
import 'package:sound_center/features/local_audio/presentation/widgets/player/player_navigation.dart';
import 'package:sound_center/features/local_audio/presentation/widgets/player/player_ops.dart';
import 'package:sound_center/shared/widgets/player/player_page.dart';

class PlayAudio extends StatefulWidget {
  const PlayAudio({super.key});

  @override
  State<PlayAudio> createState() => _PlayAudioState();
}

class _PlayAudioState extends State<PlayAudio> {
  int _index = 0;

  void changeHeader() => setState(() => _index = _index == 0 ? 1 : 0);

  @override
  Widget build(BuildContext context) {
    return PlayerPage(
      backgroundImage: const LocalBackgroundImage(),
      playerOps: const PlayerOps(),
      header: PlayerHeader(index: _index),
      navigation: PlayerNavigation(changeHeader: changeHeader),
      playerRepository: LocalPlayerRepositoryImp(),
    );
  }
}
