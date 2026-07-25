import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background, // Match light theme background
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 100),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              const SizedBox(height: 32),
              
              _buildSectionTitle('ตั้งค่าแอปพลิเคชัน'),
              _buildSettingsGroup([
                _buildSettingsTile(Icons.wifi_rounded, AppTheme.primary, 'การดาวน์โหลดผ่าน Wi-Fi เท่านั้น', trailing: _buildSwitch(true)),
                _buildSettingsTile(Icons.hd_rounded, AppTheme.primary, 'คุณภาพวิดีโอ', trailing: const Text('อัตโนมัติ', style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.textLight))),
                _buildSettingsTile(Icons.dark_mode_rounded, AppTheme.primary, 'โหมดกลางคืน (Dark Mode)', trailing: _buildSwitch(false)),
                _buildSettingsTile(Icons.notifications_rounded, AppTheme.primary, 'การแจ้งเตือน'),
              ]),
              
              const SizedBox(height: 24),
              
              _buildSectionTitle('เกี่ยวกับและช่วยเหลือ'),
              _buildSettingsGroup([
                _buildSettingsTile(Icons.person_rounded, AppTheme.primary, 'บัญชีและการจัดการโปรไฟล์'),
                _buildSettingsTile(Icons.help_outline_rounded, AppTheme.primary, 'ศูนย์ช่วยเหลือ'),
                _buildSettingsTile(Icons.info_outline_rounded, AppTheme.primary, 'เกี่ยวกับ SetFlix'),
              ]),
              
              const SizedBox(height: 40),
              _buildLogoutButton(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 40, 24, 0),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                colors: [AppTheme.primary, AppTheme.accent],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.accent.withValues(alpha: 0.3),
                  blurRadius: 15,
                  offset: const Offset(0, 8),
                )
              ],
            ),
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppTheme.surface, width: 3),
              ),
              child: const CircleAvatar(
                radius: 42,
                backgroundColor: AppTheme.surface,
                child: Icon(Icons.person_rounded, size: 45, color: AppTheme.textLight),
              ),
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'SetFlix User',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -0.5,
                    color: AppTheme.textDark,
                  ),
                ),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppTheme.accent.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppTheme.accent.withValues(alpha: 0.2)),
                  ),
                  child: const Text(
                    'Premium Member',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: AppTheme.accent,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: AppTheme.surface,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppTheme.primary.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                )
              ],
            ),
            child: IconButton(
              icon: const Icon(Icons.edit_rounded, color: AppTheme.textDark, size: 20),
              onPressed: () {},
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 32, bottom: 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w800,
          color: AppTheme.textLight,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildSettingsGroup(List<Widget> children) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primary.withValues(alpha: 0.04),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: children.asMap().entries.map((entry) {
          final index = entry.key;
          final widget = entry.value;
          final isLast = index == children.length - 1;
          
          return Column(
            children: [
              widget,
              if (!isLast)
                Divider(
                  height: 1,
                  thickness: 1,
                  color: AppTheme.divider,
                  indent: 64,
                  endIndent: 24,
                ),
            ],
          );
        }).toList(),
      ),
    );
  }

  Widget _buildSettingsTile(IconData icon, Color iconBgColor, String title, {Widget? trailing}) {
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(24),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: iconBgColor.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: iconBgColor, size: 22),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.textDark,
                ),
              ),
            ),
            if (trailing != null) 
              trailing 
            else 
              const Icon(Icons.chevron_right_rounded, color: AppTheme.textLight, size: 22),
          ],
        ),
      ),
    );
  }

  Widget _buildSwitch(bool value) {
    return SizedBox(
      height: 24,
      width: 44,
      child: Switch(
        value: value,
        onChanged: (v) {},
        activeThumbColor: AppTheme.surface,
        activeTrackColor: AppTheme.accent,
        inactiveThumbColor: AppTheme.surface,
        inactiveTrackColor: AppTheme.divider,
      ),
    );
  }

  Widget _buildLogoutButton(BuildContext context) {
    return Center(
      child: TextButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text('คุณต้องการออกจากระบบหรือไม่?'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('ยกเลิก'),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('ออกจากระบบ'),
                ),
              ],
            ),
          );
        },
        style: TextButton.styleFrom(
          foregroundColor: AppTheme.warning,
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
        ),
        child: const Text(
          'ออกจากระบบ',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.5,
          ),
        ),
      ),
    );
  }
}
