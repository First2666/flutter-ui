import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'dart:ui';
import '../theme/app_theme.dart';
import '../controllers/movie_controller.dart';
import 'video_player_screen.dart';

class MovieDetailScreen extends StatefulWidget {
  const MovieDetailScreen({super.key});

  @override
  State<MovieDetailScreen> createState() => _MovieDetailScreenState();
}

class _MovieDetailScreenState extends State<MovieDetailScreen> {
  String title = '';
  String imageUrl = '';

  @override
  void initState() {
    super.initState();
    // Use initState to setup things that don't depend on Context.
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is Map<String, String>) {
      title = args['title'] ?? '';
      imageUrl = args['imageUrl'] ?? '';
    }
  }

  static const List<Map<String, String>> _cast = [
    {
      'name': 'ณิชาภัทร',
      'role': 'นำ',
      'image':
          'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=150&q=80',
    },
    {
      'name': 'จรินทร์พร',
      'role': 'สมทบ',
      'image':
          'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150&q=80',
    },
    {
      'name': 'สุวนันท์',
      'role': 'กำกับ',
      'image':
          'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?w=150&q=80',
    },
    {
      'name': 'กันตถาวร',
      'role': 'สมทบ',
      'image':
          'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=150&q=80',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MovieController());

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: Stack(
            children: [
              CustomScrollView(
                slivers: [
                  // ─── HERO ───
                  SliverAppBar(
                    expandedHeight: 420,
                    pinned: true,
                    stretch: true,
                    backgroundColor: AppTheme.background,
                    leading: _glassButton(
                      Icons.arrow_back_ios_new_rounded,
                      () => Navigator.pop(context),
                    ),
                    actions: [
                      _glassButton(Icons.share_rounded, () {}),
                      const SizedBox(width: 4),
                    ],
                    flexibleSpace: FlexibleSpaceBar(
                      stretchModes: const [StretchMode.zoomBackground],
                      background: Stack(
                        fit: StackFit.expand,
                        children: [
                          Image.network(imageUrl, fit: BoxFit.cover),
                          Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                stops: const [0.0, 0.5, 0.85, 1.0],
                                colors: [
                                  Colors.black.withOpacity(0.25),
                                  Colors.transparent,
                                  AppTheme.background.withOpacity(0.6),
                                  AppTheme.background,
                                ],
                              ),
                            ),
                          ),
                          Center(
                            child: GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => VideoPlayerScreen(
                                      videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4',
                                      title: title,
                                    ),
                                  ),
                                );
                              },
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(50),
                                child: BackdropFilter(
                                  filter: ImageFilter.blur(
                                    sigmaX: 20,
                                    sigmaY: 20,
                                  ),
                                  child: Container(
                                    width: 70,
                                    height: 70,
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.25),
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: Colors.white.withOpacity(0.6),
                                        width: 2,
                                      ),
                                    ),
                                    child: const Icon(
                                      Icons.play_arrow_rounded,
                                      color: Colors.white,
                                      size: 36,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // ─── BODY ───
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(24, 0, 24, 0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Title + Fav
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Text(
                                  title,
                                  style: const TextStyle(
                                    fontSize: 30,
                                    fontWeight: FontWeight.w900,
                                    color: AppTheme.textDark,
                                    letterSpacing: -1,
                                    height: 1.15,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Obx(() {
                                final isFav = controller.isFavorite(title);
                                return GestureDetector(
                                  onTap: () {
                                    HapticFeedback.lightImpact();
                                    controller.toggleFavorite(title);
                                  },
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 200),
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color: isFav
                                          ? AppTheme.accentLight
                                          : AppTheme.surface,
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: isFav
                                            ? AppTheme.accent.withOpacity(0.3)
                                            : AppTheme.divider,
                                      ),
                                    ),
                                    child: Icon(
                                      isFav
                                          ? Icons.favorite_rounded
                                          : Icons.favorite_border_rounded,
                                      color: isFav
                                          ? AppTheme.accent
                                          : AppTheme.textLight,
                                      size: 22,
                                    ),
                                  ),
                                );
                              }),
                            ],
                          ),

                          const SizedBox(height: 14),

                          // Badges
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              _badge('ปี 2026', AppTheme.textMedium),
                              _badge('2 ชม. 15 นาที', AppTheme.textMedium),
                              _badge('Sci-Fi', AppTheme.accent, filled: true),
                              _badge('18+', Colors.red.shade400),
                            ],
                          ),

                          const SizedBox(height: 22),

                          // Progress
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: AppTheme.surface,
                              borderRadius: BorderRadius.circular(50),
                              border: Border.all(color: AppTheme.divider),
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.play_circle_outline_rounded,
                                  color: AppTheme.accent,
                                  size: 20,
                                ),
                                const SizedBox(width: 10),
                                const Expanded(
                                  child: Text(
                                    'ดูไปแล้ว 45 นาที',
                                    style: TextStyle(
                                      color: AppTheme.textDark,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  width: 80,
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(10),
                                    child: LinearProgressIndicator(
                                      value: 0.32,
                                      minHeight: 6,
                                      backgroundColor: AppTheme.divider,
                                      valueColor:
                                          const AlwaysStoppedAnimation<Color>(
                                            AppTheme.accent,
                                          ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Text(
                                  '32%',
                                  style: TextStyle(
                                    color: AppTheme.textLight,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 22),

                          // Stats
                          Row(
                            children: [
                              _statCard(
                                Icons.star_rounded,
                                Colors.amber,
                                'คะแนน',
                                '4.8',
                              ),
                              const SizedBox(width: 10),
                              _statCard(
                                Icons.people_rounded,
                                AppTheme.accent,
                                'ผู้ชม',
                                '12.5M',
                              ),
                              const SizedBox(width: 10),
                              _statCard(
                                Icons.emoji_events_rounded,
                                Colors.orange,
                                'รางวัล',
                                '8',
                              ),
                            ],
                          ),

                          const SizedBox(height: 26),

                          _sectionLabel(Icons.description_rounded, 'เรื่องย่อ'),
                          const SizedBox(height: 12),
                          const _ExpandableText(
                            'ระหว่างภารกิจเสี่ยงตาย 24 ชั่วโมงบนดวงจันทร์ นักบินอวกาศต้องพยายามเก็บตัวอย่างจากศูนย์วิจัยร้างที่เต็มไปด้วยความลับขั้นสุดยอด การเดินทางครั้งนี้จะทดสอบขีดจำกัดและเปิดเผยความจริงอันมืดมิดที่ถูกซ่อนไว้มานาน หากล้มเหลวนั่นหมายถึงจุดจบของมวลมนุษยชาติ แต่สิ่งแรกที่พวกเขาต้องเอาชนะคือความกลัวในจิตใจของตัวเอง',
                          ),

                          const SizedBox(height: 26),

                          _sectionLabel(
                            Icons.group_rounded,
                            'นักแสดงและทีมงาน',
                          ),
                          const SizedBox(height: 14),
                          SizedBox(
                            height: 110,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: _cast.length,
                              itemBuilder: (context, i) {
                                final a = _cast[i];
                                return Container(
                                  width: 76,
                                  margin: const EdgeInsets.only(right: 14),
                                  child: Column(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(2.5),
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          gradient: LinearGradient(
                                            colors: [
                                              AppTheme.accent,
                                              AppTheme.accent.withOpacity(0.2),
                                            ],
                                          ),
                                        ),
                                        child: CircleAvatar(
                                          radius: 28,
                                          backgroundImage: NetworkImage(
                                            a['image']!,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        a['name']!,
                                        textAlign: TextAlign.center,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          color: AppTheme.textDark,
                                          fontSize: 11,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      Text(
                                        a['role']!,
                                        style: const TextStyle(
                                          color: AppTheme.textLight,
                                          fontSize: 10,
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),

                          const SizedBox(height: 130),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              // ─── BOTTOM ───
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.fromLTRB(24, 20, 24, 36),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        AppTheme.background.withOpacity(0),
                        AppTheme.background,
                        AppTheme.background,
                      ],
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => VideoPlayerScreen(
                                  videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4',
                                  title: title,
                                ),
                              ),
                            );
                          },
                          icon: const Icon(Icons.play_arrow_rounded, size: 24),
                          label: const Text(
                            'ดูเลย',
                            style: TextStyle(
                              fontWeight: FontWeight.w900,
                              fontSize: 16,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppTheme.accent,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 18),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(50),
                            ),
                            elevation: 0,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppTheme.surface,
                          shape: BoxShape.circle,
                          border: Border.all(color: AppTheme.divider),
                        ),
                        child: const Icon(
                          Icons.download_rounded,
                          color: AppTheme.textDark,
                          size: 22,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ─── HELPERS ───
  Widget _glassButton(IconData icon, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: GestureDetector(
        onTap: onTap,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(50),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.25),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white.withOpacity(0.5)),
              ),
              child: Icon(icon, color: Colors.white, size: 18),
            ),
          ),
        ),
      ),
    );
  }

  Widget _badge(String text, Color color, {bool filled = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: filled ? color.withOpacity(0.1) : AppTheme.cardAlt,
        borderRadius: BorderRadius.circular(50),
        border: Border.all(
          color: filled ? color.withOpacity(0.3) : AppTheme.divider,
        ),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: filled ? color : AppTheme.textMedium,
          fontWeight: FontWeight.w700,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _statCard(IconData icon, Color iconColor, String label, String value) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: AppTheme.divider),
        ),
        child: Column(
          children: [
            Icon(icon, color: iconColor, size: 20),
            const SizedBox(height: 4),
            Text(
              value,
              style: const TextStyle(
                color: AppTheme.textDark,
                fontWeight: FontWeight.w900,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: const TextStyle(color: AppTheme.textLight, fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionLabel(IconData icon, String text) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: AppTheme.accentLight,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: AppTheme.accent, size: 14),
        ),
        const SizedBox(width: 10),
        Text(
          text,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w900,
            color: AppTheme.textDark,
            letterSpacing: -0.3,
          ),
        ),
      ],
    );
  }
}

class _ExpandableText extends StatefulWidget {
  final String text;
  const _ExpandableText(this.text);

  @override
  State<_ExpandableText> createState() => _ExpandableTextState();
}

class _ExpandableTextState extends State<_ExpandableText> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        setState(() {
          _isExpanded = !_isExpanded;
        });
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AnimatedSize(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            alignment: Alignment.topCenter,
            child: Text(
              widget.text,
              maxLines: _isExpanded ? null : 2,
              overflow: _isExpanded
                  ? TextOverflow.visible
                  : TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 15,
                height: 1.7,
                color: AppTheme.textMedium,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            _isExpanded ? 'ย่อลง' : 'ดูเพิ่มเติม',
            style: const TextStyle(
              color: AppTheme.accent,
              fontSize: 13,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}
