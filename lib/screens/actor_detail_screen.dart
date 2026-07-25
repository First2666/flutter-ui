import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:ui';
import '../theme/app_theme.dart';
import '../widgets/movie_card.dart';

class ActorDetailScreen extends StatefulWidget {
  const ActorDetailScreen({super.key});

  @override
  State<ActorDetailScreen> createState() => _ActorDetailScreenState();
}

class _ActorDetailScreenState extends State<ActorDetailScreen> with SingleTickerProviderStateMixin {
  String name = '';
  String imageUrl = '';
  late AnimationController _fadeCtrl;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _fadeCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 500));
    _fadeAnim = CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeOut);
    _fadeCtrl.forward();
  }

  @override
  void dispose() {
    _fadeCtrl.dispose();
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is Map<String, dynamic>) {
      name = args['name'] as String? ?? '';
      imageUrl = args['imageUrl'] as String? ?? '';
    }
  }

  final List<Map<String, String>> _filmography = [
    {'title': 'Forrest Gump', 'image': 'https://i.pinimg.com/736x/1d/0d/27/1d0d273a5c19f53fc4129fa33d1a922b.jpg', 'genre': 'ดราม่า', 'rating': '8.8'},
    {'title': 'Inception', 'image': 'https://images.unsplash.com/photo-1440404653325-ab127d49abc1?w=400&q=80', 'genre': 'ไซไฟ', 'rating': '8.8'},
    {'title': 'The Terminal', 'image': 'https://i.pinimg.com/736x/24/67/8d/24678d5ed177aaf523dc290b48574642.jpg', 'genre': 'คอมเมดี้', 'rating': '7.4'},
    {'title': 'Stranger Things', 'image': 'https://i.pinimg.com/1200x/9c/18/ec/9c18ecb01e468fe9265a2327103b846a.jpg', 'genre': 'ไซไฟ', 'rating': '8.7'},
    {'title': 'วิมานหนาม', 'image': 'https://i.pinimg.com/1200x/4d/29/6a/4d296a77c4a19826e72923b5d5909714.jpg', 'genre': 'ดราม่า', 'rating': '8.0'},
  ];

  @override
  Widget build(BuildContext context) {
    const bgColor = AppTheme.background;
    const surfaceColor = AppTheme.surface;
    const accentColor = AppTheme.accent;
    const textColor = AppTheme.textDark;

    return Scaffold(
      backgroundColor: bgColor,
      body: FadeTransition(
        opacity: _fadeAnim,
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            // ─── HERO ───
            SliverAppBar(
              expandedHeight: MediaQuery.of(context).size.height * 0.58,
              pinned: true,
              stretch: true,
              backgroundColor: surfaceColor,
              elevation: 0,
              leading: Padding(
                padding: const EdgeInsets.all(8.0),
                child: GestureDetector(
                  onTap: () {
                    HapticFeedback.lightImpact();
                    Navigator.pop(context);
                  },
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(50),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                      child: Container(
                        width: 44, height: 44,
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.3),
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white.withValues(alpha: 0.25)),
                        ),
                        child: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 20),
                      ),
                    ),
                  ),
                ),
              ),
              actions: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: GestureDetector(
                    onTap: () => HapticFeedback.lightImpact(),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(50),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                        child: Container(
                          width: 44, height: 44,
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.3),
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white.withValues(alpha: 0.25)),
                          ),
                          child: const Icon(Icons.share_rounded, color: Colors.white, size: 20),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 4),
              ],
              flexibleSpace: FlexibleSpaceBar(
                stretchModes: const [StretchMode.zoomBackground],
                background: Stack(
                  fit: StackFit.expand,
                  children: [
                    Hero(
                      tag: name,
                      child: imageUrl.isNotEmpty
                          ? Image.network(imageUrl, fit: BoxFit.cover, alignment: Alignment.topCenter)
                          : Container(color: Colors.grey.shade200),
                    ),
                    // Gradient: dark top for buttons, transparent middle, white bottom for info
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black.withValues(alpha: 0.5),
                            Colors.transparent,
                            bgColor.withValues(alpha: 0.7),
                            bgColor,
                          ],
                          stops: const [0.0, 0.3, 0.75, 1.0],
                        ),
                      ),
                    ),
                    // Actor name overlay at bottom
                    Positioned(
                      left: 24,
                      right: 24,
                      bottom: 24,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: accentColor,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Text('นักแสดง', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w800, letterSpacing: 1.2)),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            name,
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
                    const SizedBox(height: 28),

                    // ─── STATS CARD ───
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
                          _statTile(Icons.movie_outlined, accentColor, '64', 'ผลงาน'),
                          Container(height: 48, width: 1, color: AppTheme.divider),
                          _statTile(Icons.star_rounded, Colors.amber, '9.9', 'คะแนน'),
                          Container(height: 48, width: 1, color: AppTheme.divider),
                          _statTile(Icons.emoji_events_rounded, Colors.orange, '23', 'รางวัล'),
                        ],
                      ),
                    ),

                    const SizedBox(height: 32),

                    // ─── BIO ───
                    Row(
                      children: [
                        Container(width: 4, height: 22, decoration: BoxDecoration(color: accentColor, borderRadius: BorderRadius.circular(4))),
                        const SizedBox(width: 10),
                        const Icon(Icons.person_outline_rounded, color: AppTheme.accent, size: 20),
                        const SizedBox(width: 8),
                        const Text('ประวัติ', style: TextStyle(color: textColor, fontSize: 20, fontWeight: FontWeight.w800)),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Text(
                      'นักแสดงมากความสามารถที่มีผลงานโดดเด่นหลากหลายแนว ทั้งในภาพยนตร์บล็อกบัสเตอร์ และภาพยนตร์อินดี้ที่ได้รับรางวัลมากมายระดับโลก เป็นหนึ่งในนักแสดงที่ได้รับการยอมรับสูงสุดในวงการฮอลลีวูด ด้วยความสามารถในการแสดงออกที่เป็นธรรมชาติและลุ่มลึก',
                      style: TextStyle(
                        color: AppTheme.textMedium,
                        fontSize: 15,
                        height: 1.7,
                        fontWeight: FontWeight.w400,
                      ),
                    ),

                    const SizedBox(height: 36),

                    // ─── FILMOGRAPHY ───
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            Container(width: 4, height: 22, decoration: BoxDecoration(color: accentColor, borderRadius: BorderRadius.circular(4))),
                            const SizedBox(width: 10),
                            const Icon(Icons.movie_filter_outlined, color: AppTheme.accent, size: 20),
                            const SizedBox(width: 8),
                            const Text('ผลงานในแอป', style: TextStyle(color: textColor, fontSize: 20, fontWeight: FontWeight.w800)),
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: accentColor.withValues(alpha: 0.08),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: accentColor.withValues(alpha: 0.2)),
                          ),
                          child: Text('ดูทั้งหมด', style: TextStyle(color: accentColor, fontSize: 13, fontWeight: FontWeight.w700)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 235,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        physics: const BouncingScrollPhysics(),
                        clipBehavior: Clip.none,
                        itemCount: _filmography.length,
                        itemBuilder: (context, index) {
                          final movie = _filmography[index];
                          return SizedBox(
                            width: 145,
                            child: MovieCard(
                              title: movie['title']!,
                              imageUrl: movie['image']!,
                              genre: movie['genre']!,
                              rating: movie['rating']!,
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
}
