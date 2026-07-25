import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'dart:ui';
import '../theme/app_theme.dart';
import '../controllers/watchlist_controller.dart';
import 'video_player_screen.dart';

class MovieDetailScreen extends StatefulWidget {
  const MovieDetailScreen({super.key});

  @override
  State<MovieDetailScreen> createState() => _MovieDetailScreenState();
}

class _MovieDetailScreenState extends State<MovieDetailScreen> {
  String title = '';
  String imageUrl = '';
  String genre = 'Sci-Fi';
  String rating = '4.8';
  double? progress;
  String? remaining;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is Map<String, dynamic>) {
      title = args['title'] as String? ?? '';
      imageUrl = args['imageUrl'] as String? ?? '';
      genre = args['genre'] as String? ?? 'Sci-Fi';
      rating = args['rating'] as String? ?? '4.8';
      progress = args['progress'] as double?;
      remaining = args['remaining'] as String?;
    }
  }

  static const List<Map<String, String>> _cast = [
    {
      'name': 'Leonardo DiCaprio',
      'role': 'นักแสดงนำ',
      'image': 'https://upload.wikimedia.org/wikipedia/commons/thumb/2/2d/LeoPTABFI191125-28_%28cropped%29.jpg/500px-LeoPTABFI191125-28_%28cropped%29.jpg',
    },
    {
      'name': 'Scarlett Johansson',
      'role': 'นักแสดงสมทบ',
      'image': 'https://upload.wikimedia.org/wikipedia/commons/thumb/a/ad/Scarlett_Johansson-8588.jpg/500px-Scarlett_Johansson-8588.jpg',
    },
    {
      'name': 'Tom Hardy',
      'role': 'นักแสดงสมทบ',
      'image': 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Tom_Hardy_%2841869508740%29.jpg/500px-Tom_Hardy_%2841869508740%29.jpg',
    },
    {
      'name': 'Margot Robbie',
      'role': 'นักแสดงสมทบ',
      'image': 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/70/Margot_Robbie_at_the_Paris_premiere_of_%22Wuthering_Heights%22.jpg/500px-Margot_Robbie_at_the_Paris_premiere_of_%22Wuthering_Heights%22.jpg',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final watchlistController = Get.find<WatchlistController>();

    // White-Blue premium theme
    const bgColor = AppTheme.background;
    const surfaceColor = AppTheme.surface;
    const accentColor = AppTheme.accent;
    const textColor = AppTheme.textDark;
    final textMuted = AppTheme.textMedium;
    final textLight = AppTheme.textLight;

    return Scaffold(
      backgroundColor: bgColor,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // ─── HERO SECTION ───
          SliverAppBar(
            expandedHeight: MediaQuery.of(context).size.height * 0.70,
            pinned: true,
            stretch: true,
            backgroundColor: surfaceColor,
            elevation: 0,
            automaticallyImplyLeading: false,
            leading: _glassButton(Icons.arrow_back_ios_new_rounded, () => Navigator.pop(context)),
            actions: const [],
            flexibleSpace: FlexibleSpaceBar(
              stretchModes: const [StretchMode.zoomBackground],
              background: Stack(
                fit: StackFit.expand,
                children: [
                  // Full clear image – no top fade
                  Hero(
                    tag: title,
                    child: Image.network(imageUrl, fit: BoxFit.cover, alignment: Alignment.topCenter),
                  ),
                  // Only a thin dark-to-white gradient at the very bottom
                  Positioned(
                    left: 0, right: 0, bottom: 0,
                    height: 200,
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            bgColor.withValues(alpha: 0.85),
                            bgColor,
                          ],
                          stops: const [0.0, 0.75, 1.0],
                        ),
                      ),
                    ),
                  ),
                  // Title block overlaid at bottom
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.fromLTRB(24, 24, 24, 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Genre badge
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: accentColor,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(genre, style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w800)),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            title,
                            style: const TextStyle(
                              color: textColor,
                              fontSize: 40,
                              fontWeight: FontWeight.w900,
                              letterSpacing: -1.5,
                              height: 1.05,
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

          // ─── BODY ───
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),

                  // ─── META BADGES ───
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _metaBadge('2026', Icons.calendar_today_rounded),
                      _metaBadge('2ชม. 15นาที', Icons.schedule_rounded),
                      _metaBadge('18+', Icons.shield_rounded, color: Colors.redAccent),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // ─── PROGRESS (if continuing watch) ───
                  if (progress != null) ...[
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: accentColor.withValues(alpha: 0.06),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: accentColor.withValues(alpha: 0.15)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(children: [
                                Icon(Icons.play_circle_outline_rounded, color: accentColor, size: 18),
                                const SizedBox(width: 8),
                                Text(remaining ?? 'ดูค้างไว้', style: TextStyle(color: textColor, fontSize: 14, fontWeight: FontWeight.w700)),
                              ]),
                              Text('${(progress! * 100).toInt()}%', style: TextStyle(color: accentColor, fontSize: 14, fontWeight: FontWeight.w800)),
                            ],
                          ),
                          const SizedBox(height: 12),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: LinearProgressIndicator(
                              value: progress,
                              minHeight: 6,
                              backgroundColor: AppTheme.divider,
                              valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.accent),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],

                  // ─── ACTION BUTTONS ───
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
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
                          child: Container(
                            height: 56,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFF2563EB), Color(0xFF1D4ED8)],
                              ),
                              borderRadius: BorderRadius.circular(28),
                              boxShadow: [
                                BoxShadow(color: accentColor.withValues(alpha: 0.35), blurRadius: 18, offset: const Offset(0, 8)),
                              ],
                            ),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.play_arrow_rounded, color: Colors.white, size: 28),
                                SizedBox(width: 8),
                                Text('เล่น', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w900)),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        flex: 1,
                        child: GestureDetector(
                          onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('กำลังดาวน์โหลด...'), behavior: SnackBarBehavior.floating),
                          ),
                          child: Container(
                            height: 56,
                            decoration: BoxDecoration(
                              color: surfaceColor,
                              borderRadius: BorderRadius.circular(28),
                              border: Border.all(color: AppTheme.divider, width: 1.5),
                              boxShadow: [
                                BoxShadow(color: AppTheme.textDark.withValues(alpha: 0.05), blurRadius: 12, offset: const Offset(0, 4)),
                              ],
                            ),
                            child: Icon(Icons.file_download_outlined, color: textColor, size: 24),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Obx(() {
                        final isSaved = watchlistController.isFavorite(title);
                        return GestureDetector(
                          onTap: () {
                            HapticFeedback.mediumImpact();
                            watchlistController.toggleFavorite({
                              'title': title,
                              'imageUrl': imageUrl,
                              'genre': genre,
                              'rating': rating,
                            });
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Row(
                                  children: [
                                    Icon(
                                      isSaved ? Icons.bookmark_remove_rounded : Icons.bookmark_added_rounded,
                                      color: Colors.white,
                                      size: 20,
                                    ),
                                    const SizedBox(width: 10),
                                    Text(
                                      isSaved ? 'นำออกจากรายการแล้ว' : 'เพิ่มในรายการของคุณแล้ว!',
                                      style: const TextStyle(fontWeight: FontWeight.w700),
                                    ),
                                  ],
                                ),
                                behavior: SnackBarBehavior.floating,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                                backgroundColor: isSaved ? Colors.grey.shade700 : AppTheme.accent,
                                duration: const Duration(seconds: 2),
                              ),
                            );
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 250),
                            curve: Curves.easeInOut,
                            height: 56,
                            width: 56,
                            decoration: BoxDecoration(
                              color: isSaved ? AppTheme.accent : surfaceColor,
                              borderRadius: BorderRadius.circular(28),
                              border: Border.all(
                                color: isSaved ? AppTheme.accent : AppTheme.divider,
                                width: 1.5,
                              ),
                              boxShadow: [
                                if (isSaved)
                                  BoxShadow(color: AppTheme.accent.withValues(alpha: 0.3), blurRadius: 12, offset: const Offset(0, 4)),
                                if (!isSaved)
                                  BoxShadow(color: AppTheme.textDark.withValues(alpha: 0.05), blurRadius: 12, offset: const Offset(0, 4)),
                              ],
                            ),
                            child: Icon(
                              isSaved ? Icons.bookmark_rounded : Icons.bookmark_outline_rounded,
                              color: isSaved ? Colors.white : textColor,
                              size: 24,
                            ),
                          ),
                        );
                      }),
                    ],
                  ),
                  const SizedBox(height: 36),

                  // ─── STATS ───
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    decoration: BoxDecoration(
                      color: surfaceColor,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppTheme.divider),
                      boxShadow: [
                        BoxShadow(color: AppTheme.textDark.withValues(alpha: 0.04), blurRadius: 20, offset: const Offset(0, 6)),
                      ],
                    ),
                    child: Row(
                      children: [
                        _statTile(Icons.star_rounded, Colors.amber, rating, 'คะแนน'),
                        _verticalDivider(),
                        _statTile(Icons.people_rounded, accentColor, '12.5M', 'ผู้ชม'),
                        _verticalDivider(),
                        _statTile(Icons.emoji_events_rounded, Colors.orange, '8', 'รางวัล'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),

                  // ─── SYNOPSIS ───
                  _sectionTitle('เรื่องย่อ', Icons.article_outlined),
                  const SizedBox(height: 12),
                  _ExpandableText(
                    'ระหว่างภารกิจเสี่ยงตาย 24 ชั่วโมงบนดวงจันทร์ นักบินอวกาศต้องพยายามเก็บตัวอย่างจากศูนย์วิจัยร้างที่เต็มไปด้วยความลับขั้นสุดยอด การเดินทางครั้งนี้จะทดสอบขีดจำกัดและเปิดเผยความจริงอันมืดมิดที่ถูกซ่อนไว้มานาน หากล้มเหลวนั่นหมายถึงจุดจบของมวลมนุษยชาติ แต่สิ่งแรกที่พวกเขาต้องเอาชนะคือความกลัวในจิตใจของตัวเอง',
                    muted: textLight,
                    accent: accentColor,
                  ),

                  const SizedBox(height: 36),

                  // ─── CAST ───
                  _sectionTitle('นักแสดงนำ', Icons.groups_rounded),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 210,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      physics: const BouncingScrollPhysics(),
                      clipBehavior: Clip.none,
                      itemCount: _cast.length,
                      itemBuilder: (context, i) {
                        final a = _cast[i];
                        return Container(
                          width: 115,
                          margin: const EdgeInsets.only(right: 14),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(color: AppTheme.textDark.withValues(alpha: 0.12), blurRadius: 16, offset: const Offset(0, 6)),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                Image.network(a['image']!, fit: BoxFit.cover),
                                Positioned(
                                  bottom: 0,
                                  left: 0,
                                  right: 0,
                                  child: Container(
                                    padding: const EdgeInsets.fromLTRB(10, 24, 10, 12),
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        begin: Alignment.topCenter,
                                        end: Alignment.bottomCenter,
                                        colors: [Colors.transparent, Colors.black.withValues(alpha: 0.85)],
                                      ),
                                    ),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(a['name']!, maxLines: 2, style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w800, height: 1.2)),
                                        const SizedBox(height: 3),
                                        Text(a['role']!, style: TextStyle(color: Colors.white.withValues(alpha: 0.65), fontSize: 11, fontWeight: FontWeight.w600)),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 80),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _glassButton(IconData icon, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GestureDetector(
        onTap: () {
          HapticFeedback.lightImpact();
          onTap();
        },
        child: ClipRRect(
          borderRadius: BorderRadius.circular(50),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.3),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white.withValues(alpha: 0.25)),
              ),
              child: Icon(icon, color: Colors.white, size: 20),
            ),
          ),
        ),
      ),
    );
  }

  Widget _glassButtonIcon(IconData icon, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GestureDetector(
        onTap: () {
          HapticFeedback.lightImpact();
          onTap();
        },
        child: ClipRRect(
          borderRadius: BorderRadius.circular(50),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.3),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white.withValues(alpha: 0.25)),
              ),
              child: Icon(icon, color: Colors.white, size: 20),
            ),
          ),
        ),
      ),
    );
  }

  Widget _metaBadge(String text, IconData icon, {Color? color}) {
    final badgeColor = color ?? AppTheme.textMedium;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: badgeColor.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: badgeColor.withValues(alpha: 0.2)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: badgeColor, size: 14),
          const SizedBox(width: 6),
          Text(text, style: TextStyle(color: badgeColor, fontSize: 13, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }

  Widget _statTile(IconData icon, Color iconColor, String value, String label) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, color: iconColor, size: 24),
          const SizedBox(height: 8),
          Text(value, style: const TextStyle(color: AppTheme.textDark, fontSize: 20, fontWeight: FontWeight.w900)),
          const SizedBox(height: 3),
          Text(label, style: const TextStyle(color: AppTheme.textLight, fontSize: 13, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _verticalDivider() {
    return Container(height: 48, width: 1, color: AppTheme.divider);
  }

  Widget _sectionTitle(String text, IconData icon) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 22,
          decoration: BoxDecoration(color: AppTheme.accent, borderRadius: BorderRadius.circular(4)),
        ),
        const SizedBox(width: 10),
        Icon(icon, color: AppTheme.accent, size: 20),
        const SizedBox(width: 8),
        Text(text, style: const TextStyle(color: AppTheme.textDark, fontSize: 20, fontWeight: FontWeight.w800)),
      ],
    );
  }
}

class _ExpandableText extends StatefulWidget {
  final String text;
  final Color muted;
  final Color accent;

  const _ExpandableText(this.text, {required this.muted, required this.accent});

  @override
  State<_ExpandableText> createState() => _ExpandableTextState();
}

class _ExpandableTextState extends State<_ExpandableText> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => setState(() => isExpanded = !isExpanded),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AnimatedSize(
            duration: const Duration(milliseconds: 200),
            alignment: Alignment.topCenter,
            child: Text(
              widget.text,
              maxLines: isExpanded ? null : 4,
              overflow: isExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
              style: TextStyle(color: widget.muted, fontSize: 15, height: 1.65, fontWeight: FontWeight.w500),
            ),
          ),
          if (!isExpanded)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(
                'อ่านเพิ่มเติม',
                style: TextStyle(color: widget.accent, fontSize: 14, fontWeight: FontWeight.w800),
              ),
            ),
        ],
      ),
    );
  }
}
