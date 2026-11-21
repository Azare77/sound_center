import 'dart:async';
import 'dart:io';

import 'package:audio_metadata_reader/audio_metadata_reader.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sound_center/core/util/text_util.dart';
import 'package:sound_center/features/local_audio/data/repositories/local_audio_repository.dart';
import 'package:sound_center/features/local_audio/data/repositories/local_player_rpository_imp.dart';
import 'package:sound_center/features/local_audio/domain/entities/audio.dart';
import 'package:sound_center/features/local_audio/domain/entities/lyrics.dart';

class LyricsPage extends StatefulWidget {
  const LyricsPage({super.key});

  @override
  State<LyricsPage> createState() => _LyricsPageState();
}

class _LyricsPageState extends State<LyricsPage> with WidgetsBindingObserver {
  /// بعد از فراخوانی seek، هر رویدادی که داخل این پنجره‌ی زمانی از positionStream
  /// برسه، صرف‌نظر از مقدارش، "stale" در نظر گرفته میشه و نادیده گرفته میشه.
  static const Duration _seekSettleWindow = Duration(milliseconds: 450);

  /// بعد از اینکه کاربر دستی اسکرول کرد (و اسکرول کاملاً متوقف شد)، تا این
  /// مدت اسکرول خودکار (سینک با پخش) غیرفعال می‌مونه تا کاربر فرصت خوندن داشته باشه.
  static const Duration _postScrollGrace = Duration(seconds: 3);

  /// فاصله‌ی مجازی برای تشخیص اینکه آیا یه ScrollEnd واقعاً پایان کل حرکته
  /// یا فقط پایان فاز drag قبل از شروع فاز momentum (fling) است.
  static const Duration _scrollEndDebounce = Duration(milliseconds: 150);

  final _service = LocalAudioRepository();
  final _imp = LocalPlayerRepositoryImp();
  final _scroll = ScrollController();

  StreamSubscription<int>? _sub;
  StreamSubscription<AudioEntity?>? _audioSub;
  List<LyricLine> _lines = [];

  /// کلید هر آیتم لیریکس برای اسکرول دقیق با ensureVisible
  List<GlobalKey> _itemKeys = [];

  int _position = 0;
  int _active = -1;
  int _lastScrolled = -1;

  bool _loading = true;
  bool _synced = false;
  int? currentId;

  // هر seek یه generation جدید می‌گیره؛ فقط رویدادهایی که بعد از deadline
  // برسن پردازش میشن. این کار مستقل از مقدار پوزیشنه، پس مشکل خط‌های
  // نزدیک به هم رو هم حل می‌کنه.
  int _seekGen = 0;
  DateTime? _seekDeadline;

