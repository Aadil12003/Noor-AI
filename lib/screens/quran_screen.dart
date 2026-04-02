import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show Clipboard, SystemChannels;
import 'package:universal_html/html.dart' as html;
import 'package:just_audio/just_audio.dart' as mobile_audio;
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:io' show Platform;
import '../core/utils/theme.dart';
import '../services/quran_service.dart';
import '../services/islamic_knowledge.dart';
import 'ai_chat_screen.dart';

/// ---------- Quran Surah List Screen ----------

class QuranScreen extends StatefulWidget {
  const QuranScreen({super.key});

  @override
  State<QuranScreen> createState() => _QuranScreenState();
}

class _QuranScreenState extends State<QuranScreen> {
  final _searchCtrl = TextEditingController();

  List<SurahInfo> _surahs = [];
  List<SurahInfo> _filtered = [];
  bool _loadingSurahs = true;
  String? _surahError;
  bool _playFullSurah = false;

  @override
  void initState() {
    super.initState();
    _loadSurahs();
    _searchCtrl.addListener(() => _doSearch(_searchCtrl.text));
  }

  Future<void> _loadSurahs() async {
    try {
      final surahs = await QuranApi.getAllSurahs();
      if (mounted) {
        setState(() {
          _surahs = surahs;
          _filtered = surahs;
          _loadingSurahs = false;
          _surahError = null;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _loadingSurahs = false;
          _surahError = 'Failed to load surahs: $e';
        });
      }
    }
  }

  void _doSearch(String q) {
    setState(() {
      if (q.isEmpty) {
        _filtered = _surahs;
      } else {
        _filtered = _surahs
            .where((s) => s.nameEn.toLowerCase().contains(q.toLowerCase()) ||
                s.nameAr.contains(q))
            .toList();
      }
    });
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned(top: -60, right: -60, child: _orb(AppTheme.glowGold, 180)),
          Positioned(bottom: 80, left: -80, child: _orb(AppTheme.glowGreen, 140)),
          SafeArea(
            child: Column(
              children: [
                // Header
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 24, 20, 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 42, height: 42,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppTheme.accentGreen.withOpacity(0.12),
                            ),
                            child: const Icon(Icons.menu_book, color: AppTheme.accentGreen, size: 22),
                          ),
                          const SizedBox(width: 14),
                          const Text('Al-Quran',
                              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppTheme.textPrimary)),
                        ],
                      ),
                      const SizedBox(height: 16),
                      // Search
                      Container(
                        decoration: BoxDecoration(
                          color: AppTheme.cardBg,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: Colors.white.withOpacity(0.06)),
                        ),
                        child: TextField(
                          controller: _searchCtrl,
                          style: const TextStyle(color: AppTheme.textPrimary),
                          decoration: InputDecoration(
                            hintText: 'Search surah...',
                            hintStyle: TextStyle(color: AppTheme.textMuted, fontSize: 14),
                            prefixIcon: const Icon(Icons.search, color: AppTheme.textMuted, size: 20),
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      // Toggle full surah / per ayah
                      Row(
                        children: [
                          _toggleChip('Full Surah Audio', _playFullSurah, () => setState(() => _playFullSurah = !_playFullSurah)),
                          const SizedBox(width: 8),
                          _toggleChip('Per Ayah', !_playFullSurah, () => setState(() => _playFullSurah = !_playFullSurah)),
                        ],
                      ),
                    ],
                  ),
                ),
                // Content
                Expanded(
                  child: _buildSurahContent(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _toggleChip(String label, bool selected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? AppTheme.primaryGold.withOpacity(0.15) : AppTheme.cardBg,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected ? AppTheme.primaryGold.withOpacity(0.3) : Colors.white.withOpacity(0.06),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? AppTheme.primaryGold : AppTheme.textMuted,
            fontSize: 12,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildSurahContent() {
    if (_loadingSurahs) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(color: AppTheme.primaryGold),
            const SizedBox(height: 16),
            Text('Loading surahs...', style: TextStyle(color: AppTheme.textMuted)),
          ],
        ),
      );
    }

    if (_surahError != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.error_outline, size: 48, color: Colors.redAccent.withOpacity(0.7)),
              const SizedBox(height: 12),
              Text(
                _surahError!,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.redAccent, fontSize: 14),
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: _loadSurahs,
                icon: const Icon(Icons.refresh, size: 18),
                label: const Text('Retry'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryGold,
                  foregroundColor: AppTheme.backgroundDark,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: _filtered.length,
      itemBuilder: (context, idx) {
        final s = _filtered[idx];
        return _surahTile(s);
      },
    );
  }

  Widget _surahTile(SurahInfo s) {
    final isMeccan = s.revelationType.toLowerCase() == 'meccan';
    return GestureDetector(
      onTap: () => Navigator.of(context).push(PageRouteBuilder(
        pageBuilder: (_, __, ___) => AyahScreen(surah: s, playFullSurah: _playFullSurah),
        transitionsBuilder: (_, a, __, c) => SlideTransition(
          position: Tween(begin: const Offset(1, 0), end: Offset.zero).animate(
            CurvedAnimation(parent: a, curve: Curves.easeOutCubic),
          ),
          child: c,
        ),
        transitionDuration: const Duration(milliseconds: 350),
      )),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
          child: Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: AppTheme.cardBg,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white.withOpacity(0.06)),
            ),
            child: Row(
              children: [
                Container(
                  width: 40, height: 40,
                  decoration: BoxDecoration(
                    color: AppTheme.primaryGold.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: AppTheme.primaryGold.withOpacity(0.2)),
                  ),
                  child: Center(
                    child: Text('${s.id}',
                        style: TextStyle(color: AppTheme.primaryGold, fontSize: 14, fontWeight: FontWeight.w700)),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(s.nameEn,
                          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppTheme.textPrimary)),
                      const SizedBox(height: 4),
                      Text('${s.verses} verses  •  ${s.revelationType}',
                          style: TextStyle(fontSize: 12, color: AppTheme.textMuted)),
                    ],
                  ),
                ),
                Text(s.nameAr,
                    style: const TextStyle(fontSize: 20, color: AppTheme.primaryGold, fontFamily: 'Amiri')),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _orb(Color c, double s) => Container(
      width: s, height: s,
      decoration: BoxDecoration(shape: BoxShape.circle, color: c));
}

