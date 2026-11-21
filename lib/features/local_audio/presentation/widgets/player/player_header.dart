import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sound_center/features/local_audio/data/repositories/local_player_rpository_imp.dart';
import 'package:sound_center/features/local_audio/presentation/bloc/local_bloc.dart';
import 'package:sound_center/features/local_audio/presentation/widgets/player/player_lyrics.dart';
import 'package:sound_center/features/local_audio/presentation/widgets/player/player_slider.dart';
import 'package:sound_center/shared/widgets/scrolling_text.dart';

class PlayerHeader extends StatefulWidget {
  const PlayerHeader({super.key, required this.index});

  final int index;

  @override
  State<PlayerHeader> createState() => _PlayerHeaderState();
}

class _PlayerHeaderState extends State<PlayerHeader> {
  final LocalPlayerRepositoryImp imp = LocalPlayerRepositoryImp();

  @override
  Widget build(BuildContext context) {
    final int index = widget.index;
    final size = MediaQuery.sizeOf(context);
    final isLandscape =
        MediaQuery.orientationOf(context) == Orientation.landscape;

    const double textH = 74;
    const double gap = 20;
    final double targetImg = isLandscape
        ? size.height * 0.55
        : size.width * 0.8 - 30;

    return LayoutBuilder(
      builder: (context, c) {
        final maxH = c.maxHeight;
        final safeH = (maxH - textH - gap).clamp(0.0, maxH);
        final contentH = index == 0 ? targetImg.clamp(0.0, safeH) : safeH;
        final textTop = index == 0 ? contentH + gap : maxH - textH;

        return Stack(
          clipBehavior: Clip.hardEdge,
          children: [
            AnimatedPositioned(
              duration: const Duration(milliseconds: 350),
              curve: Curves.easeInOutCubic,
              top: 0,
              left: 0,
              right: 0,
              height: contentH,
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 350),
                switchInCurve: Curves.easeInOutCubic,
                switchOutCurve: Curves.easeInOutCubic,
                layoutBuilder: (currentChild, previousChildren) => Stack(
                  alignment: Alignment.topCenter,
                  children: [...previousChildren, ?currentChild],
                ),
                transitionBuilder: (child, animation) {
                  final slide = Tween<Offset>(
                    begin: const Offset(0, 0.1),
                    end: Offset.zero,
                  ).animate(animation);
                  return FadeTransition(
                    opacity: animation,
                    child: SlideTransition(position: slide, child: child),
                  );
                },
                child: index == 0
                    ? const PlayerSlider(key: ValueKey('header'))
                    : const LyricsPage(key: ValueKey('lyrics')),
              ),
            ),
            AnimatedPositioned(
              duration: const Duration(milliseconds: 350),
              curve: Curves.easeInOutCubic,
              top: textTop,
              left: 16,
              right: 16,
              child: IgnorePointer(
                ignoring: index != 0,
                child: SizedBox(
                  height: textH,
                  child: BlocBuilder<LocalBloc, LocalState>(
                    builder: (BuildContext context, LocalState state) {
                      final song = imp.getCurrentAudio!;
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        spacing: 20,
                        children: [
                          ScrollingText(
                            song.title,
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 18),
                          ),
                          ScrollingText(
                            song.artist,
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 18),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