  // وضعیت اسکرول دستی کاربر: تا وقتی true باشه (یا در پنجره‌ی grace باشیم)
  // اسکرول خودکار به خط فعال غیرفعاله؛ فقط هایلایت متن آپدیت میشه.
  bool _userScrolling = false;
  Timer? _scrollEndTimer;
  DateTime? _autoScrollSuppressedUntil;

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
    _scrollEndTimer?.cancel();
    _scroll.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _lastScrolled = -1;
      _seekDeadline = null;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        _updateActive();
        _scrollToIndex(_active);
      });
    } else if (state == AppLifecycleState.paused) {
      _seekGen++;
      _seekDeadline = null;
    }
  }

  void _onAudioChanged(dynamic _) {
    if (!mounted) return;
    if (_imp.getCurrentAudio!.id == currentId) return;
    // یه seek یا deadline معلق از آهنگ قبلی نباید روی لیریک جدید اثر بذاره
    _seekGen++;
    _seekDeadline = null;

    // سرکوب اسکرول خودکار ناشی از اسکرول دستی روی لیریک قبلی دیگه معنی نداره
    _scrollEndTimer?.cancel();
    _userScrolling = false;
    _autoScrollSuppressedUntil = null;

    // پوزیشن پخش رو صفر کن تا تا قبل از رسیدن اولین رویداد واقعی از
    // positionStream برای آهنگ جدید، هایلایت اشتباه (مال آهنگ قبلی) نشون داده نشه
    _position = 0;
    _lastScrolled = -1;

    // لیست رو بدون انیمیشن ببر بالا؛ چون لیریک جدید قراره از صفر لود بشه،
    // نباید کاربر وسط اسکرول آهنگ قبلی رو ببینه
    if (_scroll.hasClients) {
      _scroll.jumpTo(0);
    }

    _load();
  }

  Future<void> _load() async {
    final audio = _imp.getCurrentAudio!;
    currentId = audio.id;
    setState(() {
      _loading = true;
      _lines = [];
      _itemKeys = [];
      _active = -1;
      _lastScrolled = -1;
    });

    try {
      final lyrics = await _service.getLyrics(
        title: audio.title,
        artist: audio.artist,
        album: audio.album,
        duration: audio.duration ~/ 1000,
      );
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

    // اسکرول خودکار (سینک با پخش) رو فقط وقتی اجرا کن که کاربر الان
    // داره دستی اسکرول نمی‌کنه و در پنجره‌ی grace بعد از آخرین اسکرول دستی هم نیستیم.
    if (_autoScrollSuppressed) return;
    _scrollToIndex(index);
  }

  void _scrollToIndex(int index) {
    if (index < 0 || index == _lastScrolled) return;
    if (index >= _itemKeys.length) return;
    _lastScrolled = index;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final ctx = _itemKeys[index].currentContext;
      if (!_scroll.hasClients || ctx == null) {
        _lastScrolled = -1;
        return;
      }
      Scrollable.ensureVisible(
        ctx,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
        alignment: 0.5, // خط فعال وسط صفحه
      );
    });
  }

  /// رویدادهای اسکرول لیست رو رصد می‌کنه تا تشخیص بده کاربر داره دستی
  /// اسکرول می‌کنه یا نه. فقط رویدادهایی با dragDetails != null (یعنی واقعاً
  /// با انگشت شروع شدن) به‌عنوان "شروع اسکرول دستی" در نظر گرفته میشن؛
  /// اسکرول‌های برنامه‌ای ما (animateTo برای سینک یا seek) تریگرش نمی‌کنن.
  bool _onScrollNotification(ScrollNotification notification) {
    if (notification is ScrollStartNotification) {
      if (notification.dragDetails != null || _userScrolling) {
        // یا لمس مستقیم کاربره، یا ادامه‌ی فاز momentum بعد از رها کردن انگشت
        _userScrolling = true;
        _scrollEndTimer?.cancel();
        _autoScrollSuppressedUntil = null;
      }
    } else if (notification is ScrollEndNotification) {
      if (_userScrolling) {
        // ممکنه این فقط پایان فاز drag باشه و بلافاصله فاز fling شروع بشه؛
        // یه debounce کوتاه می‌ذاریم تا مطمئن بشیم واقعاً تموم شده.
        _scrollEndTimer?.cancel();
        _scrollEndTimer = Timer(_scrollEndDebounce, () {
          if (!mounted) return;
          _userScrolling = false;
          _autoScrollSuppressedUntil = DateTime.now().add(_postScrollGrace);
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

    // تپ روی یه خط یه درخواست صریحه؛ همیشه باید اسکرول کنه، حتی اگه
    // الان در پنجره‌ی سرکوب اسکرول خودکار باشیم. برای همین مستقیم
    // _scrollToIndex صدا زده میشه، نه از مسیر _updateActive.
    setState(() {
      _position = t.inMilliseconds;
      _active = index;
    });
    _scrollToIndex(index);

    try {
      await _imp.seek(t);
    } catch (_) {
      // seek شکست خورده؛ دیگه هیچ رویداد واقعی از positionStream برای این
      // seek نمی‌رسه، پس فیلتر زمانی باید فوری لغو بشه، نه منتظر گذشتن
      // خودِ deadline بمونه. شرط myGen == _seekGen هم لازمه که اگه در همین
      // فاصله یه seek جدیدتر (gen بالاتر) شروع شده، deadline اون رو پاک نکنیم.
      if (myGen == _seekGen) {
        _seekDeadline = null;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accent = theme.colorScheme.primary;
    final textColor = theme.colorScheme.onSurface;

    if (_loading) {
      return Center(child: CircularProgressIndicator(color: accent));
    }
    if (_lines.isEmpty) {
      return _emptyState(
        accent,
        Icons.lyrics_outlined,
        'Lyrics not found',
        'No lyrics for this track',
      );
    }
    return NotificationListener<ScrollNotification>(
      onNotification: _onScrollNotification,
      child: ListView.builder(
        controller: _scroll,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
        itemCount: _lines.length,
        itemBuilder: (_, i) {
          final isActive = _synced && i == _active;
          final text = _lines[i].text;
          return Directionality(
            textDirection: TextUtil.getTextDirection(text),
            child: GestureDetector(
              key: _itemKeys[i],
              behavior: HitTestBehavior.opaque,
              onTap: _synced ? () => _seekTo(i) : null,
              child: Padding(
                // فاصله‌ی عمودی بین خطوط لیریکس
                padding: const EdgeInsets.symmetric(vertical: 15),
                child: Directionality(
                  textDirection: TextUtil.getTextDirection(text),
                  child: Align(
                    alignment: .centerStart,
                    child: Text(
                      text,
                      textDirection: TextUtil.getTextDirection(text),
                      style: TextStyle(
                        color: isActive
                            ? accent
                            : textColor.withValues(alpha: 0.4),
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _emptyState(
    Color accent,
    IconData icon,
    String title,
    String subtitle,
  ) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 52, color: accent),
            const SizedBox(height: 16),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white54),
            ),
          ],
        ),
      ),
    );
  }
}
