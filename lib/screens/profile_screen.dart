import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 100),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ─── PROFILE HEADER ───
              _buildProfileHeader(),

              const SizedBox(height: 40),

              // ─── SETTINGS ───
              _buildSectionTitle(
                Icons.settings_rounded,
                'การตั้งค่า',
                AppTheme.textMedium,
              ),
              const SizedBox(height: 14),
              _buildSettingsSection(),
            ],
          ),
        ),
      ),
    );
  }

  // ─── PROFILE HEADER ───
  Widget _buildProfileHeader() {
    return Container(
      margin: const EdgeInsets.fromLTRB(24, 40, 24, 0),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppTheme.accent,
            AppTheme.accent.withOpacity(0.85),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: AppTheme.accent.withOpacity(0.3),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          // Avatar
          Container(
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white.withOpacity(0.4), width: 3),
            ),
            child: const CircleAvatar(
              radius: 32,
              backgroundImage: AssetImage('assets/images/profile.png'),
            ),
          ),
          const SizedBox(width: 18),
          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'SetFlix User',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Premium Member ⭐',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.8),
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          // Edit icon
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(50),
            ),
            child: const Icon(Icons.edit_rounded, color: Colors.white, size: 18),
          ),
        ],
      ),
    );
  }

  // ─── SECTION TITLE ───
  Widget _buildSectionTitle(IconData icon, String title, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(width: 12),
          Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w900,
              color: AppTheme.textDark,
              letterSpacing: -0.5,
            ),
          ),
        ],
      ),
    );
  }

  // ─── SETTINGS ───
  Widget _buildSettingsSection() {
    final settings = [
      {'icon': Icons.notifications_outlined, 'title': 'การแจ้งเตือน', 'color': Colors.amber},
      {'icon': Icons.dark_mode_outlined, 'title': 'โหมดมืด', 'color': AppTheme.accent},
      {'icon': Icons.language_rounded, 'title': 'ภาษา', 'color': Colors.teal},
      {'icon': Icons.info_outline_rounded, 'title': 'เกี่ยวกับแอป', 'color': AppTheme.textMedium},
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Material(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppTheme.divider),
          ),
          child: ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: settings.length,
            separatorBuilder: (context, index) => const Divider(height: 1, color: AppTheme.divider),
            itemBuilder: (context, index) {
              final item = settings[index];
              return ListTile(
                leading: Icon(item['icon'] as IconData, color: item['color'] as Color, size: 22),
                title: Text(
                  item['title'] as String,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.textDark,
                  ),
                ),
                trailing: const Icon(Icons.chevron_right_rounded, color: AppTheme.textLight, size: 20),
                onTap: () {},
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
              );
            },
          ),
        ),
      ),
    );
  }
}