// ---------- Ayah Reader with Full Surah Audio ----------

class AyahScreen extends StatefulWidget {
  final SurahInfo surah;
  final bool playFullSurah;
  const AyahScreen({super.key, required this.surah, this.playFullSurah = false});

  @override
  State<AyahScreen> createState() => _AyahScreenState();
}

class _AyahScreenState extends State<AyahScreen> {
  bool _loading = true;
  String? _error;

  List<AyahInfo> _ayahs = [];

  // Audio state - Web
  html.AudioElement? _webAudio;
  bool _isPlaying = false;
  int? _highlightedAyah;
  int? _playingAyah;
  double _audioProgress = 0.0;
  Timer? _progressTimer;
  html.AudioElement? _webFullAudio; // For full surah playback (web only)
  bool _webFullAudioPlaying = false;

  // Audio state - Mobile
  mobile_audio.AudioPlayer? _mobileAudioPlayer;
  mobile_audio.AudioPlayer? _mobileFullPlayer;

  // Scroll controller to scroll to highlighted ayah
  final _scrollCtrl = ScrollController();

  // Bookmark state
  Set<int> _bookmarkedAyahs = {};

  bool get _isMobile => !html.window.navigator.userAgent.contains('Flutter test');

  @override
  void initState() {
    super.initState();
    _loadAyahs();
    _loadBookmarks();
  }

  // --- Bookmarks (Persistent) ---

  static const _bookmarkKeyPrefix = 'bookmark_';

  Future<void> _loadBookmarks() async {
    final prefs = await SharedPreferences.getInstance();
    final keys = prefs.getKeys().where((k) => k.startsWith(_bookmarkKeyPrefix)).toList();
    final ayahs = <int>{};
    for (final key in keys) {
      if (prefs.getBool(key) == true) {
        final parts = key.replaceFirst(_bookmarkKeyPrefix, '').split('_');
        if (parts.length == 2 && int.parse(parts[0]) == widget.surah.id) {
          ayahs.add(int.parse(parts[1]));
        }
      }
    }
    if (mounted) {
      setState(() => _bookmarkedAyahs = ayahs);
    }
  }

