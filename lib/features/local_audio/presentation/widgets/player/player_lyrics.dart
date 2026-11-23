import 'dart:async';
import 'dart:io';

import 'package:audio_metadata_reader/audio_metadata_reader.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sound_center/core/util/text_util.dart';
import 'package:sound_center/features/local_audio/data/repositories/local_audio_repository.dart';
import 'package:sound_center/features/local_audio/data/repositories/local_player_rpository_imp.dart';
import 'package:sound_center/features/local_audio/domain/entities/audio.dart';
import 'package:sound_center/features/local_audio/domain/entities/lyrics.dart';
import 'package:sound_center/generated/l10n.dart';
import 'package:sound_center/shared/widgets/loading.dart';

class LyricsPage extends StatefulWidget {
  const LyricsPage({super.key});

  @override
  State<LyricsPage> createState() => _LyricsPageState();
}

class _LyricsPageState extends State<LyricsPage> with WidgetsBindingObserver {
  static const Duration _seekSettleWindow = Duration(milliseconds: 450);
  static const Duration _postScrollGrace = Duration(seconds: 3);

  final _service = LocalAudioRepository();
  final _imp = LocalPlayerRepositoryImp();
  final _scroll = ScrollController();

  StreamSubscription<int>? _sub;
  StreamSubscription<AudioEntity?>? _audioSub;
  List<LyricLine> _lines = [];
  List<GlobalKey> _itemKeys = [];

  int _position = 0;
  int _active = -1;
  int _lastScrolled = -1;

  bool _loading = true;
  bool _synced = false;
  bool _instrumental = false;
  int? currentId;

  int _seekGen = 0;
  DateTime? _seekDeadline;

