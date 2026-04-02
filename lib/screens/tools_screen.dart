import 'dart:math';
import 'package:flutter/material.dart';
import 'dart:ui';
import '../core/utils/theme.dart';

class ToolsScreen extends StatelessWidget {
  const ToolsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned(top: -60, left: -80, child: _orb(AppTheme.glowGold, 180)),
          Positioned(bottom: 200, right: -60, child: _orb(const Color(0x226366F1), 140)),
          SafeArea(
            child: Column(
              children: [
                // Header
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 24, 20, 10),
                  child: Row(
                    children: [
                      Container(
                        width: 42, height: 42,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppTheme.accentTeal.withOpacity(0.12),
                        ),
                        child: const Icon(Icons.compass_calibration, color: AppTheme.accentTeal, size: 22),
                      ),
                      const SizedBox(width: 14),
                      const Text('Prayer Tools',
                          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppTheme.textPrimary)),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    children: [
                      // Tasbeeh counter
                      const _TasbeehWidget(),
                      // Prayer times
                      _prayerCard(),
                      // Qibla
                      _qiblaCard(),
                      // Daily Duas
                      _duasCard(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _orb(Color c, double s) => Container(width: s, height: s, decoration: BoxDecoration(shape: BoxShape.circle, color: c));

  Widget _prayerCard() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppTheme.cardBg,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white.withOpacity(0.06)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Prayer Times',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.textPrimary)),
              const SizedBox(height: 16),
              ..._prayerRows(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _qiblaCard() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppTheme.cardBg,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white.withOpacity(0.06)),
          ),
          child: Column(
            children: [
              const Text('Qibla Compass',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.textPrimary)),
              const SizedBox(height: 16),
              SizedBox(
                width: 160,
                height: 160,
                child: CustomPaint(
                  painter: _CompassPainter(),
                  child: Center(
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(color: AppTheme.primaryGold, shape: BoxShape.circle),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text('NE 45°',
                  style: TextStyle(fontSize: 14, color: AppTheme.textSecondary, fontWeight: FontWeight.w600)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _duasCard() {
    final duas = [
      ('Morning Dua', 'رَبِّ إِنِّي أَسْأَلُكَ عِلْمًا نَافِعًا وَرِزْقًا طَيِّبًا وَعَمَلًا مُتَقَبَّلًا', 'My Lord, I ask You for beneficial knowledge, good provision, and accepted deeds.', '— [Ibn Majah]'),
      ('Entering Home', 'بِسْمِ اللَّهِ وَلَجْنَا وَبِسْمِ اللَّهِ خَرَجْنَا وَعَلَى اللَّهِ رَبِّنَا تَوَكَّلْنَا', 'In the name of Allah we enter and exit, and upon our Lord we rely.', '— [Abu Dawud]'),
      ('Before Sleep', 'بِاسْمِكَ اللَّهُمَّ أَمُوتُ وَأَحْيَا', 'In Your name, O Allah, I die and I live.', '— [Bukhari]'),
      ('Waking Up', 'الْحَمْدُ لِلَّهِ الَّذِي أَحْيَانَا بَعْدَ مَا أَمَاتَنَا وَإِلَيْهِ النُّشُورُ', 'All praise is for Allah who gave us life after death, and to Him is the return.', '— [Bukhari]'),
      ('Before Eating', 'اللَّهُمَّ بَارِكْ لَنَا فِيمَا رَزَقْتَنَا وَقِنَا عَذَابَ النَّارِ بِسْمِ اللَّهِ', 'O Allah, bless our provision and protect us from the Fire. In the name of Allah.', '— [Ibn Hibban]'),
      ('After Eating', 'الْحَمْدُ لِلَّهِ الَّذِي أَطْعَمَنَا وَسَقَانَا وَجَعَلَنَا مُسْلِمِينَ', 'All praise is for Allah who fed us, gave us drink, and made us Muslims.', '— [Muslim]'),
      ('Entering Masjid', 'اللَّهُمَّ افْتَحْ لِي أَبْوَابَ رَحْمَتِكَ', 'O Allah, open the gates of Your mercy for me.', '— [Muslim]'),
      ('Leaving Masjid', 'اللَّهُمَّ إِنِّي أَسْأَلُكَ مِنْ فَضْلِكَ', 'O Allah, I ask You from Your bounty.', '— [Muslim]'),
      ('Seeking Forgiveness', 'أَسْتَغْفِرُ اللَّهَ الْعَظِيمَ الَّذِي لَا إِلَهَ إِلَّا هُوَ الْحَيُّ الْقَيُّومُ وَأَتُوبُ إِلَيْهِ', 'I seek the forgiveness of Allah, the Great, there is no god but He, the Living, the Self-Sustaining.', '— [Tirmidhi]'),
      ('For Guidance', 'اللَّهُمَّ اهْدِنِي وَسَدِّدْنِي', 'O Allah, guide me and set me on the right path.', '— [Muslim]'),
      ('Protection', 'اللَّهُمَّ إِنِّي أَعُوذُ بِكَ مِنَ الْهَمِّ وَالْحَزَنِ وَالْعَجْزِ وَالْكَسَلِ', 'O Allah, I seek refuge in You from worry, grief, incapacity, and laziness.', '— [Bukhari]'),
      ('Before Wudu', 'بِسْمِ اللَّهِ', 'In the name of Allah.', '— [Abu Dawud]'),
    ];
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          margin: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppTheme.cardBg,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white.withOpacity(0.06)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Daily Duas',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.textPrimary)),
              const SizedBox(height: 14),
              ...duas.map((d) => Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppTheme.primaryGold.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppTheme.primaryGold.withOpacity(0.08)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(d.$1,
                        style: TextStyle(color: AppTheme.primaryGold, fontSize: 11, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 6),
                    Text(d.$2,
                        style: const TextStyle(fontSize: 18, color: AppTheme.textPrimary, height: 2, fontFamily: 'Amiri'),
                        textAlign: TextAlign.right),
                    const SizedBox(height: 4),
                    Text(d.$3, style: TextStyle(fontSize: 12, color: AppTheme.textMuted, fontStyle: FontStyle.italic)),
                    Text(d.$4, style: TextStyle(fontSize: 11, color: AppTheme.textMuted)),
                  ],
                ),
              )),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _prayerRows() {
    final prayers = [
      ('Fajr', '5:12 AM', Icons.sunny_snowing),
      ('Dhuhr', '12:18 PM', Icons.wb_sunny_outlined),
      ('Asr', '4:32 PM', Icons.wb_twilight),
      ('Maghrib', '6:41 PM', Icons.nights_stay),
      ('Isha', '8:05 PM', Icons.dark_mode_outlined),
    ];
    return prayers.map((p) {
      final active = p.$1 == 'Asr';
      return Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: active ? AppTheme.primaryGold.withOpacity(0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: active ? AppTheme.primaryGold.withOpacity(0.2) : Colors.white.withOpacity(0.04)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(p.$3, color: active ? AppTheme.primaryGold : AppTheme.textMuted, size: 18),
                const SizedBox(width: 12),
                Text(p.$1,
                    style: TextStyle(
                      color: active ? AppTheme.primaryGold : AppTheme.textSecondary,
                      fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                      fontSize: 14,
                    )),
              ],
            ),
            Text(p.$2,
                style: const TextStyle(color: AppTheme.textPrimary, fontWeight: FontWeight.w600, fontSize: 14)),
          ],
        ),
      );
    }).toList();
  }
}

class _TasbeehWidget extends StatefulWidget {
  const _TasbeehWidget();

  @override
  State<_TasbeehWidget> createState() => _TasbeehState();
}

class _TasbeehState extends State<_TasbeehWidget> with TickerProviderStateMixin {
  int _count = 0;
  int _target = 33;
  late AnimationController _animCtrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _animCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 150));
    _scale = Tween<double>(begin: 0.92, end: 1.05).animate(
      CurvedAnimation(parent: _animCtrl, curve: Curves.easeOut),
    );
  }

