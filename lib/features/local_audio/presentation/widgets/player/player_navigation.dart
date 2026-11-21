import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sound_center/core/util/audio/audio_util.dart';
import 'package:sound_center/features/local_audio/data/repositories/local_player_rpository_imp.dart';
import 'package:sound_center/features/local_audio/domain/entities/audio.dart';
import 'package:sound_center/features/local_audio/presentation/bloc/local_bloc.dart';
import 'package:sound_center/features/local_audio/presentation/widgets/player/metadata_dialog.dart';
import 'package:sound_center/shared/Repository/player_repository.dart';
import 'package:sound_center/shared/widgets/media_controller_button.dart';
import 'package:sound_center/shared/widgets/player/play_pause_button.dart';

class PlayerNavigation extends StatefulWidget {
  const PlayerNavigation({super.key, required this.changeHeader});

  final Function changeHeader;

  @override
  State<PlayerNavigation> createState() => _PlayerNavigationState();
}

class _PlayerNavigationState extends State<PlayerNavigation> {
  final LocalPlayerRepositoryImp imp = LocalPlayerRepositoryImp();

  late final LocalBloc _localBloc;

  int total = 1;
  int pass = 0;
  bool seeking = false;
  bool isFavorite = false;

  StreamSubscription<int>? _posSub;
  StreamSubscription<int>? _durSub;
  StreamSubscription<AudioEntity?>? _audioSub;

  @override
  void initState() {
    super.initState();
    _localBloc = BlocProvider.of<LocalBloc>(context);
    _setupStreams();
  }

  @override
  void dispose() {
    _posSub?.cancel();
    _durSub?.cancel();
    _audioSub?.cancel();
    super.dispose();
  }

  Future<void> _setupStreams() async {
    // Duration Stream
    _durSub = imp.durationStream.listen((ms) {
      total = ms;
      if (!seeking) _updateUi();
    });

    // Position Stream
    _posSub = imp.positionStream.listen((ms) {
      if (!seeking) {
        pass = ms;
        _updateUi();
      }
    });

    _audioSub = imp.audioChangedStream.listen((audio) async {
      isFavorite = await AudioUtil.isFavorite(imp.getCurrentAudio!.id);
      _updateUi();
    });

    // Init values once
    Future.microtask(() async {
      total = await imp.getDuration();
      pass = imp.getCurrentPosition();
      isFavorite = await AudioUtil.isFavorite(imp.getCurrentAudio!.id);
      _updateUi();
    });
  }

  @override
  Widget build(BuildContext context) {
    pass = pass.clamp(0, total);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          spacing: 5,
          mainAxisSize: .min,
          children: [
            IconButton(
              onPressed: () {
                widget.changeHeader.call();
              },
              icon: Icon(Icons.lyrics_rounded),
            ),
            IconButton(
              onPressed: () {
                LocalEvent event;
                if (isFavorite) {
                  event = RemoveFromFavorites(audio: imp.getCurrentAudio!);
                } else {
                  event = AddToFavorites(audio: imp.getCurrentAudio!);
                }
                BlocProvider.of<LocalBloc>(context).add(event);
                setState(() {
                  isFavorite = !isFavorite;
                });
              },
              icon: Icon(
                isFavorite
                    ? Icons.favorite_rounded
                    : Icons.favorite_border_rounded,
              ),
            ),
            IconButton(
              onPressed: () async {
                await showDialog(
                  context: context,
                  builder: (_) => MetadataDialog(audio: imp.getCurrentAudio!),
                );
                return;
              },
              icon: Icon(Icons.edit_note_rounded),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            convertTime(pass),
            Expanded(
              child: Slider(
                value: pass.toDouble(),
                max: total.toDouble(),
                inactiveColor: Colors.grey,
                onChanged: (val) {
                  seeking = true;
                  pass = val.toInt();
                  _updateUi();
                },
                onChangeStart: (_) => seeking = true,
                onChangeEnd: (val) {
                  seeking = false;
                  imp.seek(Duration(milliseconds: val.floor()));
                },
              ),
            ),
            convertTime(total),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            MediaControllerButton(
              svg: imp.repeatMode == AudioRepeatMode.noRepeat
                  ? "assets/icons/no-repeat.svg"
                  : imp.repeatMode == AudioRepeatMode.repeatOne
                  ? "assets/icons/repeat-one.svg"
                  : "assets/icons/repeat-all.svg",
              onPressed: () {
                imp.changeRepeatState();
                _updateUi();
              },
            ),

            MediaControllerButton(
              svg: 'assets/icons/previous.svg',
              onPressed: () async {
                _localBloc.add(PlayPreviousAudio());
                await _refreshAfterTrackChange();
              },
            ),

            PlayPauseButton(
              isPlaying: imp.isPlaying(),
              onPressed: () async {
                await imp.togglePlayState();
                _updateUi();
              },
            ),

            MediaControllerButton(
              svg: 'assets/icons/next.svg',
              onPressed: () async {
                _localBloc.add(PlayNextAudio());
                await _refreshAfterTrackChange();
              },
            ),

            MediaControllerButton(
              svg: 'assets/icons/shuffle.svg',
              color: imp.isShuffle()
                  ? Theme.of(context).sliderTheme.thumbColor
                  : Theme.of(context).iconTheme.color!.withValues(alpha: 0.5),
              onPressed: () {
                imp.changeShuffleState();
                _updateUi();
              },
            ),
          ],
        ),
      ],
    );
  }

  Future<void> _refreshAfterTrackChange() async {
    pass = 0;
    total = await imp.getDuration();
    _updateUi();
  }

  Widget convertTime(int input) {
    return Text(AudioUtil.convertSeekBarTime(input));
  }

  void _updateUi() {
    if (mounted) setState(() {});
  }
}