  bool _userScrolling = false;
  Timer? _graceTimer;
  DateTime? _autoScrollSuppressedUntil;
  bool _pendingScrollAfterGrace = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _load();
    _position = _imp.getCurrentPosition();
    _sub = _imp.positionStream.listen((p) {
      if (!mounted) return;

      final deadline = _seekDeadline;
      if (deadline != null) {
        if (DateTime.now().isBefore(deadline)) {
          return;
        }
        _seekDeadline = null;
      }

      setState(() => _position = p);
      _updateActive();
    });
    _audioSub = _imp.audioChangedStream.listen(_onAudioChanged);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _sub?.cancel();
    _audioSub?.cancel();
    _graceTimer?.cancel();
    _scroll.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _lastScrolled = -1;
      _seekDeadline = null;
      _userScrolling = false;
      _autoScrollSuppressedUntil = null;
      _pendingScrollAfterGrace = false;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        _updateActive();
        if (_active >= 0) _scrollToIndex(_active);
      });
    } else if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive) {
      _seekGen++;
      _seekDeadline = null;
    }
  }

  void _onAudioChanged(dynamic _) {
    if (!mounted) return;
    final audio = _imp.getCurrentAudio;
    if (audio == null) return;
    if (audio.id == currentId) return;

    _seekGen++;
    _seekDeadline = null;
    _graceTimer?.cancel();
    _userScrolling = false;
    _autoScrollSuppressedUntil = null;
    _pendingScrollAfterGrace = false;

    _position = 0;
    _lastScrolled = -1;

    if (_scroll.hasClients) {
      _scroll.jumpTo(0);
    }

    _load();
  }

  Future<void> _load({bool force = false}) async {
    final audio = _imp.getCurrentAudio!;
    currentId = audio.id;
    setState(() {
      _loading = true;
      _instrumental = false;
      _lines = [];
      _itemKeys = [];
      _active = -1;
      _lastScrolled = -1;
    });

    try {
      Lyrics? lyrics = await _service.getCachedLyrics(audio.id);
      lyrics ??= await _service.getLyrics(audio, force);
      if (!mounted) return;
      if (lyrics == null) {
        final metadata = readMetadata(File(audio.path));
        _lines =
            metadata.lyrics
                ?.split('\n')
                .where((l) => l.trim().isNotEmpty)
                .map((l) => LyricLine(Duration.zero, l.trim()))
                .toList() ??
            [];
        _synced = false;
      } else if (lyrics.syncedLyrics?.isNotEmpty == true) {
        _lines = lyrics.syncedLyricsList;
        _synced = true;
      } else if (lyrics.plainLyrics?.isNotEmpty == true) {
        _lines = lyrics.plainLyricsList;
        _synced = false;
      } else {
        _lines = [];
        _instrumental = lyrics.instrumental;
        _synced = false;
      }

      _itemKeys = List.generate(_lines.length, (_) => GlobalKey());

      setState(() => _loading = false);
      _updateActive();
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loading = false;
      });
    }
  }

  bool get _autoScrollSuppressed {
    if (_userScrolling) return true;
    final until = _autoScrollSuppressedUntil;
    return until != null && DateTime.now().isBefore(until);
  }

  void _updateActive() {
    if (!_synced || _lines.isEmpty) return;

    int index = -1;
    for (var i = 0; i < _lines.length; i++) {
      if (_lines[i].time.inMilliseconds <= _position) {
        index = i;
      } else {
        break;
      }
    }

    if (index == _active) return;
    setState(() => _active = index);

    if (_autoScrollSuppressed) {
      _pendingScrollAfterGrace = true;
      return;
    }
    _scrollToIndex(index);
  }

  void _scrollToIndex(int index) {
    if (index < 0 || index == _lastScrolled) return;
    if (index >= _itemKeys.length) return;
    _lastScrolled = index;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final ctx = _itemKeys[index].currentContext;
      if (!mounted || !_scroll.hasClients || ctx == null) {
        _lastScrolled = -1;
        return;
      }
      Scrollable.ensureVisible(
        ctx,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
        alignment: 0.5,
      );
    });
  }

  bool _onScrollNotification(ScrollNotification notification) {
    if (notification is ScrollStartNotification) {
      if (notification.dragDetails != null || _userScrolling) {
        _userScrolling = true;
        _graceTimer?.cancel();
        _autoScrollSuppressedUntil = null;
        _pendingScrollAfterGrace = false;
      }
    } else if (notification is ScrollEndNotification) {
      if (_userScrolling) {
        _graceTimer?.cancel();
        _autoScrollSuppressedUntil = DateTime.now().add(_postScrollGrace);
        _graceTimer = Timer(_postScrollGrace, () {
          if (!mounted) return;
          _autoScrollSuppressedUntil = null;
          _userScrolling = false;
          if (_pendingScrollAfterGrace) {
            _pendingScrollAfterGrace = false;
            _lastScrolled = -1;
            _scrollToIndex(_active);
          }
        });
      }
    }
    return false;
  }

  Future<void> _seekTo(int index) async {
    if (!_synced) return;
    final t = _lines[index].time;

    _seekGen++;
    final myGen = _seekGen;
    _seekDeadline = DateTime.now().add(_seekSettleWindow);

    setState(() {
      _position = t.inMilliseconds;
      _active = index;
    });
    _scrollToIndex(index);

    try {
      await _imp.seek(t);
    } catch (_) {
      if (myGen == _seekGen) {
        _seekDeadline = null;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accent = theme.sliderTheme.activeTrackColor!;
    final iconColor = theme.iconTheme.color!;
    final textColor = theme.colorScheme.onSurface;
    if (_loading) {
      return Loading(color: iconColor);
    }
    if (_lines.isEmpty && !_instrumental) {
      return _emptyState(
        Icons.lyrics_outlined,
        S.of(context).lyricsNotFound,
        true,
      );
    } else if (_instrumental) {
      return _emptyState(
        Icons.music_note_rounded,
        S.of(context).instrumental,
        false,
      );
    }
    return NotificationListener<ScrollNotification>(
      onNotification: _onScrollNotification,
      child: SingleChildScrollView(
        controller: _scroll,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < _lines.length; i++)
              _buildLine(i, accent, textColor),
          ],
        ),
      ),
    );
  }

  Widget _buildLine(int i, Color accent, Color textColor) {
    final isActive = _synced && i == _active;
    final text = _lines[i].text;
    return GestureDetector(
      key: _itemKeys[i],
      behavior: HitTestBehavior.opaque,
      onTap: _synced ? () => _seekTo(i) : null,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 15),
        child: Directionality(
          textDirection: TextUtil.getTextDirection(text),
          child: Align(
            alignment: .centerStart,
            child: Text(
              text,
              textDirection: TextUtil.getTextDirection(text),
              style: TextStyle(
                color: !_synced
                    ? textColor.withValues(alpha: 0.8)
                    : isActive
                    ? accent
                    : textColor.withValues(alpha: 0.4),
                fontSize: 20,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _emptyState(IconData icon, String title, bool showButton) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 15,
          children: [
            Icon(icon, size: 52),
            Text(
              title,
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w500),
            ),
            if (showButton)
              ElevatedButton(
                onPressed: () => _load(force: true),
                child: Text(S.of(context).tryAgain),
              ),
          ],
        ),
      ),
    );
  }
}