  Future<void> _toggleBookmark(AyahInfo ayah) async {
    final prefs = await SharedPreferences.getInstance();
    final key = '${_bookmarkKeyPrefix}${widget.surah.id}_${ayah.numberInSurah}';
    final isBookmarked = _bookmarkedAyahs.contains(ayah.numberInSurah);

    if (isBookmarked) {
      await prefs.remove(key);
      setState(() => _bookmarkedAyahs.remove(ayah.numberInSurah));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Removed bookmark for ${widget.surah.nameEn}:${ayah.numberInSurah}'), duration: const Duration(seconds: 1)),
      );
    } else {
      await prefs.setBool(key, true);
      setState(() => _bookmarkedAyahs.add(ayah.numberInSurah));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Bookmarked ${widget.surah.nameEn}:${ayah.numberInSurah}'), duration: const Duration(seconds: 1)),
      );
    }
  }

  Future<void> _loadAyahs() async {
    if (!mounted) return;
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final ayahs = await QuranApi.getSurahAyahs(widget.surah.id);
      if (!mounted) return;
      setState(() {
        _ayahs = ayahs;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = 'Failed to load ayahs: $e';
      });
    }
  }

  // --- Per-Ayah Audio ---

  void _playAyah(AyahInfo ayah) {
    if (ayah.audioUrl.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Audio not available for this ayah')),
      );
      return;
    }

    _stopFullAudio();
    _webAudio?.pause();

    final player = html.AudioElement(ayah.audioUrl);
    _webAudio = player;
    player.play();

    setState(() {
      _isPlaying = true;
      _playingAyah = ayah.numberInSurah;
      _highlightedAyah = ayah.numberInSurah;
    });

    player.addEventListener('ended', (dynamic _) {
      if (mounted) {
        setState(() {
          _isPlaying = false;
          _playingAyah = null;
          _highlightedAyah = null;
        });
      }
    });

    player.addEventListener('error', (dynamic _) {
      if (mounted) {
        setState(() { _isPlaying = false; _playingAyah = null; _highlightedAyah = null; });
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Audio playback failed')));
      }
    });
  }

  void _stopAudio() {
    _webAudio?.pause();
    _webAudio = null;
    if (mounted) {
      setState(() {
        _isPlaying = false;
        _playingAyah = null;
        _highlightedAyah = null;
      });
    }
  }

  // --- Full Surah Audio ---

  void _startFullSurahAudio() {
    _stopAudio();
    final url = QuranApi.getFullSurahAudioUrl(widget.surah.id);
    _webFullAudio?.pause();

    final player = html.AudioElement(url);
    player.preload = 'auto';
    _webFullAudio = player;

    player.addEventListener('canplay', (dynamic _) {
      if (mounted) {
        player.play();
        setState(() {
          _webFullAudioPlaying = true;
        });
        // Start progress sync
        _progressTimer?.cancel();
        _progressTimer = Timer.periodic(const Duration(milliseconds: 300), (t) {
          if (!mounted) return;
          final current = (player.currentTime as num?)?.toDouble() ?? 0.0;
          final duration = (player.duration as num?)?.toDouble() ?? 0.0;
          if (duration > 0) {
            setState(() => _audioProgress = current / duration);
          }
          // Highlight current ayah based on time
          _highlightAyahFromTime(current);
        });
      }
    });

    player.addEventListener('ended', (dynamic _) {
      if (mounted) {
        _stopFullAudio();
      }
    });

    player.addEventListener('error', (dynamic _) {
      if (mounted) {
        _stopFullAudio();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Full surah audio failed to load.')),
        );
      }
    });
  }

  void _stopFullAudio() {
    _webFullAudio?.pause();
    _webFullAudio = null;
    _progressTimer?.cancel();
    if (mounted) {
      setState(() {
        _webFullAudioPlaying = false;
        _audioProgress = 0.0;
        _highlightedAyah = null;
      });
    }
  }

  void _seekFullAudio(double fraction) {
    if (_webFullAudio == null) return;
    final duration = (_webFullAudio!.duration as num?)?.toDouble() ?? 0.0;
    _webFullAudio!.currentTime = duration * fraction;
  }

  /// Estimate which ayah is playing based on equal time division
  void _highlightAyahFromTime(double currentTime) {
    if (_ayahs.isEmpty) return;
    final duration = (_webFullAudio?.duration as num?)?.toDouble() ?? 0.0;
    if (duration <= 0) return;

    final fraction = currentTime / duration;
    final estimatedAyahIndex = (fraction * (_ayahs.length)).clamp(0, _ayahs.length - 1).toInt();
    final ayahNum = _ayahs[estimatedAyahIndex].numberInSurah;

    if (_highlightedAyah != ayahNum) {
      setState(() => _highlightedAyah = ayahNum);
      _scrollToAyah(ayahNum);
    }
  }

  void _scrollToAyah(int ayahNum) {
    final element = _ayahListGlobalKey.currentContext;
    if (element == null) return;

    final renderObject = element.findRenderObject();
    if (renderObject is RenderBox) {
      final target = renderObject.localToGlobal(Offset.zero).dy;
      _scrollCtrl.animateTo(
        _scrollCtrl.offset + target - 100,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  final _ayahListGlobalKey = GlobalKey();

  // --- AI Tafsir ---

  void _askAITafsir(AyahInfo ayah) {
    showDialog(
      context: context,
      barrierColor: AppTheme.backgroundDark.withOpacity(0.85),
      builder: (ctx) => _TafsirModal(surah: widget.surah, ayah: ayah, onOpenInChat: (ayahContext) {
        Navigator.pushAndRemoveUntil(
          ctx,
          MaterialPageRoute(builder: (_) => AIChatScreen(initialAyahContext: ayahContext)),
          (route) => route.isFirst,
        );
      }),
    );
  }

  // --- Share ---

  void _shareAyah(AyahInfo ayah) {
    final text = '${ayah.arabic}\n\n${ayah.translationEn.isNotEmpty ? ayah.translationEn : ""}\n\n'
        '— ${widget.surah.nameEn}:${ayah.numberInSurah}\nNoor AI';
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Copied to clipboard'), duration: const Duration(seconds: 1)),
    );
    html.window.navigator.clipboard?.writeText(text);
  }

  // --- Navigate to Chat ---

  void _navigateToChat(BuildContext ctxt, String ayahContext) {
    Navigator.pushAndRemoveUntil(
      ctxt,
      MaterialPageRoute(builder: (_) => AIChatScreen(initialAyahContext: ayahContext)),
      (route) => route.isFirst,
    );
  }

  @override
  void dispose() {
    _webAudio?.pause();
    _webAudio = null;
    _stopFullAudio();
    _scrollCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: -60, right: -40,
            child: Container(
              width: 180, height: 180,
              decoration: BoxDecoration(shape: BoxShape.circle, color: AppTheme.glowGold)),
          ),
          SafeArea(
            child: Column(
              children: [
                _buildHeader(),
                // Full surah audio controls
                if (_webFullAudioPlaying || widget.playFullSurah) ...[
                  _fullSurahControls(),
                ],
                Expanded(child: _buildContent()),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _fullSurahControls() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 8),
      decoration: BoxDecoration(
        color: AppTheme.cardBg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withOpacity(0.06)),
      ),
      child: Column(
        children: [
          // Progress bar
          GestureDetector(
            onHorizontalDragEnd: (details) {
              // Seek will be handled via tap
            },
            onTapDown: (details) {
              final box = context.findRenderObject() as RenderBox?;
              if (box == null) return;
              final fraction = details.localPosition.dx / box.size.width;
              _seekFullAudio(fraction.clamp(0.0, 1.0));
            },
            child: Container(
              height: 6,
              decoration: BoxDecoration(
                color: AppTheme.textMuted.withOpacity(0.2),
                borderRadius: BorderRadius.circular(3),
              ),
              child: FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: _audioProgress.clamp(0.0, 1.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: AppTheme.primaryGold,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.replay_10, size: 22),
                color: AppTheme.textSecondary,
                onPressed: () {
                  if (_webFullAudio != null) {
                    _webFullAudio!.currentTime = ((_webFullAudio!.currentTime as num?)?.toDouble() ?? 0.0) - 10.0;
                  }
                },
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: _webFullAudioPlaying ? _stopFullAudio : (_webFullAudio == null ? _startFullSurahAudio : () {
                  _webFullAudio?.play();
                  setState(() => _webFullAudioPlaying = true);
                }),
                child: Container(
                  width: 50, height: 50,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppTheme.primaryGold,
                    boxShadow: [BoxShadow(color: AppTheme.glowGold.withOpacity(0.3), blurRadius: 10)],
                  ),
                  child: Icon(
                    _webFullAudioPlaying ? Icons.pause : Icons.play_arrow,
                    color: AppTheme.backgroundDark,
                    size: 28,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                icon: const Icon(Icons.forward_10, size: 22),
                color: AppTheme.textSecondary,
                onPressed: () {
                  if (_webFullAudio != null) {
                    _webFullAudio!.currentTime = ((_webFullAudio!.currentTime as num?)?.toDouble() ?? 0.0) + 10.0;
                  }
                },
              ),
              const SizedBox(width: 12),
              // Stop button
              if (_webFullAudioPlaying)
                IconButton(
                  icon: const Icon(Icons.stop, size: 20),
                  color: Colors.redAccent,
                  onPressed: _stopFullAudio,
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back_ios_new, color: AppTheme.textSecondary, size: 20),
                onPressed: () { Navigator.of(context).pop(); _stopFullAudio(); },
              ),
              Expanded(
                child: Text(
                  widget.surah.nameEn,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppTheme.textPrimary),
                ),
              ),
              // Quick full surah toggle
              GestureDetector(
                onTap: () {
                  if (_webFullAudioPlaying) {
                    _stopFullAudio();
                  } else {
                    _startFullSurahAudio();
                  }
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: _webFullAudioPlaying ? AppTheme.primaryGold.withOpacity(0.2) : AppTheme.cardBg,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: _webFullAudioPlaying ? AppTheme.primaryGold.withOpacity(0.3) : Colors.white.withOpacity(0.06),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(_webFullAudioPlaying ? Icons.pause : Icons.play_circle_outline, size: 16,
                          color: _webFullAudioPlaying ? AppTheme.primaryGold : AppTheme.accentTeal),
                      const SizedBox(width: 6),
                      Text(
                        _webFullAudioPlaying ? 'Pause' : 'Full',
                        style: TextStyle(
                          color: _webFullAudioPlaying ? AppTheme.primaryGold : AppTheme.accentTeal,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Text('No. ${widget.surah.id}', style: TextStyle(fontSize: 12, color: AppTheme.textMuted)),
              const SizedBox(width: 12),
              const Text('•', style: TextStyle(color: AppTheme.textMuted)),
              const SizedBox(width: 12),
              Text('${widget.surah.verses} ayahs', style: TextStyle(fontSize: 12, color: AppTheme.textMuted)),
              const SizedBox(width: 12),
              const Text('•', style: TextStyle(color: AppTheme.textMuted)),
              const SizedBox(width: 12),
              Chip(
                label: Text(widget.surah.revelationType,
                    style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
                backgroundColor: AppTheme.primaryGold.withOpacity(0.12),
                side: BorderSide.none,
                labelPadding: const EdgeInsets.symmetric(horizontal: 8),
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildContent() {
    if (_loading) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(color: AppTheme.primaryGold),
            const SizedBox(height: 16),
            Text('Loading ${widget.surah.nameEn}...',
                style: TextStyle(color: AppTheme.textMuted)),
          ],
        ),
      );
    }

    if (_error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.error_outline, size: 48, color: Colors.redAccent.withOpacity(0.7)),
              const SizedBox(height: 12),
              Text(_error!, textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.redAccent, fontSize: 14)),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: _loadAyahs,
                icon: const Icon(Icons.refresh, size: 18),
                label: const Text('Retry'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryGold,
                  foregroundColor: AppTheme.backgroundDark,
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (_ayahs.isEmpty) {
      return Center(
        child: Text('No ayahs found.', style: TextStyle(color: AppTheme.textMuted)),
      );
    }

    return ListView.builder(
      key: _ayahListGlobalKey,
      controller: _scrollCtrl,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: _ayahs.length,
      itemBuilder: (_, idx) {
        final a = _ayahs[idx];
        return _ayahCard(a);
      },
    );
  }

  Widget _ayahCard(AyahInfo a) {
    final highlighted = _highlightedAyah == a.numberInSurah;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: highlighted ? AppTheme.primaryGold.withOpacity(0.06) : AppTheme.cardBg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: highlighted ? AppTheme.primaryGold.withOpacity(0.3) : Colors.white.withOpacity(0.06),
          width: highlighted ? 1.5 : 0.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Number + Actions row
          Row(
            children: [
              Container(
                width: 28, height: 28,
                decoration: BoxDecoration(
                  color: AppTheme.primaryGold.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Text('${a.numberInSurah}',
                      style: TextStyle(color: AppTheme.primaryGold, fontSize: 12, fontWeight: FontWeight.w700)),
                ),
              ),
              const Spacer(),
              // Play / Stop (per ayah)
              if (!_webFullAudioPlaying)
                IconButton(
                  icon: Icon(_isPlaying && _playingAyah == a.numberInSurah ? Icons.stop : Icons.play_arrow,
                      size: 18, color: _isPlaying && _playingAyah == a.numberInSurah ? Colors.red : AppTheme.accentTeal),
                  onPressed: () => _isPlaying && _playingAyah == a.numberInSurah ? _stopAudio() : _playAyah(a),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  tooltip: 'Play recitation',
                ),
              const SizedBox(width: 8),
              // Bookmark
              IconButton(
                icon: Icon(_bookmarkedAyahs.contains(a.numberInSurah) ? Icons.bookmark : Icons.bookmark_border,
                    size: 18, color: AppTheme.primaryGold),
                onPressed: () => _toggleBookmark(a),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
              const SizedBox(width: 8),
              // Share
              IconButton(
                icon: const Icon(Icons.share, size: 16, color: AppTheme.accentGreen),
                onPressed: () => _shareAyah(a),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
              const SizedBox(width: 8),
              // AI Tafsir
              Container(
                decoration: BoxDecoration(
                  color: AppTheme.accentGreen.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: IconButton(
                  icon: const Icon(Icons.auto_awesome, size: 16, color: AppTheme.accentGreen),
                  onPressed: () => _askAITafsir(a),
                  padding: const EdgeInsets.all(6),
                  constraints: const BoxConstraints(),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Arabic text - large
          Text(
            a.arabic,
            style: const TextStyle(fontSize: 24, height: 2, color: AppTheme.textPrimary, fontFamily: 'Amiri'),
            textAlign: TextAlign.right,
          ),
          const SizedBox(height: 16),

          // Transliteration
          if (a.transliteration.isNotEmpty) ...[
            _labelText('Transliteration'),
            Text(
              a.transliteration,
              style: TextStyle(fontSize: 13, color: AppTheme.primaryGold.withOpacity(0.9), height: 1.6, fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 12),
          ],

          // English
          if (a.translationEn.isNotEmpty) ...[
            _labelText('English'),
            Text(
              a.translationEn,
              style: TextStyle(fontSize: 13, color: AppTheme.textSecondary, height: 1.6),
            ),
            const SizedBox(height: 12),
          ],

          // Urdu
          if (a.translationUr.isNotEmpty) ...[
            _labelText('Urdu'),
            Text(
              a.translationUr,
              style: const TextStyle(fontSize: 14, color: AppTheme.accentTeal, height: 1.8),
              textAlign: TextAlign.right,
              textDirection: TextDirection.rtl,
            ),
            const SizedBox(height: 12),
          ],

          // Hinglish
          if (a.translationHin.isNotEmpty) ...[
            _labelText('Hinglish'),
            Text(
              a.translationHin,
              style: TextStyle(fontSize: 13, color: AppTheme.textSecondary.withOpacity(0.8), height: 1.6),
            ),
            const SizedBox(height: 8),
          ],
        ],
      ),
    );
  }

  Widget _labelText(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: AppTheme.textMuted,
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}

// ---------- AI Tafsir Bottom Sheet / Modal ----------

class _TafsirModal extends StatefulWidget {
  final SurahInfo surah;
  final AyahInfo ayah;
  final void Function(String ayahContext) onOpenInChat;
  const _TafsirModal({required this.surah, required this.ayah, required this.onOpenInChat});

  @override
  State<_TafsirModal> createState() => _TafsirModalState();
}

class _TafsirModalState extends State<_TafsirModal> {
  bool _loading = true;
  String _explanation = '';
  String _meaning = '';
  String _context = '';
  String _simpleExplanation = '';

  @override
  void initState() {
    super.initState();
    _fetchTafsir();
  }

  Future<void> _fetchTafsir() async {
    await Future.delayed(const Duration(milliseconds: 500));
    if (!mounted) return;

    final tafsir = IslamicKnowledge.getAyahTafsir(widget.surah.id, widget.ayah.numberInSurah);

    setState(() {
      _loading = false;
      if (tafsir != null) {
        _explanation = _buildTafsirExplanation(tafsir);
      } else {
        _explanation = _generateFallbackTafsir();
      }
    });
  }

  String _buildTafsirExplanation(AyahTafsir t) {
    return '**${t.title}**\n'
        '**Surah ${widget.surah.nameEn}, Ayah ${widget.ayah.numberInSurah}**\n\n'

        '**Translation:**\n${widget.ayah.translationEn}\n\n'

        '${widget.ayah.transliteration.isNotEmpty ? '**Transliteration:**\n${widget.ayah.transliteration}\n\n' : ''}'

        '**Context of Revelation:**\n${t.context}\n\n'

        '**Simple Explanation:**\n${t.simpleExplanation}\n\n'

        '**Thematic Note:**\n${t.thematicNote}\n\n'

        '${widget.ayah.translationUr.isNotEmpty ? '**Urdu Translation:**\n${widget.ayah.translationUr}\n\n' : ''}'

        '*For detailed scholarly tafsir beyond this, please consult Ibn Kathir, Al-Jalalayn, or Al-Tabari.*';
  }

  String _generateFallbackTafsir() {
    return '**Tafsir of ${widget.surah.nameEn} : ${widget.ayah.numberInSurah}**\n\n'
        '${widget.ayah.arabic}\n\n'
        '**Translation:**\n${widget.ayah.translationEn}\n\n'
        '${widget.ayah.transliteration.isNotEmpty ? '**Transliteration:**\n${widget.ayah.transliteration}\n\n' : ''}'
        '${widget.ayah.translationUr.isNotEmpty ? '**Urdu:**\n${widget.ayah.translationUr}\n\n' : ''}'
        '**Simple Explanation:**\n'
        'This ayah from Surah ${widget.surah.nameEn} carries profound divine guidance. '
        'It teaches lessons about faith, righteousness, and Allah\'s infinite wisdom. '
        'For a deeper understanding with classical references (Ibn Kathir, Al-Tabari, Al-Jalalayn), '
        'please consult a qualified tafsir scholar or use the AI Chat tab for a detailed discussion.\n\n'
        '*This ayah is one of ${widget.surah.verses} ayahs in Surah ${widget.surah.nameEn}.*';
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 32),
      child: Container(
        constraints: const BoxConstraints(maxHeight: 600),
        decoration: BoxDecoration(
          color: AppTheme.backgroundDark,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: AppTheme.primaryGold.withOpacity(0.15)),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppTheme.backgroundDark,
              const Color(0xFF172033),
            ],
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Handle bar
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Container(
                width: 40, height: 4,
                decoration: BoxDecoration(
                  color: AppTheme.textMuted.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            // Title
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
              child: Row(
                children: [
                  Container(
                    width: 36, height: 36,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppTheme.primaryGold.withOpacity(0.12),
                    ),
                    child: const Icon(Icons.menu_book, color: AppTheme.primaryGold, size: 18),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Tafsir - ${widget.surah.nameEn} : ${widget.ayah.numberInSurah}',
                      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppTheme.textPrimary),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, size: 20, color: AppTheme.textMuted),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),
            // Ayah preview
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppTheme.cardBg,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white.withOpacity(0.06)),
                ),
                child: Text(
                  widget.ayah.arabic,
                  style: const TextStyle(fontSize: 18, height: 1.8, fontFamily: 'Amiri', color: AppTheme.textPrimary),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            // Content
            Flexible(
              child: _loading
                  ? Padding(
                      padding: const EdgeInsets.symmetric(vertical: 32),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CircularProgressIndicator(color: AppTheme.primaryGold),
                          const SizedBox(height: 16),
                          Text('Analyzing ayah...', style: TextStyle(color: AppTheme.textMuted)),
                        ],
                      ),
                    )
                  : SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                      child: Text(
                        _explanation,
                        style: const TextStyle(fontSize: 13, height: 1.7, color: AppTheme.textSecondary),
                      ),
                    ),
            ),
            // Footer - Open in chat
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 16),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        final ayahText = 'Explain Surah ${widget.surah.nameEn}, Ayah ${widget.ayah.numberInSurah}:\n${widget.ayah.arabic}\n\nEnglish: ${widget.ayah.translationEn}\nUrdu: ${widget.ayah.translationUr}';
                        widget.onOpenInChat(ayahText);
                      },
                      icon: const Icon(Icons.auto_awesome, size: 16),
                      label: const Text('Ask AI Chat'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppTheme.primaryGold,
                        side: BorderSide(color: AppTheme.primaryGold.withOpacity(0.3)),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