  void _tap() {
    setState(() => _count++);
    _animCtrl.forward().then((_) => _animCtrl.reverse());
    if (_count >= _target) {
      // Completed cycle
    }
  }

  @override
  Widget build(BuildContext context) {
    final progress = (_count % _target) / _target;
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          margin: const EdgeInsets.fromLTRB(16, 0, 16, 8),
          padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [AppTheme.primaryGold.withOpacity(0.08), AppTheme.cardBg],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppTheme.primaryGold.withOpacity(0.12)),
          ),
          child: Row(
            children: [
              // Counter circle
              ScaleTransition(
                scale: _scale,
                child: GestureDetector(
                  onTap: _tap,
                  child: Container(
                    width: 100, height: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppTheme.primaryGold.withOpacity(0.12),
                      border: Border.all(color: AppTheme.primaryGold.withOpacity(0.25)),
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.glowGold.withOpacity(0.08),
                          blurRadius: 20,
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('$_count',
                            style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w800, color: AppTheme.primaryGold)),
                        Text('/ $_target', style: TextStyle(fontSize: 11, color: AppTheme.textMuted)),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Tasbeeh',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppTheme.textPrimary)),
                    const SizedBox(height: 6),
                    Text('SubhanAllah  •  Remaining: ${_target - (_count % _target)}',
                        style: TextStyle(fontSize: 13, color: AppTheme.textMuted)),
                    const SizedBox(height: 14),
                    Stack(
                      children: [
                        Container(
                          height: 4,
                          decoration: BoxDecoration(
                            color: AppTheme.textMuted.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                        FractionallySizedBox(
                          widthFactor: progress,
                          child: Container(
                            height: 4,
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(colors: [AppTheme.primaryGold, AppTheme.accentTeal]),
                              borderRadius: BorderRadius.all(Radius.circular(2)),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        _resetBtn(),
                        const SizedBox(width: 8),
                        _targetBtn(),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _resetBtn() {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => setState(() => _count = 0),
        borderRadius: BorderRadius.circular(10),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: Text('Reset', style: TextStyle(color: AppTheme.textMuted, fontSize: 12)),
        ),
      ),
    );
  }

  Widget _targetBtn() {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          setState(() {
            _target = _target == 33 ? 99 : 33;
            _count = 0;
          });
        },
        borderRadius: BorderRadius.circular(10),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: Text('Target: $_target', style: TextStyle(color: AppTheme.textMuted, fontSize: 12)),
        ),
      ),
    );
  }
}

class _CompassPainter extends CustomPainter {
  @override
  void paint(Canvas c, Size s) {
    final center = Offset(s.width / 2, s.height / 2);
    final radius = s.width / 2;

    // Outer ring
    final outerPaint = Paint()
      ..color = Colors.white.withOpacity(0.08)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    c.drawCircle(center, radius - 12, outerPaint);

    // Qibla arrow
    final arrowPaint = Paint()
      ..color = AppTheme.primaryGold
      ..strokeWidth = 2.5;
    c.drawLine(center, center.translate(0, -radius + 30), arrowPaint);
    c.drawCircle(Offset(center.dx, center.dy - radius + 30), 6, arrowPaint);

    // Cardinal points
    final textStyle = TextStyle(color: AppTheme.textSecondary, fontSize: 12, fontWeight: FontWeight.w600);
    final textPainter = TextPainter(
      textDirection: TextDirection.ltr,
    );
    for (final pair in [('N', 0), ('E', pi / 2), ('S', pi), ('W', 3 * pi / 2)]) {
      textPainter.text = TextSpan(text: pair.$1, style: textStyle);
      textPainter.layout();
      final angle = pair.$2;
      final x = center.dx + (radius - 28) * cos(angle) - textPainter.width / 2;
      final y = center.dy + (radius - 28) * sin(angle) - textPainter.height / 2;
      textPainter.paint(c, Offset(x, y));
    }
  }

  @override
  bool shouldRepaint(covariant _CompassPainter oldDelegate) => false;
}
