import 'package:flutter/material.dart';
import '../core/utils/theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned(top: -80, left: -60, child: _orb(AppTheme.glowGold, 200)),
          Positioned(bottom: -40, right: -40, child: _orb(const Color(0x1A6366F1), 180)),
          SafeArea(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              children: [
                // Profile header
                Center(
                  child: Column(
                    children: [
                      Container(
                        width: 90, height: 90,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            colors: [AppTheme.primaryGold, AppTheme.primaryGoldDim],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: AppTheme.glowGold,
                              blurRadius: 30,
                              spreadRadius: 5,
                            ),
                          ],
                        ),
                        child: const Icon(Icons.person, size: 44, color: AppTheme.backgroundDark),
                      ),
                      const SizedBox(height: 16),
                      const Text('User',
                          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppTheme.textPrimary)),
                      const SizedBox(height: 4),
                      Text('user@email.com', style: TextStyle(fontSize: 14, color: AppTheme.textMuted)),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                // Settings
                _section('Settings'),
                _tile(Icons.dark_mode_outlined, 'Appearance', 'Dark Theme'),
                _tile(Icons.notifications_outlined, 'Notifications', 'Prayer alerts'),
                _tile(Icons.language_outlined, 'Language', 'English'),
                _tile(Icons.volume_up_outlined, 'Reciter', 'Mishary Rashid'),

                const SizedBox(height: 16),
                _section('Streaks'),
                _statsRow(),

                const SizedBox(height: 16),
                _section('App'),
                _tile(Icons.info_outline, 'About', 'Noor AI v1.0.0'),
                _tile(Icons.star_border, 'Rate App', ''),
                _tile(Icons.share_outlined, 'Share App', ''),

                const SizedBox(height: 24),
                // Logout
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.red.withOpacity(0.2)),
                    color: Colors.red.withOpacity(0.06),
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(16),
                      onTap: () => _logout(context),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.logout, color: Colors.red, size: 20),
                            const SizedBox(width: 10),
                            const Text('Log Out', style: TextStyle(color: Colors.red, fontSize: 16, fontWeight: FontWeight.w700)),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  'Noor AI  •  Version 1.0.0',
                  style: TextStyle(fontSize: 12, color: AppTheme.textMuted),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _tile(IconData icon, String title, String subtitle) {
    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: AppTheme.cardBg,
        border: Border.all(color: Colors.white.withOpacity(0.04)),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: () {},
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              children: [
                Icon(icon, size: 20, color: AppTheme.primaryGold),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: const TextStyle(color: AppTheme.textPrimary, fontSize: 14, fontWeight: FontWeight.w500)),
                      if (subtitle.isNotEmpty)
                        Text(subtitle, style: TextStyle(color: AppTheme.textMuted, fontSize: 12)),
                    ],
                  ),
                ),
                Icon(Icons.chevron_right, size: 20, color: AppTheme.textMuted.withOpacity(0.5)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _section(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 10),
      child: Text(title,
          style: TextStyle(fontSize: 13, color: AppTheme.textMuted, fontWeight: FontWeight.w600, letterSpacing: 0.5)),
    );
  }

  Widget _statsRow() {
    final stats = [
      ('7', 'Day Streak', Icons.local_fire_department_outlined),
      ('142', 'Readings', Icons.menu_book_outlined),
      ('756', 'Tasbeeh', Icons.loop),
    ];
    return Row(
      children: stats.map((s) {
        return Expanded(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 4),
            padding: const EdgeInsets.symmetric(vertical: 14),
            decoration: BoxDecoration(
              color: AppTheme.cardBg,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.white.withOpacity(0.04)),
            ),
            child: Column(
              children: [
                Icon(s.$3, size: 20, color: AppTheme.primaryGold),
                const SizedBox(height: 6),
                Text(s.$1, style: const TextStyle(color: AppTheme.textPrimary, fontSize: 18, fontWeight: FontWeight.w800)),
                Text(s.$2, style: TextStyle(color: AppTheme.textMuted, fontSize: 11)),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _orb(Color c, double s) => Container(
      width: s, height: s, decoration: BoxDecoration(shape: BoxShape.circle, color: c));

  void _logout(BuildContext ctx) {
    // TODO: Sign out from Firebase, then navigate to LoginScreen
  }
}
