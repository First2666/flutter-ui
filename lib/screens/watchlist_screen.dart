import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';
import '../controllers/watchlist_controller.dart';
import '../widgets/netflix_movie_card.dart';
import '../widgets/continue_watching_card.dart';
import '../widgets/top_ten_card.dart';
import '../theme/app_theme.dart';
import 'video_player_screen.dart';
import 'movie_detail_screen.dart';

class WatchlistScreen extends StatefulWidget {
  const WatchlistScreen({super.key});

  @override
  State<WatchlistScreen> createState() => _WatchlistScreenState();
}

class _WatchlistScreenState extends State<WatchlistScreen> {


  late PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.88);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(
            bottom: 100,
          ), // Leave space for bottom nav
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              // ─── CUSTOM HEADER ───
              _buildCustomHeader(),

              const SizedBox(height: 24),

              // --- HERO SECTION (Continue Watching with Video) ---
              _buildSectionTitle('รับชมต่อ'),
              const SizedBox(height: 16),
              _buildHeroSection(),

              const SizedBox(height: 40),

              // --- SECTION 1: Liked Movies ---
              _buildSectionTitle('รายกาของคุณ'),
              const SizedBox(height: 16),
              _buildLikedMoviesRow(),

              const SizedBox(height: 40),

              // --- SECTION 2: Recommended ---
              _buildSectionTitle('แนะนำสำหรับคุณ'),
              const SizedBox(height: 16),
              _buildRecommendedSection(),
            ],
          ),
        ),
      ),
    );
  }

  // --- HEADER ---
  Widget _buildCustomHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          // Profile Pic
          GestureDetector(
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('โปรไฟล์ผู้ใช้'),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            child: Row(
              children: [
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppTheme.divider, width: 2),
                  ),
                  child: const CircleAvatar(
                    radius: 18,
                    backgroundImage: AssetImage('assets/images/profile.png'),
                  ),
                ),
                const SizedBox(width: 12),

                // Name and Dropdown
                const Text(
                  'Ex',
                  style: TextStyle(
                    color: AppTheme.textDark,
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -1.0,
                  ),
                ),
                const Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: AppTheme.textDark,
                  size: 28,
                ),
              ],
            ),
          ),

          const Spacer(),

          // Action Icons

          _buildWhiteCircleIcon(
            Icons.notifications_outlined,
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('ไม่มีการแจ้งเตือนใหม่'),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildWhiteCircleIcon(IconData icon, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: AppTheme.surface,
          shape: BoxShape.circle,
          border: Border.all(color: AppTheme.divider),
        ),
        child: Icon(icon, color: AppTheme.textDark, size: 20),
      ),
    );
  }

  // --- HERO SECTION ---
  Widget _buildHeroSection() {
    final heroMovies = [
      {
        'title': 'วิมานหนาม',
        'image': 'https://i.pinimg.com/1200x/4d/29/6a/4d296a77c4a19826e72923b5d5909714.jpg',
        'progress': 0.65,
        'remaining': 'เหลือ 2 ชม 25 นาที',
      },
      {
        'title': 'Call Me by Your Name',
        'image': 'https://i.pinimg.com/736x/01/8e/89/018e891731ea39faba28030f84847851.jpg',
        'progress': 0.30,
        'remaining': 'เหลือ 45 นาที',
      },
      {
        'title': 'The Garden of Words',
        'image': 'https://i.pinimg.com/1200x/6c/4d/65/6c4d655efa6d2b2535b416c3fc47e62a.jpg',
        'progress': 0.90,
        'remaining': 'เหลือ 5 นาที',
      },
    ];

    return Column(
      children: [
        SizedBox(
          height: 240,
          child: PageView.builder(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                _currentPage = index;
              });
            },
            physics: const BouncingScrollPhysics(),
            itemCount: heroMovies.length,
            itemBuilder: (context, index) {
              final movie = heroMovies[index];
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(32), // Modern rounded corners
                color: AppTheme.textDark,
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.textDark.withValues(alpha: 0.2),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(32),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    // 1. Image Background
                    Image.network(movie['image'] as String, fit: BoxFit.cover, alignment: Alignment.topCenter),
                    
                    // Progress Bar at the bottom
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: Container(
                        height: 4,
                        color: AppTheme.divider,
                        alignment: Alignment.centerLeft,
                        child: FractionallySizedBox(
                          widthFactor: movie['progress'] as double,
                          child: Container(color: AppTheme.accent),
                        ),
                      ),
                    ),

                    // 2. Gradient Overlay for text readability
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            AppTheme.textDark.withValues(alpha: 0.6),
                            AppTheme.textDark.withValues(alpha: 0.9),
                          ],
                          stops: const [0.4, 0.7, 1.0],
                        ),
                      ),
                    ),

                    // 3. UI Controls
                    Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: AppTheme.accent, // Blue badge
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Text(
                                  'รับชมต่อ',
                                  style: TextStyle(
                                    color: AppTheme.surface,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      movie['title'] as String,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        color: AppTheme.surface,
                                        fontSize: 22,
                                        fontWeight: FontWeight.w900,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      movie['remaining'] as String,
                                      style: const TextStyle(
                                        color: AppTheme.surface,
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => const MovieDetailScreen(),
                                        settings: RouteSettings(
                                          arguments: {
                                            'title': movie['title'],
                                            'imageUrl': movie['image'],
                                            'progress': movie['progress'],
                                            'remaining': movie['remaining'],
                                          },
                                        ),
                                      ),
                                    );
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(vertical: 12),
                                    decoration: BoxDecoration(
                                      color: AppTheme.surface,
                                      borderRadius: BorderRadius.circular(50), // Pill shape
                                    ),
                                    child: const Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.play_arrow_rounded,
                                          color: AppTheme.textDark,
                                          size: 20,
                                        ),
                                        SizedBox(width: 6),
                                        Text(
                                          'เล่นต่อ',
                                          style: TextStyle(
                                            color: AppTheme.textDark,
                                            fontWeight: FontWeight.w800,
                                            fontSize: 14,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Container(
                                width: 48,
                                height: 48,
                                decoration: BoxDecoration(
                                  color: AppTheme.surface.withValues(alpha: 0.2),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: IconButton(
                                  icon: const Icon(
                                    Icons.info_outline_rounded,
                                    color: AppTheme.surface,
                                  ),
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => const MovieDetailScreen(),
                                        settings: RouteSettings(
                                          arguments: {
                                            'title': movie['title'],
                                            'imageUrl': movie['image'],
                                            'progress': movie['progress'],
                                            'remaining': movie['remaining'],
                                          },
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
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
            },
          ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            heroMovies.length,
            (index) => AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              height: 8,
              width: _currentPage == index ? 24 : 8,
              decoration: BoxDecoration(
                color: _currentPage == index
                    ? AppTheme.accent
                    : AppTheme.textMedium.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // --- SECTION TITLES ---
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Text(
        title,
        style: const TextStyle(
          color: AppTheme.textDark,
          fontSize: 22,
          fontWeight: FontWeight.w900,
          letterSpacing: -0.5,
          height: 1.2,
        ),
      ),
    );
  }

  Widget _buildSectionTitleWithSeeAll(
    String title,
    VoidCallback onSeeAllPressed,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: AppTheme.textDark,
              fontSize: 22,
              fontWeight: FontWeight.w900,
              letterSpacing: -0.5,
            ),
          ),
          GestureDetector(
            onTap: onSeeAllPressed,
            child: const Row(
              children: [
                Text(
                  'ดูทั้งหมด',
                  style: TextStyle(
                    color: AppTheme.accent,
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Icon(
                  Icons.chevron_right_rounded,
                  color: AppTheme.accent,
                  size: 18,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // โ”€โ”€โ”€ HORIZONTAL ROWS โ”€โ”€โ”€
  Widget _buildLikedMoviesRow() {
    final watchlistController = Get.find<WatchlistController>();
    return Obx(() {
      final saved = watchlistController.watchlist;
      if (saved.isEmpty) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 24),
          padding: const EdgeInsets.symmetric(vertical: 36, horizontal: 24),
          decoration: BoxDecoration(
            color: AppTheme.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppTheme.divider),
            boxShadow: [
              BoxShadow(color: AppTheme.textDark.withValues(alpha: 0.04), blurRadius: 16, offset: const Offset(0, 4)),
            ],
          ),
          child: Column(
            children: [
              Icon(Icons.bookmark_outline_rounded, size: 48, color: AppTheme.textLight.withValues(alpha: 0.5)),
              const SizedBox(height: 12),
              const Text(
                'ยังไม่มีรายการ',
                style: TextStyle(color: AppTheme.textMedium, fontSize: 16, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 6),
              const Text(
                'กดปุ่ม bookmark ในหน้ารายละเอียดหนังเพื่อบันทึกไว้ที่นี่',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppTheme.textLight, fontSize: 13, height: 1.5),
              ),
            ],
          ),
        );
      }
      return SizedBox(
        height: 230,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.only(left: 24, right: 8),
          itemCount: saved.length,
          itemBuilder: (context, index) {
            final movie = saved[index];
            return GestureDetector(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const MovieDetailScreen(),
                  settings: RouteSettings(arguments: {
                    'title': movie['title'],
                    'imageUrl': movie['imageUrl'],
                    'genre': movie['genre'],
                    'rating': movie['rating'],
                  }),
                ),
              ),
              child: Container(
                width: 145,
                margin: const EdgeInsets.only(right: 14),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(color: AppTheme.textDark.withValues(alpha: 0.15), blurRadius: 12, offset: const Offset(0, 5)),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.network(movie['imageUrl'] as String? ?? '', fit: BoxFit.cover),
                      // Bottom gradient
                      Positioned(
                        left: 0, right: 0, bottom: 0,
                        height: 100,
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [Colors.transparent, Colors.black.withValues(alpha: 0.85)],
                            ),
                          ),
                        ),
                      ),
                      // Title + remove
                      Positioned(
                        left: 10, right: 10, bottom: 10,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Expanded(
                              child: Text(
                                movie['title'] as String? ?? '',
                                maxLines: 2,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w800,
                                  height: 1.2,
                                ),
                              ),
                            ),
                            const SizedBox(width: 6),
                            Theme(
                              // ✅ Checklist 36: Theme และ Responsive copyWith()
                              data: Theme.of(context).copyWith(
                                popupMenuTheme: PopupMenuThemeData(
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                                  color: Colors.white,
                                  elevation: 8,
                                ),
                              ),
                              child: PopupMenuButton<String>(
                                padding: EdgeInsets.zero,
                                icon: Container(
                                  padding: const EdgeInsets.all(5),
                                  decoration: BoxDecoration(
                                    color: Colors.black.withValues(alpha: 0.55),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(Icons.more_horiz_rounded, color: Colors.white, size: 16),
                                ),
                                offset: const Offset(0, 30),
                                onSelected: (value) {
                                  if (value == 'share') {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text('กำลังแชร์ ${movie['title']}...'),
                                        behavior: SnackBarBehavior.floating,
                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                                        backgroundColor: AppTheme.accent,
                                      ),
                                    );
                                  } else if (value == 'remove') {
                                    watchlistController.toggleFavorite(movie);
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text('นำ ${movie['title']} ออกจากรายการแล้ว'),
                                        behavior: SnackBarBehavior.floating,
                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                                        backgroundColor: Colors.grey.shade700,
                                      ),
                                    );
                                  }
                                },
                                itemBuilder: (BuildContext context) => [
                                  PopupMenuItem<String>(
                                    value: 'share',
                                    child: Row(
                                      children: [
                                        Icon(Icons.share_outlined, color: AppTheme.textMedium, size: 18),
                                        const SizedBox(width: 10),
                                        const Text('แชร์', style: TextStyle(color: AppTheme.textDark, fontSize: 14, fontWeight: FontWeight.w700)),
                                      ],
                                    ),
                                  ),
                                  const PopupMenuDivider(),
                                  const PopupMenuItem<String>(
                                    value: 'remove',
                                    child: Row(
                                      children: [
                                        Icon(Icons.delete_outline_rounded, color: Colors.redAccent, size: 18),
                                        SizedBox(width: 10),
                                        Text('นำออกจากรายการ', style: TextStyle(color: Colors.redAccent, fontSize: 14, fontWeight: FontWeight.w700)),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      );
    });
  }

  Widget _buildRecommendedSection() {
    final List<Map<String, String>> recommended = [
      {'title': 'Forrest Gump', 'genre': 'ดราม่า', 'rating': '8.8', 'year': '1994', 'image': 'https://i.pinimg.com/736x/1d/0d/27/1d0d273a5c19f53fc4129fa33d1a922b.jpg'},
      {'title': 'Up', 'genre': 'แอนิเมชัน', 'rating': '8.3', 'year': '2009', 'image': 'https://i.pinimg.com/1200x/a4/39/2f/a4392f82dc20b983a8787a6576291211.jpg'},
      {'title': 'The Terminal', 'genre': 'คอมเมดี้', 'rating': '7.4', 'year': '2004', 'image': 'https://i.pinimg.com/736x/24/67/8d/24678d5ed177aaf523dc290b48574642.jpg'},
      {'title': 'Spirited Away', 'genre': 'แอนิเมชัน', 'rating': '8.6', 'year': '2001', 'image': 'https://images.unsplash.com/photo-1578632767115-351597cf2477?w=300&q=80'},
    ];

    return SizedBox(
      height: 230,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.only(left: 24, right: 8),
        itemCount: recommended.length,
        itemBuilder: (context, index) {
          final movie = recommended[index];
          return GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const MovieDetailScreen(),
                settings: RouteSettings(arguments: {
                  'title': movie['title'],
                  'imageUrl': movie['image'],
                  'genre': movie['genre'],
                  'rating': movie['rating'],
                }),
              ),
            ),
            child: Container(
              width: 145,
              margin: const EdgeInsets.only(right: 14),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(color: AppTheme.textDark.withValues(alpha: 0.12), blurRadius: 12, offset: const Offset(0, 5)),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.network(movie['image']!, fit: BoxFit.cover),
                    // Bottom gradient
                    Positioned(
                      left: 0, right: 0, bottom: 0,
                      height: 100,
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [Colors.transparent, Colors.black.withValues(alpha: 0.85)],
                          ),
                        ),
                      ),
                    ),
                    // Info
                    Positioned(
                      left: 10, right: 10, bottom: 10,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            movie['title']!,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w800, height: 1.2),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Icon(Icons.star_rounded, size: 13, color: Colors.amber.shade400),
                              const SizedBox(width: 3),
                              Text(movie['rating']!, style: TextStyle(color: Colors.white.withValues(alpha: 0.9), fontSize: 11, fontWeight: FontWeight.w700)),
                              const SizedBox(width: 6),
                              Text(movie['year']!, style: TextStyle(color: Colors.white.withValues(alpha: 0.7), fontSize: 11, fontWeight: FontWeight.w500)),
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
        },
      ),
    );
  }

}
