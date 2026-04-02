import 'package:flutter/material.dart';
import 'dart:ui';
import '../core/utils/theme.dart';
import '../core/constants/app_strings.dart';
import 'main_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _goTo(BuildContext ctx, int index) {
    // Use navigator to switch tab via ancestor state
    final state = ctx.findAncestorStateOfType<MainScreenState>();
    state?.onNavTap(index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background glow
          Positioned(top: -60, right: -40, child: _orb(AppTheme.glowGold, 200)),
          Positioned(bottom: 120, left: -80, child: _orb(AppTheme.glowGreen, 150)),
          SafeArea(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              children: [
                // Greeting header
                Row(
                  children: [
                    Container(
                      width: 50, height: 50,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [AppTheme.primaryGold, AppTheme.primaryGoldDim],
                        ),
                      ),
                      child: const Icon(Icons.person, color: AppTheme.backgroundDark, size: 28),
                    ),
                    const SizedBox(width: 14),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '🌙 ${AppStrings.greeting}',
                          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppTheme.textPrimary),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          AppStrings.greetingSub,
                          style: TextStyle(fontSize: 13, color: AppTheme.textMuted),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 28),
                // Next prayer card
                _glassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            AppStrings.nextPrayer,
                            style: TextStyle(color: AppTheme.textMuted, fontSize: 13, fontWeight: FontWeight.w600),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppTheme.accentTeal.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              'ASR',
                              style: TextStyle(color: AppTheme.accentTeal, fontSize: 12, fontWeight: FontWeight.w700),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        '4:32 PM',
                        style: const TextStyle(fontSize: 36, fontWeight: FontWeight.w800, color: AppTheme.textPrimary),
                      ),
                      const SizedBox(height: 8),
                      LinearProgressIndicator(
                        value: 0.65,
                        backgroundColor: AppTheme.textMuted.withOpacity(0.2),
                        valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.primaryGold),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '2h 14m remaining',
                        style: TextStyle(color: AppTheme.textMuted, fontSize: 12),
                      ),
                    ],
                  ),
                ),
                // Prayer times row
                _glassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Today's Prayers",
                        style: const TextStyle(color: AppTheme.textSecondary, fontSize: 14, fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: _prayerChips(),
                      ),
                    ],
                  ),
                ),
                // Quick access buttons — wired to navigation
                const SizedBox(height: 8),
                Row(
                  children: [
                    _quickBtn(context, Icons.menu_book_outlined, AppStrings.quickQuran, const Color(0xFF10B981), 1),
                    _quickBtn(context, Icons.chat_outlined, AppStrings.quickAI, const Color(0xFF6366F1), 2),
                    _quickBtn(context, Icons.loop, AppStrings.quickTasbeeh, AppTheme.primaryGold, 3),
                  ],
                ),
                // Daily ayah
                const SizedBox(height: 8),
                _glassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 32, height: 32,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppTheme.primaryGold.withOpacity(0.15),
                            ),
                            child: const Icon(Icons.format_quote, color: AppTheme.primaryGold, size: 18),
                          ),
                          const SizedBox(width: 10),
                          Text(
                            AppStrings.dailyAyah,
                            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppTheme.textPrimary),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      const Text(
                        'إِنَّ مَعَ الْعُسْرِ يُسْرًا',
                        style: TextStyle(fontSize: 24, height: 2, color: AppTheme.primaryGold, fontFamily: 'Amiri'),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 14),
                      const Text(
                        'Indeed, with hardship comes ease.',
                        style: TextStyle(fontSize: 14, color: AppTheme.textSecondary, height: 1.6),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        '— Ash-Sharh 94:6',
                        style: TextStyle(fontSize: 12, color: AppTheme.textMuted, fontStyle: FontStyle.italic),
                        textAlign: TextAlign.right,
                      ),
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

  Widget _glassCard({required Widget child}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [AppTheme.cardBg, AppTheme.cardBg.withOpacity(0.6)],
            ),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: Colors.white.withOpacity(0.08), width: 0.5),
          ),
          child: child,
        ),
      ),
    );
  }

  Widget _orb(Color color, double size) {
    return Container(width: size, height: size, decoration: BoxDecoration(shape: BoxShape.circle, color: color));
  }

  List<Widget> _prayerChips() {
    final prayers = [
      ('Fajr', '5:12'),
      ('Dhuhr', '12:18'),
      ('Asr', '4:32'),
      ('Maghrib', '6:41'),
      ('Isha', '8:05'),
    ];
    return prayers.map((p) {
      final isActive = p.$1 == 'Asr';
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? AppTheme.primaryGold.withOpacity(0.15) : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isActive ? AppTheme.primaryGold : Colors.white.withOpacity(0.06),
            width: 1,
          ),
        ),
        child: Column(
          children: [
            Text(p.$1, style: TextStyle(color: isActive ? AppTheme.primaryGold : AppTheme.textMuted, fontSize: 11, fontWeight: FontWeight.w600)),
            const SizedBox(height: 4),
            Text(p.$2, style: const TextStyle(color: AppTheme.textPrimary, fontSize: 12, fontWeight: FontWeight.w700)),
          ],
        ),
      );
    }).toList();
  }

  Widget _quickBtn(BuildContext ctx, IconData icon, String label, Color color, int tabIndex) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.only(right: 8, bottom: 8),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () => _goTo(ctx, tabIndex),
            borderRadius: BorderRadius.circular(18),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: color.withOpacity(0.2)),
              ),
              child: Column(
                children: [
                  Icon(icon, color: color, size: 26),
                  const SizedBox(height: 8),
                  Text(label, style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w600)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
